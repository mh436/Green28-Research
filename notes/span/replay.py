"""Check the public R104–R112 archive and replay its arithmetic with Python 3.11+.

Run with -I -S -B. This script does not invoke Lean or fetch dependencies.
It checks recorded artifacts, not the validity of a proof in a fresh kernel.
"""
import argparse
import hashlib
import json
import re
import subprocess
import sys
from collections import Counter
from pathlib import Path

if not __debug__:
    raise RuntimeError('Use assertions. Do not use -O.')
ROOT = Path(__file__).resolve().parent
BASE = ROOT.parent / 'reflection'
SAFE = {'propext', 'Classical.choice', 'Quot.sound'}
OUTPUT = re.compile(r"^'([^\r\n]+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)$", re.M)
PHASES = {
    106: ('R104', 'R105', 'R106', 'R106+'),
    109: ('R107', 'R108', 'R109', 'R109+'),
    112: ('R110', 'R111', 'R112', 'R112+'),
}
SIZES = {106: (50, 275, 285), 109: (95, 276, 327), 112: (233, 573, 605)}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def inventory():
    listing = {}
    for row in (ROOT / 'SHA256SUMS').read_text('utf8').splitlines():
        digest, name = row.split('  ', 1)
        assert re.fullmatch('[0-9a-f]{64}', digest)
        assert name not in listing and not Path(name).is_absolute()
        assert '\\' not in name and '..' not in Path(name).parts
        assert (ROOT/name).resolve().is_relative_to(ROOT)
        assert sha((ROOT/name).read_bytes()) == digest, name
        listing[name] = digest
    on_disk = {p.relative_to(ROOT).as_posix() for p in ROOT.rglob('*')
               if p.is_file() and p.suffix in {'.lean', '.txt', '.json', '.md', '.svg', '.py', '.pdf'}
               and '__pycache__' not in p.parts}
    assert set(listing) == on_disk, (on_disk-set(listing), set(listing)-on_disk)
    return listing


def decls(src):
    scoped=[]
    for i,s in enumerate(src.splitlines(),1):
        x=re.match(r'^namespace +(\S+)',s)
        if x:scoped.append(x[1])
        elif re.match(r'^(?:noncomputable )?section\b',s):
            scoped.append('')
        elif re.match(r'^end\b',s):
            if scoped:scoped.pop()
        else:
            x=re.match(r'^(?:@\[[^\]]+\] )?(?:private |protected |noncomputable )?(theorem|lemma|def|abbrev|structure) +(\S+)',s)
            if x:yield '.'.join(n for n in scoped+[x[2]] if n),i,x[1]


def unpack(data, m, rec, pointer):
    """Recover one build log, including the exact line endings hashed at build time."""
    if 'log' not in rec:
        assert rec['output'] == sha(b''), m
        return '', '', 0
    tag, offset, size, first_line, newline = rec['log']
    path = 'logs/'+tag+'.txt'
    assert newline in ('lf', 'crlf') and offset > 0 and size > 0
    contents = data[path]
    prefix = f'--- {m}.lean ---\n'.encode()
    assert contents[pointer[tag]:offset] == prefix, ('module header', m)
    block = contents[offset:offset+size]
    assert len(block) == size and first_line == 1+contents[:offset].count(b'\n')
    sep = b'\n' if block.endswith(b'\n') else b'\n\n'
    if offset+size+len(sep)-1 == len(contents):
        sep = sep[:-1]
    pointer[tag] = offset+size+len(sep)
    assert contents[offset+size:pointer[tag]] == sep
    exact = block if newline == 'lf' else block.replace(b'\n', b'\r\n')
    assert sha(exact) == rec['output'], ('recorded output', m)
    return block.decode('utf8'), path, first_line


def extract(log, name):
    start = re.search('^'+re.escape(name)+r'(?:\.\{[^}]*\})?\s', log, re.M)
    assert start, ('missing type', name)
    i = start.start()
    j = log.index("\n'"+name+"' ", i)
    assert not OUTPUT.search(log[i:j]), ('mispaired type', name)
    return log[i:j+1]+log[j+1:].split('\n', 1)[0]


