"""R34 independent integer screen. Reverse history, first-difference recursion."""
import json,hashlib,sys
from pathlib import Path
root=Path(__file__).resolve().parents[1]
data=root/'evidence/remaining36.json'
rows=json.loads(data.read_bytes())['palettes']
def letters(t,loose=False):
    l,m,k,x,y,z,d,e,f=t
    B=[(0,0,0),(1,0,0),(1,1,0),(x,-y,z),(d,-e,f)]
    return [a+b for b in B for a in [(0,0),(1,0),(0,1)]
            if loose or ((not a[0] or b==B[0]) and (not a[1] or b!=B[1]))]
def run(t,loose=False):
    l,m,k=t[:3]
    S=letters(t,loose)
    possible=set(z[-1] for z in S)
    def apply(h,c):
        a,b,d=0,0,0
        for w,(u,_,P,Q,R) in zip(c,h):
            a+=w*u
            b+=w*(P-m*R)
            d+=w*(Q+k*R)
        return a,b,d
    levels=[dict(multiples=[],departures=[]) for _ in range(5)]
    def visit(axis,h,c):
        A,B,D=apply(h,c)
        for y in S:
            if y[4]!=D:continue
            diff=y[3]-B
            if diff!=y[1]-A:continue
            rev=(y,)+h
            if not axis and len(h)<len(c):
                if not diff:visit(False,rev,c)
                continue
            forecast=apply(rev,c)[2]+diff
            if forecast not in possible:continue
            if axis:
                if not c and y!=(0,1,1,1,0):continue
                cc=c+(diff,)
                levels[len(c)]['multiples'].append([rev[::-1],cc])
                visit(False,(),cc)
                if len(cc)<5:visit(True,rev,cc)
            elif diff:
                levels[len(c)-1]['departures'].append([c,rev[::-1],diff,forecast])
    visit(True,((1,0,1,0,0),),())
    return levels
def test():
    out={i:run(t) for i,t in enumerate(rows,1)}
    return dict(sha256=hashlib.sha256(data.read_bytes()).hexdigest(),
        retained=[i for i,h in out.items() if h[-1]['multiples'] or any(e['departures'] for e in h)],
        paths=out)
if __name__=='__main__':
    assert __debug__ and len(rows)==len(set(map(tuple,rows)))==36
    obj=test()
    for j in range(5):
        print(j+1,{kind:[i for i,h in obj['paths'].items() if h[j][kind]] for kind in ('multiples','departures')})
    print('retained',obj['retained'])
    raw=(json.dumps(obj,separators=(',',':'))+'\n').encode()
    result=root/'evidence/initial.json'
    if '--write' in sys.argv:result.write_bytes(raw)
    assert raw==result.read_bytes() and obj['retained']==[4,5]
