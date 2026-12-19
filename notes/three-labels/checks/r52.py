"""R52. Independent exact local checks, not a Lean proof or a search for dice."""
from collections import defaultdict, deque, Counter
from hashlib import sha256
from itertools import product
from pathlib import Path
import sys, json

ROOT = Path(__file__).resolve().parent
assert __debug__


# Propagation only removes values lacking support in a local relation.
# Different symbolic positions can coincide under specialization. Keeping
# separate variables in that event only relaxes the system.
class Net:
    def __init__(self):
        self.rels = []
        self.watch = defaultdict(list)
        self.init = {}

    def rule(self, label, ids, fn):
        for k in ids:
            if k not in self.init:
                self.init[k] = (0,1) if k[0] in 'zr' else (-1,0,1)
            self.watch[k].append(len(self.rels))
        accepted = [a for a in product(*(self.init[k] for k in ids))
                    if fn(*a) and len(set(zip(ids,a))) == len(set(ids))]
        self.rels.append((label, ids, accepted))

    def check(self, minus='', preset=()):
        val = self.init.copy()
        for k,x in preset:
            assert x in val[k]
            val[k] = (x,)
        q = deque(range(len(self.rels)))
        while q:
            label, ids, opts = self.rels[q.popleft()]
            if label == minus:
                continue
            pos = [o for o in opts if all(x in val[k] for k,x in zip(ids,o))]
            if not pos:
                return label, len(val)-sum(len(a)>1 for a in val.values())
            for j,k in enumerate(ids):
                new = tuple(sorted(set(o[j] for o in pos)))
                if new != val[k]:
                    val[k] = new
                    q.extend(self.watch[k])
        return 'undecided',len(val)-sum(len(a)>1 for a in val.values())


# All indices below are A plus an integral linear form in b,m,d. For the
# equal case only, replace b by 3m. No numeric value of any index is input.
class Offset(tuple):
    def __add__(self,other):
        return Offset(x+y for x,y in zip(self,other))
    def __sub__(self,other):
        return Offset(x-y for x,y in zip(self,other))
    def __rmul__(self,k):
        return Offset(k*x for x in self)


