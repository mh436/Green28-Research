"""Verify archive hashes and reproduce each exact calculation. Python 3.10+."""
from pathlib import Path
from hashlib import sha256
import json,subprocess,sys,time
if not __debug__: raise SystemExit('Do not use -O')
here=Path(__file__).resolve().parent
root=here.parent
mf=here/'SHA256SUMS'
def checkmanifest():
    expected={}
    for line in mf.read_text('utf8').splitlines():
        h,key=line.split('  ',1)
        assert key not in expected and len(h)==64
        expected[key]=h
    actual={f.relative_to(root).as_posix():f for i in (101,102,103)
            for f in (root/('Green28-R%d'%i)).rglob('*') if f.is_file() and f!=mf and '__pycache__' not in f.parts}
    if actual.keys()!=expected.keys():raise RuntimeError('archive file list mismatch')
    for k,f in actual.items():
        if sha256(f.read_bytes()).hexdigest()!=expected[k]:
            raise RuntimeError('SHA-256 mismatch: '+k)
    print('SHA-256 matched',len(actual),'files')
def repeat(i,source,result):
    directory=root/('Green28-R%d'%i)
    t=time.monotonic()
    cmd=[sys.executable,'-I','-S','-B',str(directory/source)]
    got=subprocess.check_output(cmd,cwd=directory)
    wanted=json.loads((directory/result).read_text('utf8'))
    if json.loads(got)!=wanted: raise RuntimeError(source+' result mismatch')
    print('R%d %-18s  OK  %.3fs'%(i,source,time.monotonic()-t))
def run():
    checkmanifest()
    for case in [(101,'check.py','checks.json'),(102,'check.py','checks.json'),
                 (103,'rounding.py','extra.json'),(103,'check_extra.py','checks.json'),
                 (103,'interval.py','interval.json'),(103,'boundary.py','boundary.json')]:
        repeat(*case)
    print('Exact checks passed. No search, Lean or network required.')
if __name__=='__main__':run()
