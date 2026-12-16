"""Single-process extension of the R31 exact C search to 24 and 25 occupied values."""
from pathlib import Path
from build25 import ROOT,EXE,SOURCE
from collections import Counter
import hashlib,json,subprocess,time,sys
assert __debug__
def digest(b):return hashlib.sha256(b).hexdigest()
def groups(cap):return [(r,c) for r in range(4,10) for c in range(r,cap+3-2*r) if r+c>=12]
def parse(r,c,raw):
    data=raw.decode('ascii').splitlines()
    assert data[-1].startswith('S ')
    s=list(map(int,data[-1].split()[1:]))
    assert s[:3]==[r,c,25] and len(s)==12 and s[3]==1+s[4]-s[7] and len(data)==1+s[10] and 0<s[-1]<2**23
    cases=[]
    for row in data[:-1]:
        assert row.startswith('T ')
        size,dim,a,b,*t=map(int,row.split()[1:])
        assert size in (24,25) and len(t)==r*c+size
        z=t[r*c:];t=t[:r*c]
        assert sorted(set(z))==z and z[0]==0 and set(t)==set(range(size))
        assert a<1<<r and b<1<<c
        x=[z[t[i*c]] for i in range(r)];y=[z[t[j]] for j in range(c)]
        A=[a>>i&1 for i in range(r)];B=[b>>j&1 for j in range(c)]
        assert sorted(set(x))==x and sorted(set(y))==y and A[0]==A[-1]==B[0]==B[-1]==1
        assert set(A)==set(B)=={0,1}
        mult=Counter(t)
        for i in range(r):
            for j in range(c):
                k=t[i*c+j]
                assert x[i]+y[j]==z[k] and (mult[k]==1)==bool(A[i]*B[j])
        if c+2*r<=size+2:
            cases.append(dict(X=x,Y=y,unitsX=A,unitsY=B,sums=z,dimension=dim))
    return dict(r=r,c=c,summary=s,retained=cases)
def main():
    log=ROOT/'rank25'
    log.mkdir(exist_ok=True)
    code=digest(SOURCE.read_bytes());exe=digest(EXE.read_bytes())
    table=[]
    for i,(r,c) in enumerate(groups(25),1):
        p=log/f'case{r:02d}-{c:02d}.txt'
        if not p.exists():
            st=time.monotonic()
            result=subprocess.run([EXE,str(r),str(c),'25'],check=True,capture_output=True)
            raw=result.stdout
            rec=parse(r,c,raw)
            sec=round(time.monotonic()-st,3)
            p.with_suffix('.json').write_text(json.dumps(dict(c=code,binary=exe,seconds=sec,raw=digest(raw)))+'\n',encoding='ascii')
            p.write_bytes(raw)
            print(i,r,c,rec['summary'][3],len(rec['retained']),sec,flush=True)
        raw=p.read_bytes()
        stamp=json.loads(p.with_suffix('.json').read_bytes())
        assert stamp['c']==code and stamp['raw']==digest(raw)
        rec=parse(r,c,raw)
        rec.update(stamp=stamp)
        table.append(rec)
    (ROOT/'ranks25-summary.json').write_text(json.dumps(table,indent=1)+'\n',encoding='utf8')
    for s in [24,25]:
        coverage=[]
        for rec in table:
            r,c=rec['r'],rec['c']
            if (r,c) not in groups(s):continue
            ts=[p for p in rec['retained'] if len(p['sums'])==s]
            coverage.append(dict(r=r,c=c,tables=ts))
        flat=[q for case in coverage for q in case['tables']]
        print(s,len(coverage),len(flat),Counter(t['dimension'] for t in flat))
        (ROOT/f'full{s}.json').write_text(json.dumps(dict(s=s,coverage=coverage,counts=dict(geometric=len(flat))),indent=1)+'\n',encoding='utf8')
if __name__=='__main__':main()