def symbolic(case):
    b,m,d,A = [Offset(o) for o in [(1,0,0),(0,1,0),(0,0,1),(0,0,0)]]
    if case == 'equal':
        b = 3*m
    L = b-2*m
    al,be = (L,m) if case=='beta' else (m,L)
    l = be+m
    B,y,t = l,m,be
    T=t-d
    e=b+d
    g=b+2*d
    net=Net()
    rule=net.rule
    touched=set()
    def z(i):
        return ('z',i)
    def j(i):
        return ('j',i)
    def c(i):
        return ('c',i)  # negative of the linear coordinate in a
    def seed(k,v=1,name='input'):
        rule(name,[k],lambda x:x==v)
    def base(i):
        if i in touched:
            return
        touched.add(i)
        rule('series',[j(i),j(i-b),z(i)],lambda u,v,w:u+v==w)
        rule('coordinate',[j(i),c(i),z(i-d)],lambda u,v,w:u+w==v)
        # At every requested position i<4b (relative offset),
        # Z_i=1 implies J_i>=0. The same holds for Z_{i-b}=1.
        rule('unit sign',[z(i),j(i)],lambda u,v:not u or v>=0)
        if i in certified:
            rule('strict blocker',[j(i),c(i)],lambda u,v:u!=-1 or v==-1)
    def sep(i,k):
        assert i-k in [b,d,e,2*m,b+m,b-m]
        rule('no equal sum',[z(i),z(k)],lambda x,y:x+y<=1)
    def anchor(i):
        # c_{i+b}=a is sufficient to activate this anchor. For i=T-3b
        # the contact argument guarantees i>=0 whenever it is used.
        rule('same ray',[j(i),j(i+b),j(i+2*b)],lambda a,v,w:(a,w)!=(1,1) or v==-1)
        f=('r',i)
        hit=c(i+b)
        for q in (i,i+b,i+2*b,i-d,i+b-d):
            base(q)
        rule('anchor',[hit,c(i),c(i+2*b),j(i)],
             lambda x,y0,y1,y2:x!=-1 or y0==y1==y2==1)
        rule('side d',[hit,j(i-d),j(i+b-d)],
             lambda x,a0,a1:x!=-1 or a0==a1==0)
        for kind,read in [(1,[i+al,i+be,i+2*b+m]),
                          (0,[i+2*b-al,i+2*b-be,i-m])]:
            for r in read:
                base(r)
                base(r-b)
                rule('N slots',[hit,f,c(r)],lambda x,p,v:x!=-1 or v==int(p==kind))
                rule('M in N',[hit,c(r-b),c(r)],lambda x,v,w:x!=-1 or v!=-1 or w==1)
            rule('M mass',[hit,f]+[c(r-b) for r in read],
                 lambda x,p,*vals:x!=-1 or p!=kind or -1 in vals)
        # A column already using a cannot supply another positive term.
        rule('u column',[hit,c(i+b+m),c(i+l)],
             lambda x,v,w:x!=-1 or v!=-1 or w==0)

    def norm(i,tag):
        # Particular cases only. W_i=G_i-G_{i-g}, including the proved
        # vanishing correction at n=u-m+d. Check positivity by any
        # nonzero fractional coordinate in the three low-weight slots.
        for q in (i-g,i-2*b,i-g-2*b,i-b,i-b-d,i-b-e):
            base(q)
        ids=[z(i),j(i-2*b),z(i-g),j(i-g-2*b)]
        rule(tag,ids,lambda a,x,y,k:abs(a+x-y-k)<=1)
        for v in [i-b,i-b-d,i-b-e]:
            rule(tag,ids+[c(v)],lambda a,x,y,k,r:r==0 or a+x<=y+k)

    # These offsets are strictly below 3b, so i_actual+b<u.
    centers={A,B,y,t,T-3*b}
    if case=='beta':
        centers.update((L,B+m))
    certified={i+b for i in centers}|{T-d,T+b,T-2*b,T-b,t-b}
    for i in sorted(centers):
        anchor(i)
    seed(j(2*b))
    seed(j(B+2*b))
    rule('R51 alternate',[z(2*b),z(B+2*b)],lambda x,y:x+y==1)
    seed(c(t))
    seed(j(t+2*b),name='translation beta')
    seed(j(y+2*b),name='translation m')
    for i in [A,B,y,t,L]:
        if i==L and i not in centers:
            continue
        sep(i+2*b,i+b)
    for i in [T,T+b,T-b,T-2*b,T-3*b,t+2*b,t+b,t,t-b,
              T-d,T-g,T+b-d,T+2*b,T-2*b-d]:
        base(i)
    sep(t,T)
    sep(T,T-b)
    sep(T,T-d)
    sep(t+2*b,T+b)
    rule('R51 obstruction',[j(T),z(T+b-d)],lambda p,q:not (p==1 and q==1))
    norm(t+2*b,'contact W')
    rule('excess',[c(T+b),c(T+b-d),c(T-d)],lambda x,y,w:(x,y,w)!=(-1,1,-1))
    if case=='beta':
        # Z_m, Z_L, and the predecessor Z_(L-m) with R50.
        seed(j(B+m+2*b),name='translated v')
        sep(B+m+2*b,y+2*b)
        seed(j(L+2*b),name='translation L')
        seed(j(L-m+2*b),name='predecessor')
        seed(j(B+L-m+2*b),name='predecessor')
    if case=='alpha':
        seed(j(y+b-2*d),0,name='R51 boundary')
        norm(y+2*b,'upper W')
        x=B+2*b
        norm(x+b+d,'corrected W')
        sep(x+d,x)
        sep(x,x-d)
        sep(y-2*d,A-b-2*d)
        sep(y-2*d,B-b-2*d)
        for i in (x+d,B,B-d,B-b-d,A-d,A-b-d,y-2*d,y+b-2*d):
            base(i)
    return net, (z(t+2*b),j(T),z(2*b),('r',T-3*b))+((z(y+2*b),) if case=='alpha' else ())



def closure():
    results = {}
    deletions = {'equal':['M mass'], 'alpha':['R51 boundary','upper W','corrected W','side d'],
                 'beta':['predecessor','translated v']}
    for case in ('equal','alpha','beta'):
        net,keys=symbolic(case)
        choices=list(product(*[net.init[k] for k in keys]))
        def run(drop=''):
            return Counter(net.check(drop,list(zip(keys,row)))[0] for row in choices)
        normal=run()
        assert 'undecided' not in normal
        minus={label:run(label)['undecided'] for label in deletions[case]}
        assert all(minus.values())
        results[case]=dict(variables=len(net.init),relations=len(net.rels),
                           branches=len(choices),contradictions=normal,
                           undecided_after_removal=minus)
    return results


def sign(x,y=0,z=0):
    # Integer determinant for the basis 1,a,a^2, with a^3=1-a.
    # The two nonreal conjugates give a positive factor for nonzero input.
    (p,q,r),(s,t,u),(v,w,k)=(x,z,y),(y,x-z,z-y),(z,y,x-z)
    det=p*(t*k-w*u)-q*(s*k-u*v)+r*(s*w-t*v)
    return (det>0)-(det<0)


