"""Optional discovery. A solver result is never imported as a theorem."""
import sys,gzip,json,time
from pathlib import Path
from collections import Counter
import discover as d
from rup_check import verify
root=Path(__file__).resolve().parents[1]
base=root.parent/'Green28-Research/.tools'
sys.path.insert(0,str(base/'r02-pylibs'))
def square(f,flip):
    r,c=f.r,f.c
    cl=[]
    for i,j,k,l in [(0,1,1,0),(0,2,2,0),(2,2,3,1),(1,5,3,2)]:
        if flip:i,j,k,l=r-1-i,c-1-j,r-1-k,c-1-l
        cl.append(-f.equalities[(i,j),(k,l)])
        for u,v in f.cells:
            if u!=k and (u-i)*(v-j)<0:cl.append(f.equalities[(i,j),(u,v)])
    return list(dict.fromkeys(cl))+[f.cols[c-6 if flip else 5]]
def formula(r,c):
    f=d.Formula(r,c)
    old=root.parent/'Green28-R27/evidence'/f'{r:02}-{c:02}-k18.json.gz'
    if not old.is_file() and (root.parent/'R27').is_dir():old=root.parent/'R27/evidence'/old.name
    if old.is_file():
        data=json.loads(gzip.decompress(old.read_bytes()))
        for cid,rule,clause in data['base']:
            if rule[0] not in ('lin','weight','parallel'):continue
            cl=[(1 if v>0 else -1)*f.identifiers[tuple(data['names'][abs(v)])] for v in clause]
            f.add(('lin',cl) if rule[0]=='lin' else ('parallel',rule[1],cid) if rule[0]=='parallel' else rule,cl)
    if r==4 and c in (9,10):
        for flip in [0,1]:f.add(('square',flip),square(f,flip))
    return f
def main(r,c):
    timer=time.monotonic()
    f=formula(r,c)
    d.discover(f,80)
    cert=d.trimmed_trace(f,base/'lean-4.12.0-windows/bin/cadical.exe')
    verify(cert)
    target=root/'.build/discovery';target.mkdir(exist_ok=True,parents=True)
    loc=target/f'{r:02}-{c:02}-k19.json.gz'
    if loc.exists():raise FileExistsError(loc)
    loc.write_bytes(gzip.compress(json.dumps(cert,separators=(',',':')).encode(),compresslevel=3,mtime=0))
    print((r,c),len(cert['base']),len(cert['steps']),sum(len(q[2]) for q in cert['steps']),Counter(q[1][0] for q in cert['base']),round(time.monotonic()-timer,3),flush=True)
if __name__=="__main__":
    for arg in sys.argv[1:]:
        try:main(*map(int,arg.split(',')))
        except (TimeoutError,ValueError) as ex:print(arg,repr(ex),flush=True)
