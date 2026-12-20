"""Generate small proof trees for the distant branch only. The verifier is separate."""
import json
from pathlib import Path

def prove(r,d,j):
    b=2*r
    e=b+d
    S=e+d
    g=2*S+j
    H=g+2*S
    bad={r,d,r+d,e,S,S-r,g}
    def G(i):return [i,i-S,i-2*S]
    def branch(src):
        assert all(0<=s<H for s in src)
        off={s+x for s in src for f in bad for x in (f,-f)}
        assert not src&off
        demands=[]
        def need(code,indices,amount=1):
            gap=amount-sum(i in src for i in indices)
            if gap<=0:return
            maybe=[i for i in indices if i>=0 and i not in src and i not in off]
            demands.append((len(maybe) if len(maybe)>=gap else 0,code,sorted(set(maybe))))
        for k in sorted(src):
            if k<2*d and 6*g+1-S-k>=6*S+37:
                if k+b in src:return ['low',k,[]]
                need(['high',k],[k+2*e])
                if k<d and 4*g+S-d-k>=6*S+37:need(['comp',k],[k+d-r])
            for t in (0,e,S,2*e,S+e,2*S):
                for add in (0,g):
                    i=k+t+add
                    if i>=H:continue
                    target=sum(v in src for v in G(i-g)+G(i-b))
                    if target:need(['row',i],G(i)+G(i-g-b),target)
        if not demands:raise ValueError((r,d,j,src))
        width,code,choices=min(demands)
        return code+[[[o,branch(src|{o})] for o in choices if width]]
    return branch({0})
def all_trees():
    for r in range(1,19):
        for d in range(1,37):
            for j in range(10):
                if r==d or 2*r+d+4*j>=37 or (j==0 and 10*(r+d)+1>=37):continue
                yield [r,d,j,prove(r,d,j)]
if __name__=='__main__':
    if not __debug__:raise SystemExit('enable assertions')
    data=list(all_trees())
    encoded=json.dumps(data,separators=(',',':'))
    Path(__file__).with_name('distance-trees.json').write_bytes((encoded+'\n').encode())
    print(len(data),'parameters,',len(encoded),'characters')
