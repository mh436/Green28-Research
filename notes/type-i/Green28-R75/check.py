"""Python standard library. Run in isolated mode. Coefficients are in the basis 1,a,a^2."""
from collections import defaultdict, Counter
from itertools import product
import json

O=(0,0,0)
ONE=(1,0,0)
A=(0,1,0)
H=(1,-1,0)
def add(*args):
    return tuple(map(sum,zip(*args))) if args else O
def neg(x):return tuple(-j for j in x)
def light(x):
    i,j,k=x
    return k,i-k,j

def exact_family(m):
    g,e,S,v=75,24,40,2001
    p=((m-1)*v+31)//2
    D=(m-1)*v+g
    assert D==2*p+44
    U={i*v+t for i in range(m) for t in (0,g)}
    assert {D-i for i in U}==U and max(U)==D
    Z={0,30,35,48,83}
    T=Counter(z+t for z in Z for t in (0,e,S))
    assert max(T.values())==1
    # Solve each original occupied equation; if all terms zero, allow 0
    # or 1 and propagate exactly the common a-coordinate instead of a bit.
    Hpol={}
    for j in range(v+e+1):
        Hpol[j]=T[j]-sum(Hpol[j-t] for t in U if 0<t<=j)
    assert [Hpol[i] for i in (e,g+e,v+e-g,v+e)]==[1,-1,0,-1]
    assert T[v+e]==0 and T[g+e]==0 and 2*g+e<v
    assert sum(Hpol.get(v+e-t,0) for t in U-{0,v})==0
    assert (g+e)+v==(v+e)+g
    assert add(A,A,H)==(1,1,0)
    # Also follow reflected row, no v+g is needed.
    assert {D,D-g,D-v}<=U and add(H,A,A)==(1,1,0)
    return dict(m=m,p=p,rows=[p+g+e,p+v+e,p+v+g+e],reflected=p+D+e)

def words():
    # The whole two-term ordinary recurrence, independently of an actual Z.
    # Whenever the fractional part is zero, keeping a zero suffices here.
    cnt=Counter()
    for g in range(1,4):
        for v in range(2*g+1, min(11,3*g+5)):
            for a in range(g):
                if 2*g+a>=v: continue
                for T in product(range(2),repeat=v):
                    if not T[a] or T[g+a]:continue
                    cs=[]
                    for j in range(v):
                        x=add(cs[j-g] if j>=g else O,A if T[j] else O)
                        c=add(ONE,neg(x)) if x!=O else O
                        if c not in (A,H,O):break
                        cs.append(c)
                    else:
                        cnt['valid_prefix']+=1
                        assert [cs[a+i*g] for i in range(3)]==[H,A,H]
                        assert cs[v-g+a][1]==-sum((-1)**(k-1)*T[v+a-k*g]
                             for k in range(1,(v+a)//g+1))
                        # Include masks for all later units in range
                        # and the light contribution at the first test row.
                        for sel in range(1<<(g+a)):
                            lag=[j+1 for j in range(g+a) if sel>>j&1]
                            for z in (0,1):
                                if add(H,cs[v-g+a],*(cs[a-t] for t in lag if t<=a),
                                       A if z else O)!=ONE:continue
                                cnt['first_row']+=1
                                assert cs[v-g+a]==(O if z else A)
                                assert not any(T[a-t] for t in lag if t<=a)
                                if add(A,*(cs[g+a-t] for t in lag))!=ONE:continue
                                cnt['second_row']+=1
                                assert sum(T[g+a-t] for t in lag)==1
                                cnt['mark' if z else 'unmarked']+=1
                                if g not in lag:cnt['not_g']+=1
    assert min(cnt[n] for n in ('unmarked','mark','not_g'))>0
    return cnt

def seam():
    # At n=p+g the unit g can read an a^2 term cancelling -a^2
    # from a light h; this formal row is not an actual factorization.
    residue=add(ONE,neg(H),neg(light(H)))
    assert residue==(0,0,1) and add(H,residue,light(H))==ONE
    # T may be binary with no genuine Z. The first p+eta+v
    # forbiddance uses the reflected unit, or a zero c_{v+eta}.
    assert add(H,A)==ONE and add(H,A,A)!=ONE
    return {'formal_row':['h','a^2','a*h'],'sum':ONE}

if __name__=='__main__':
    print(json.dumps(dict(family=[exact_family(n) for n in (6,8,10,40,200)],
         relaxed_prefix=words(),negative=seam()),sort_keys=True,indent=2))