def readouts():
    # Real positive rows represented by constant and linear coordinates.
    H,A,I,O=(1,-1),(0,1),(1,0),(0,0)
    four=[O,H,A,I]
    def add(*args):return tuple(map(sum,zip(*args)))
    def mul(n,x):return tuple(n*v for v in x)
    assert sign(2,-3)<0 and sign(3,-4)>0 and sign(-1,1,1)>0
    rows=[]
    for x,y,n,k in product(four,four,range(4),range(2)):
        if add(x,y,mul(n,A),mul(k,I)) in [O,I]:
            rows.append((x,y,n,k))
            if x==A:assert y==H
            if x==H:assert y!=H
    # Two h readings leave x=1-2h or 1-3h. Count extensions with
    # up to two four-valued slots, any small label and integer terms.
    second=[]
    for k in (2,3):
        left=add(I,mul(-k,H))
        assert 0<sign(*left) and sign(*add(left,mul(-1,A)))<0
        for x,y,n,j in product(four,four,range(4),range(2)):
            if add(left,x,y,mul(n,A),mul(j,I))==I:
                second.append([k,x,y,n,j])
    assert second==[[2,H,H,0,0]]
    # Classify G without its predecessor. j=i-l-2d. The remaining
    # contradictions are (j,j+d) and (i-L-2d,i-L).
    for r in range(2,25):
        b=2*r
        for m in range(1,b//3+1):
            L=b-2*m
            for be,d,i in product({m,L},range(1,r),range(b)):
                ell=be+m
                j=i-ell-2*d
                if j<0:continue
                if be==m:
                    assert (i-m-d)-m==j+d
                else:
                    assert j<m and j+m==i-L-2*d and (i-L)+(b-2*d)-(j+m)==b
    return dict(four_value_rows=len(rows),second_row=second)


def mass():
    # U triangle; a saturated M entry uses an entire row and column.
    # Choose a subset of F entries to read a and of G entries to read h.
    idx=[(0,1),(1,2),(2,0),(1,0),(2,1),(0,2)]
    stat=Counter()
    for p,mode in product((0,1),('seed','carried')):
        for picks in product((0,1),repeat=6):
            arow=[0]*3;hrow=[0]*3;ac=[0]*3;hc=[0]*3
            for slot,bit in enumerate(picks):
                x,y=idx[slot]
                if (slot<3)==bool(p):
                    arow[x]+=bit;ac[y]+=bit
                else:
                    hrow[x]+=bit;hc[y]+=bit
            if any(x+y>1 for x,y in zip(arow+ac,hrow+hc)):continue
            # One external source at coefficient e; the other is
            # either the b column with total <=a, or a unit at q.
            feasible=False
            for extra in ((0,0,0),(1,0,0),(0,1,0),(0,0,1)):
                n=[1-x-y for x,y in zip(arow,extra)]
                if any(x<y for x,y in zip(n,hrow)):continue
                if mode=='seed':
                    if sign(-sum(hrow),sum(n)-1+sum(hrow))>0:continue
                elif sum(hrow) or sum(n)>1:continue
                feasible=True
            if feasible:
                stat[mode+'_'+str(sum(arow))]+=1
                assert sum(arow)>=1
    # Without the b-column bound, all three rows could take a from b.
    assert sign(-2,3)>0  # 2(a-h)>a
    return stat


def local():
    # A notional long-side word strictly below the first extra U.
    # No inference of a full polynomial product or of a short-side word.
    b,d,m=26,3,2
    zz={0,2,20,22,32,40,42}
    assert all(x-k not in zz for x in zz for k in (b,d,b+d,2*m,b+m,b-m))
    assert all(i+b-2*d in zz for i in zz if i<b+2*d)
    j=[]; c=[]
    def get(i):return c[i] if i>=0 else 0
    for i in range(4*b):
        j.append(int(i in zz)-(j[i-b] if i>=b else 0))
        c.append(j[i]+int(i-d in zz))
        assert c[i] in (-1,0,1)
        # Formal row q+i with all earlier unspecified integers set to 0.
        n=sum(i-x in zz for x in (0,d,b+d))
        assert n==c[i]+get(i-b) and (c[i]==1)+(get(i-b)==1)<=1
    out={}
    for ell in [2*m,b-m]:
        edges=((0,ell),(ell,b+m),(b+m,0),(ell,0),(b+m,ell),(0,b+m))
        lines=[]
        for i in sorted(x for x in zz if x<b):
            assert [get(i+k*b) for k in range(3)]==[1,-1,1]
            n=[get(i+b+x-y) for x,y in edges]
            t=[get(i+x-y) for x,y in edges]
            assert n in ([1]*3+[0]*3,[0]*3+[1]*3)
            assert -1 in t and all(p!=-1 or q==1 for p,q in zip(t,n))
            lines.append([i,'F' if n[0] else 'G',n,t])
        assert [r[1] for r in lines]==list('FGFG')
        out[str(ell)]=lines
    # Directional caveat: swapping a nonsymmetric word around the
    # last unit reverses it, not the difference autocorrelation.
    rev={max(zz)-i for i in zz}
    diff=lambda w:Counter(x-y for x in w for y in w)
    assert rev!=zz and diff(zz)==diff(rev)
    return dict(b=b,d=d,m=m,z=sorted(zz),both_orders=out,reverse=sorted(rev))


def offsets():
    # Verify index arithmetic only. Include a remote u, exact contacts
    # and both sides of n=u; the sign argument itself is symbolic.
    count=Counter()
    for b in range(4,46,2):
        for m in range(1,b//3+1):
            L=b-2*m
            for d in range(1,b//2):
                for al,be in sorted({(L,m),(m,L)}):
                    l=be+m
                    for u in {7*b+d-be,8*b,101*b+3}:
                        v,w=u+l,u+b+m
                        A,B=u-4*b,v-4*b
                        t=A+be
                        assert t==B-m
                        T=t-d
                        assert T>=3*b
                        for i in (A,B,A+m,t,T-3*b,A+L):
                            assert 0<=i and i+2*b+m<u and i+b+w<u+v-b
                            assert (b+i+u-v,b+i+v-w,b+i+w-u)==(i+al,i+be,i+2*b+m)
                            assert (b+i+v-u,b+i+w-v,b+i+u-w)==(i+2*b-al,i+2*b-be,i-m)
                        count['geometries']+=1
                        if 3*m==b:count['equal']+=1
                        if be==m:
                            f=L-m
                            assert f<al and v+f<u+b
                            assert A+f==A+L-m and B+f==A+L+m
                        if al==m:
                            x=B+2*b; n=x+b+d; y=A+m
                            assert n==u-m+d and n<v and n<u+b
                            assert y+3*b-d==w-2*b-d
                            assert T-3*b+2*b-be==A-b-d
                            assert T-3*b+2*b+m==B-b-d
                            assert y-2*d-(A-b-2*d)==w-u
                            assert y-2*d-(B-b-2*d)==w-v
                            assert (d-m)+(b-2*d)==l-d
                            count[['n_below_u','n_at_u','n_above_u'][(n>u)-(n<u)+1]]+=1
    return count


def correction():
    # Compare actual division H*Z/U against its first correction.
    # Test the wrong truncated formula on deliberately invalid masks too.
    count=Counter()
    example={}
    for b in range(6,32,2):
        for d in range(1,b//2):
            for m in range(1,b//3+1):
                u=8*b;v=u+b-m;w=u+b+m;g=b+2*d
                n=u+d-m
                for forced in (False,True):
                    Z={0,m,b-2*m}
                    if d>=m:
                        if forced:Z.add(d-m)
                        else:Z.discard(d-m)
                    if 0 not in Z:continue
                    W=[];J=[];G=[]
                    def at(a,k):return a[k] if k>=0 else 0
                    for k in range(n+1):
                        HZ=sum(int(k-i in Z)-int(k-i-g in Z) for i in (0,b,2*b))
                        W.append(HZ-sum(at(W,k-i) for i in (b,u,v,w)))
                        J.append(int(k in Z)-at(J,k-b))
                        G.append(int(k in Z)+at(J,k-2*b))
                    naive=G[n]-at(G,n-g)
                    assert W[n]==naive-int(d-m in Z)
                    count['series']+=1
                    if naive!=W[n]:
                        key='equality' if n==u else 'strict'
                        count['mismatch_'+key]+=1
                        if b>3*m and m>1 and (n==u or d-m!=m):
                            example[key]=dict(b=b,d=d,m=m,Z=sorted(Z),naive=naive,true=W[n])
    assert all(count['mismatch_'+x] and x in example for x in ('equality','strict'))
    return dict(counts=count,formal_counterexamples=example)


def main():
    data=dict(rows=readouts(),mass=mass(),local=local(),
              offsets=offsets(),corrections=correction(),closure=closure())
    result=(json.dumps(data,sort_keys=True,indent=2)+'\n').encode()
    path=ROOT/'r52.json'
    if path.exists():
        assert path.read_bytes()==result
        print('Exact replay OK',sha256(result).hexdigest())
    else:
        sys.stdout.buffer.write(result)


if __name__=='__main__':
    main()
