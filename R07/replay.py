"""Recreate and compare the R07 proof inputs in a temporary folder. Does not launch Lean."""
from pathlib import Path
from hashlib import sha256
import sys
import tempfile
import json
import re
r=Path(__file__).resolve().parent
sys.path.insert(0,str(r/'scripts'))
from generate import generate
from controls import compare_trace

def check(ok,name):
    if not ok:raise SystemExit('Mismatch in '+str(name))
def sha(p):return sha256(p.read_bytes()).hexdigest()
def load(name):return json.loads((r/'logs'/name).read_bytes())
def records(path):return [x.split('  ',1) for x in (r/path).read_text(encoding='utf8').splitlines()]
def main():
    check(__debug__,'enable assertions')
    for h,name in records('SHA256SUMS'):
        check(sha(r/name)==h,name)
    report=load('verification.json')
    check(sha(r/'logs/r07-public-axioms.txt')==report['public_axioms_sha256'],'public audit')
    check(sha(r/'logs/final-theorems.txt')==report['types_and_axioms_sha256'],'theorems')
    lines=(r/'logs/r07-public-axioms.txt').read_text(encoding='utf8').splitlines()
    check(len(lines)==report['public_theorems']==155,'public declarations')
    for l in lines:
        if 'depends on axioms:' in l:
            check(set(re.findall(r'[\w.]+',l.split(': ')[1])) <= {'propext','Classical.choice','Quot.sound'},l)
        else:check('does not depend on any axioms' in l,l)
    with tempfile.TemporaryDirectory() as tmp:
        dst=Path(tmp)/'generated'
        dst.mkdir()
        rows=generate(r.parent,dst)
        check(rows==load('degree-pairs.json'),'coverage')
        check(len(rows)==34 and sum(row['rup_additions'] for row in rows)==12914,'counts')
        archive=r.parent/'R02/evidence/finite32-certificates.zip'
        check(sha(archive)==report['r02_sha256'],'certificate source')
        check(compare_trace(archive,dst,rows)==load('trace-inventory.json'),'trace')
        expected={p:h for h,p in records('generated.sha256')}
        actual={'generated/'+p.name:sha(p) for p in dst.iterdir()}
        check(len(expected)==45 and actual==expected,'regenerated modules')
    print('45 generated Lean sources, 34 pairs, 12914 RUP additions, 155 archived public audit lines. No new Lean build.')
if __name__=='__main__':main()