def highlights(data, streams):
    for n in PHASES:
        text = data[f'logs/highlights-{n}.txt'].decode('utf8')
        names = [x[0] for x in OUTPUT.findall(text)]
        parts = []
        if n == 109:
            s = streams['Audit109R']
            parts.append(s[:s.index('G103.Algebra.Zones109.bal0 ')].rstrip())
        if n == 112:
            for m, start in [('Audit112R', 's_nearby'), ('SpanTen112R', 'span_ten')]:
                s = streams[m]
                parts.append(s[:s.index('G112Audit.'+start+' ')].rstrip())
        for name in names:
            if n == 106:
                m = 'Audit106R' if name.startswith('G106Audit.') else ('Audit103' if name.startswith('G103.') else 'Audit106')
            elif n == 109:
                m = 'Audit109R' if name.startswith('G109Audit.') else 'Audit109'
            elif name.startswith('G112Audit.'):
                m, = [m for m, s in streams.items() if m.endswith('112R') and "'"+name+"' " in s]
            else:
                m = 'Audit112'
            parts.append(extract(streams[m], name))
        assert len(names) == {106: 23, 109: 18, 112: 25}[n]
        assert '\n\n'.join(parts)+'\n' == text, ('excerpts', n)


def proof_data(data, previous, old_audit):
    meta = json.loads(data['logs/build.json'])
    assert meta['baseline'] == '0c496b87c71285af525b2bc7e723b8822ed6c1e8'
    assert meta['baseline_record'] == sha(previous)
    old = json.loads(previous)
    for field in ('packages', 'toolchain', 'compiler_sha256', 'guard_sha256', 'jobs', 'threads'):
        assert old[field] == meta[field], field
    assert meta['jobs'] == meta['threads'] == 1
    assert sha(old_audit) == old['audit_lf_sha256']
    assert len(old['modules']) == meta['baseline_modules'] == 69
    done = {m: r['object'] for m, r in old['modules'].items()}
    external = old['external_object_sha256'].copy()
    records = meta['modules']
    assert len(records) == meta['new_modules'] == 378
    assert {n for n in data if n.endswith('.lean')} == {'lean/'+m+'.lean' for m in records}
    assert set(meta['build_order']) == set(records)
    streams = {'Audit103': old_audit.decode('utf8')}
    pointer = Counter()
    registered = {}
    output_links = {}
    by_phase = {n: Counter() for n in PHASES}
    totals = Counter()
    for m in meta['build_order']:
        rec = records[m]
        n, = (i for i in PHASES if rec['group'] in PHASES[i])
        totals[n] += 1
        source = data['lean/'+m+'.lean']
        assert m not in done and rec['exit'] == 0 and sha(source) == rec['source'], ('source', m)
        src = source.decode('utf-8-sig')
        for name, line, kind in decls(src):
            assert name not in registered, (m, name)
            registered[name] = (n, m, line, kind)
        body = re.sub(r'/-.*?-/|--[^\n]*', '', src, flags=re.S)
        assert not re.search(r'\b(sorry|admit|sorryAx|unsafe|opaque|extern|native_decide|implemented_by|run_tac|axiom|ofReduceBool|ofReduceNat)\b', body), m
        imports = re.findall(r'^\s*import +([\w.]+)', body, re.M)
        assert set(imports) == set(rec['deps']), (m, 'imports')
        for u in imports:
            if u.startswith('Mathlib.'):
                assert rec['deps'][u] == meta['external_object_sha256'][u]
                external[u] = rec['deps'][u]
            else:
                assert rec['deps'][u] == done.get(u), (m, u)
        assert re.fullmatch('[0-9a-f]{64}', rec['object'])
        done[m] = rec['object']
        log, path, first = unpack(data, m, rec, pointer)
        streams[m] = log
        assert not re.search(r'sorryAx|declaration uses .sorry.|error:', log), m
        expected = re.findall(r'^ *#print axioms\s+(\S+)', body, re.M)
        if m == 'Intervals109R':
            assert expected == ['reject'] and 'namespace G103.Algebra.Zones109' in body
            expected = ['G103.Algebra.Zones109.reject']
        found = OUTPUT.findall(log)
        assert [name for name, _ in found] == expected, (m, 'axiom query order')
        for name, ax in found:
            used = {x.strip() for x in ax.split(',') if x.strip()}
            assert used <= SAFE, (m, name, used)
            by_phase[n][name] += 1
            where = re.search('^'+re.escape(name)+r'(?:\.\{[^}]*\})?\s', log, re.M)
            if where and (m.startswith('Audit') or name not in output_links):
                extract(log, name)
                output_links[name] = (path, first+log[:where.start()].count('\n'))
    for tag, pos in pointer.items():
        assert pos == len(data['logs/'+tag+'.txt']), tag
    assert len(done) == 447 and external == meta['external_object_sha256']
    result = {}
    for phase, asked in by_phase.items():
        assert (totals[phase], len(asked), sum(asked.values())) == SIZES[phase]
        for name in asked:
            n, m, i, kind = registered[name]
            assert n == phase and name not in result
            result[name] = (n, m, i, kind, *output_links[name])
    assert all(name in result for name, r in registered.items() if r[3] in ('theorem','lemma'))
    assert len(result) == 1124 and sum(sum(v.values()) for v in by_phase.values()) == 1217
    highlights(data, streams)
    return result


