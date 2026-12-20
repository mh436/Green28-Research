from itertools import product
from functools import lru_cache
import json,subprocess,sys
from pathlib import Path
path=Path(__file__).resolve().parent/'inputs'
source=(path/'control.txt').read_text().splitlines()
words=[list(map(int,s.split())) for s in source if s[0]!='{']
letters={}
for m in range(256):
    z,a,b,c,d,e,f,g=(m>>j&1 for j in range(8))
    F=(z+a+b,a+c+d,b+d+e)
    if max(F)>1 or f*(a+c) or g*(d+c):continue
    letters[m]=(F,z+b+e,f+c+g)
base=(0,0,(0,0,0),(0,0,0),0,0,0,0,0,0)
@lru_cache(maxsize=80000)
def step(st,m):
    p,q,h1,h2,L1,L2,V1,V2,Y1,Y2=st
    if (p|q)&m:return
    F,G,B=letters[m]
    h=tuple(v-x-y for v,x,y in zip(F,h1,h2))
    if any(abs(v)+abs(x)+abs(y)+t>2 for t,v,x,y in zip(F,h,h1,h2)):return
    L=G-L1-L2;V=B-V1-V2;Y=sum(h)-Y1-Y2
    if V<0 or abs(L-V)>1:return
    if L<V and (any(h) or Y or Y1 or Y2):return
    return m,p,h,h1,L,L1,V,V1,Y,Y1

def opts(w,which):
    return [m for m in letters if all((w>>i&1)==(m>>j&1) for i,j in which)]
def filt(W,which):
    states={base}
    sizes=[]
    for w in W:
        N=set()
        for m in opts(w,which):
            for st in states:
                res=step(st,m)
                if res and res[4]>=0:N.add(res)
        sizes.append(len(N))
        if not N:break
        states=N
    return sizes
S=((2,0),(4,1),(5,2),(7,3),(3,6))
E=((1,0),(3,1),(4,2),(7,4))
def main():
    raw=subprocess.check_output([sys.executable,'-B','-S','-I','control.py'],cwd=path)
    assert raw.decode().splitlines()==source
    assert len(words)==len(set(map(tuple,words)))==22 and len(letters)==33
    result=[]
    for no,W in enumerate(words,1):
        assert len(W)==10
        st=base
        for i,m in enumerate(W):
            st=step(st,m)
            assert st and (st[4]<0)==(i==9)
        fs=filt(W,S);fe=filt(W,E)
        assert fs[-1]==fe[-1]==0
        assert all(0 in opts(m,()) for m in W) and step(base,0)==base
        result.append(dict(no=no,word=W,shift_S=fs,shift_e=fe))
    return {'profiles':result, 'main':len(result),'survivors_by_S':0,
            'survivors_by_e':0, 'without_shared_bits':len(result)}
if __name__=='__main__':print(json.dumps(main(),indent=1))
