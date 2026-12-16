"""Exact independent traversal by marked shapes and cone rays. Compare sorted rank classes."""
from collections import Counter
from pathlib import Path
from itertools import product
from hashlib import sha256
import subprocess,time,json,sys
from buildrays import EXE,SOURCE
root=Path(__file__).resolve().parent
assert __debug__
def pairs():
    return [(a,b) for a in range(4,10) for b in range(a,20) if 12<=a+b and 2*a+b<=27]
def bits(n):
    for mask in range(1,2**(n-1),2):
        if mask.bit_count()<=n-3: yield mask|1<<(n-1)
def flags(r,c):
    # Both factors have at least 2 fractional positions (R29). A chain of
    # non-singleton cells consumes separate output sums from ALL singleton cells.
    for A,B in product(bits(r),bits(c)):
        u=A.bit_count()*B.bit_count()
        if u>=25 or r*c+u<48:continue
        dp=[0]*(c+1)
        for i in range(r):
            for j in range(1,c+1):
                dp[j]=max(dp[j],dp[j-1])+1-((A>>i)&(B>>(j-1))&1)
        if dp[-1]+u<=25:yield A,B
def sha(b):return sha256(b).hexdigest()
def key(x,y,u,v):
    vals=[i+j for i in x for j in y]
    z=sorted(set(vals))
    assert sorted(set(x))==x and sorted(set(y))==y and x[0]==y[0]==0
    f=Counter(vals)
    assert all((f[s+t]==1)==bool((u>>i)&(v>>j)&1) for i,s in enumerate(x) for j,t in enumerate(y))
    return tuple([len(z),u,v]+[z.index(w) for w in vals])
def run(r,c):
    d=root/'rays25'
    d.mkdir(exist_ok=True)
    name=f'case{r:02d}-{c:02d}.txt'
    path=d/name
    masks=list(flags(r,c))
    text=f'{r} {c} {len(masks)}\n'+''.join(f'{u} {v}\n' for u,v in masks)
    b=text.encode()
    if not path.exists():
        st=time.perf_counter()
        proc=subprocess.run([EXE],input=b,capture_output=True)
        assert proc.returncode==0,(proc.returncode,proc.stdout[-120:],proc.stderr[-120:])
        raw=proc.stdout
        sec=round(time.perf_counter()-st,3)
        path.with_suffix('.json').write_text(json.dumps(dict(c=sha(SOURCE.read_bytes()),exe=sha(EXE.read_bytes()),raw=sha(raw),flags=sha(b),seconds=sec))+'\n',encoding='ascii')
        path.write_bytes(raw)
    stamp=json.loads(path.with_suffix('.json').read_bytes())
    raw=path.read_bytes()
    assert stamp['raw']==sha(raw) and stamp['flags']==sha(b) and stamp['c']==sha(SOURCE.read_bytes())
    lines=raw.decode().splitlines()
    assert lines[-1].startswith('S ')
    recap=list(map(int,lines[-1].split()[1:]))
    assert len(recap)==11 and recap[:3]==[r,c,len(masks)] and recap[7]+1==len(lines)
    seen=[]
    for row in lines[:-1]:
        assert row.startswith('T ')
        s,N,u,v,*z=map(int,row.split()[1:])
        assert s in (24,25) and len(z)==r+c and (u,v) in masks and N>=1 and 2*r+c<=s+2
        val=key(z[:r],z[r:],u,v)
        assert val[0]==s
        seen.append(val)
    assert len(set(seen))==len(seen)
    match=False
    other=root/'rank25'/name
    if other.exists():
        from collect25 import parse
        def toint(z):return sum(i<<j for j,i in enumerate(z))
        prev=[key(a['X'],a['Y'],toint(a['unitsX']),toint(a['unitsY'])) for a in parse(r,c,other.read_bytes())['retained']]
        prev=[p for p in prev if p[1].bit_count()<=r-2 and p[2].bit_count()<=c-2]
        assert sorted(prev)==sorted(seen),(r,c,len(prev),len(seen))
        match=True
    return dict(r=r,c=c,tally=recap,match=match,stamp=stamp,counts=dict(Counter(x[0] for x in seen)))
if __name__=='__main__':
    tasks=pairs() if len(sys.argv)==1 else [tuple(map(int,s.split('-'))) for s in sys.argv[1:]]
    recs=[]
    for i,(r,c) in enumerate(tasks,1):
        z=run(r,c)
        print(i,r,c,z['match'],z['tally'][3],z['counts'],z['stamp']['seconds'],flush=True)
        recs.append(z)
    if tasks==pairs():
        (root/'ray25-summary.json').write_text(json.dumps(recs,indent=1)+'\n',encoding='utf8')
