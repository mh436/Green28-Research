"""Serial checks of the public type-I notes. Only the Python standard library is used."""
from pathlib import Path
import hashlib
import subprocess
import sys
import tempfile

here = Path(__file__).resolve().parent

def verify(ok, label):
    if not ok:
        raise SystemExit("Failed " + str(label))

def run(src, tmp, rel):
    test = tmp/rel
    target = {
        'check.py':'checks.json', 'control.py':'control.txt',
        'distance-check.py':'distance-trees.json', 'distance-verify.py':'distance-check.json'
    }.get(test.name, test.stem+'.json')
    answer = test.with_name(target)
    expected = (src/rel).with_name(target).read_bytes()
    if answer.exists():
        answer.unlink()  # Only an output in the temporary copy.
    result = subprocess.run([sys.executable, '-I', '-B', '-S', '-X', 'utf8', test.name],
                            cwd=test.parent, capture_output=True, timeout=300)
    if result.returncode or result.stderr:
        sys.stderr.buffer.write(result.stderr)
        raise SystemExit(str(rel))
    data = (answer.read_bytes() if answer.exists() else result.stdout).replace(b'\r\n', b'\n')
    verify(data==expected, str(rel)+' output')
    answer.write_bytes(data)
    print('OK',rel,flush=True)

def main():
    verify(__debug__, 'assertions disabled')
    files = {}
    for row in (here/'SHA256SUMS').read_text(encoding='utf8').splitlines():
        h, name = row.split('  ',1)
        path = (here/name).resolve()
        verify(path.is_relative_to(here) and name not in files, name)
        raw = path.read_bytes()
        verify(hashlib.sha256(raw).hexdigest()==h,name)
        files[name]=raw
    main = ['Green28-R%d/check.py'%n for n in range(55,101)]
    extra = sorted(n for n in files if n.endswith('.py') and n not in main and n!='replay.py')
    verify(len(extra)==33,'companion script list')
    with tempfile.TemporaryDirectory() as folder:
        tmp=Path(folder).resolve()
        for n,raw in files.items():
            file = (tmp/n).resolve()
            verify(file.is_relative_to(tmp),n)
            file.parent.mkdir(parents=True,exist_ok=True)
            file.write_bytes(raw)
        for name in extra+main:
            run(here,tmp,name)
    print(len(main),'rounds,',len(extra),'companion checks,',len(files),'file hashes.')
if __name__=='__main__':
    main()