def index(n, rows):
    sub = {k: v for k, v in rows.items() if v[0] == n}
    title = {106: '三次比值 · Cubic ratio', 109: '计数与跨度 · Counts and span', 112: '十点定理 · Ten labels'}[n]
    lines = [f'# R{n-2}–R{n} · {title}', '',
             '[导读 · Guide](../README.md) · [主要声明 · Main statements](../logs/highlights-'+str(n)+'.txt) · [复核 · Checks](../VERIFY.md)',
             '', f'共 {len(sub)} 项，按声明名排序。每行链接到源码和类型输出，传递公理紧随类型。',
             f'{len(sub)} entries in name order. The axiom dependencies follow the type in the linked output.',
             '', '| 声明 · Declaration | 源码 · Source | 类型及公理 · Type and axioms |', '|---|---|---|']
    for name in sorted(sub):
        _, m, i, kind, path, line = sub[name]
        lines.append(f'| `{name}` | [{m} · {i}](../lean/{m}.lean#L{i}) | [{path.split("/")[-1][:-4]} · {line}](../{path}#L{line}) |')
    return ('\n'.join(lines)+'\n').encode()


def run(folder, path, *args):
    return subprocess.check_output([sys.executable, '-I', '-S', '-B', '-X', 'utf8', str(folder/path), *args], cwd=folder)


def arithmetic(full):
    checks = ROOT/'checks'
    for name in ['check_identities', 'check_markers']:
        run(checks/'106', name+'.py')
    print('R106  Cubic identities and marked positions agree.')
    for gen in ['generate', 'tables', 'audit_names']:
        print(run(checks, gen+'.py', '--check').decode().strip())
    for name in ['verify_cards', 'obstruction', 'interior', 'example']:
        run(checks/'109', name+'.py')
    print('R109  Eight interval certificates, negative controls, three arrays and support examples agree.')
    if full:
        print(run(checks/'109', 'finite.py').decode().strip())
    c = checks/'112'
    assert json.loads(run(c, 'check.py')) == json.loads((c/'controls.json').read_bytes())
    expected = json.loads((c/'expected.json').read_bytes())['arithmetic']
    assert set(expected) == {'check_reduced','check_strict','check_middle'}
    for name, values in expected.items():
        assert json.loads(run(c, name+'.py')) == values
    print('R112  1,640 coefficient comparisons and three affine checks agree.')
    print(run(checks, 'endpoint_example.py').decode().strip())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--full', action='store_true', help='also repeat the historical finite searches through D=36 and D=48')
    parser.add_argument('--records-only', action='store_true', help='check files and proof records without arithmetic replays')
    args = parser.parse_args()
    assert not (args.full and args.records_only)
    listed = inventory()
    data = {p: (ROOT/p).read_bytes() for p in listed}
    results = proof_data(data, (BASE/'logs/build.json').read_bytes(), (BASE/'logs/axioms.txt').read_bytes())
    for n in PHASES:
        assert index(n, results) == data[f'index/R{n-2}-R{n}.md']
    print('PASS  378 new modules, 1,124 distinct declarations, 1,217 axiom queries and 66 excerpts.', flush=True)
    if not args.records_only:
        print(run(BASE, 'verify.py').decode().splitlines()[-1])
        arithmetic(args.full)
    assert inventory() == listed
    print('PASS  Archive unchanged. No Lean invocation.')


if __name__ == '__main__':
    main()
