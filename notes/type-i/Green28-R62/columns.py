"""No witnesses are taken from the comparison program. Keep all words by multiplicity."""
from collections import defaultdict
import json
def solve(mode):
    letters=[]
    for m in range(256):
        z,a,b,c,d,e,f,g=(m>>j&1 for j in range(8))
        F=(z+a+b,a+c+d,b+d+e)
        if max(F)>1 or f*(a+c) or g*(d+c): continue
        letters.append((m,F,z+b+e,f+c+g))
    base=(0,0,(0,0,0),(0,0,0),0,0,0,0,0,0)
    layer={base:1}
    records=[]
    for n in range(10 if mode==2 else 9):
        out=defaultdict(int);fails=0
        for (p,q,h1,h2,L1,L2,V1,V2,Y1,Y2),count in layer.items():
            for m,F,G,B in letters:
                if (p|q)&m:continue
                if mode>=1 and n==0 and m&128: continue
                if mode==2 and n==1 and (p,m)==(64,8):continue
                h=tuple(v-x-y for v,x,y in zip(F,h1,h2))
                if any(sorted((x,y,z)) not in ([0,0,0],[0,0,1],[-1,0,1])
                       for x,y,z in zip(h,h1,h2)):continue
                L=G-L1-L2; V=B-V1-V2; Y=sum(h)-Y1-Y2
                if V<0 or abs(L-V)>1:continue
                if L<V and (any(h) or Y or Y1 or Y2):continue
                if L<0:
                    fails+=count
                else:out[m,p,h,h1,L,L1,V,V1,Y,Y1]+=count
        records.append([n,len(out),sum(out.values()),fails])
        layer=out
    return records
if __name__=='__main__':
    a,b,c=[solve(mode) for mode in range(3)]
    assert all(not z[-1] for z in a[:-1])
    assert (a[-1][-1],b[-1][-1],c[8][-1])==(8,4,0)
    assert c[9][-1]==22  # extension control, not solutions
    print(json.dumps(dict(unrestricted=a,first=b,geometry=c),indent=2))
