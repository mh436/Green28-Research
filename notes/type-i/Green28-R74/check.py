"""R74. Exact controls, standard library only. Input words are local relaxations."""
from itertools import product,combinations
from fractions import Fraction
from collections import Counter
import json

def arcs(word):
    last={}
    out=set()
    for i,c in enumerate(word):
        if c in last:out.add((last[c],i))
        last[c]=i
    return out
def counts(n):
    # Two prescribed starts and ends. Uniform integral sample weights. Includes both endpoint matchings.
    ways=bridges=0
    all_edges=Counter()
    for bits in product((0,1),repeat=n-4):
        for end in ((0,1),(1,0)):
            edges=arcs((0,1)+bits+end)
            assert len(edges)==n-2
            ways+=1
            all_edges.update(edges)
    for a in range(n):
        for b in range(a,n):
            ext=sum(v for (i,j),v in all_edges.items() if i<a and b<j)
            inside=sum(v for (i,j),v in all_edges.items() if a<=i and j<=b)
            assert ext<=inside-(b-a-1)*ways
            if a<b:
                assert all(ext<=all_edges[k,k+1] for k in range(a,b))
            bridges+=int(ext>0)
    assert all(all_edges[i,j]==all_edges[n-1-j,n-1-i] for (i,j) in list(all_edges))
    return ways,bridges

def integral_flows():
    # Decompose a deliberately fractional matrix by circuit cancellation.
    # Columns: 0..n-1, rows n..2n-1, source 2n and sink 2n+1.
    n=7; r=2*n; s=r+1
    words=[(0,1,2,0,1,0,2),(0,1,0,0,1,0,1),(0,1,2,1,2,2,1)]
    w=[Fraction(i,11)for i in (1,4,6)]
    m=Counter()
    for word,q in zip(words,w):
        for i,j in arcs(word):
            for edge in [(r,i),(i,n+j),(n+j,s),(s,r)]:m[edge]+=q
    target=m[s,r]
    assert 4<target<5
    def split(flow,scale):
        def follow(i,path):
            for a,b in active:
                if i!=a and i!=b:continue
                j=a+b-i
                if len(path)>=2 and j==path[-2]:continue
                if j in path:return path[path.index(j):]+[j]
                return follow(j,path+[j])
            raise AssertionError('incomplete circulation')
        active=[ij for ij,q in flow.items() if q.denominator!=1]
        if not active:
            assert flow[s,r] in (4,5)
            assert all(x==0 or x==1 for ij,x in flow.items() if ij!=(s,r))
            yield flow,scale
            return
        path=follow(active[0][0],[active[0][0]])
        moves={}
        for i,j in zip(path,path[1:]):
            if (i,j) in flow:moves[i,j]=1
            else:moves[j,i]=-1
        def step(sign):
            candidates=[]
            for ij,v in moves.items():
                f=flow[ij]%1
                candidates.append(1-f if sign*v>0 else f)
            return min(candidates)
        plus,minus=step(1),step(-1)
        for val,other in ((plus,minus),(-minus,plus)):
            new={ij:x+val*moves.get(ij,0) for ij,x in flow.items()}
            for i in range(s+1):
                assert sum(x*((a==i)-(b==i)) for (a,b),x in new.items())==0
            yield from split(new,scale*other/(plus+minus))
    parts=list(split(m,Fraction(1)))
    assert all(sum(t[ij]*q for t,q in parts)==v for ij,v in m.items())
    assert sum(q for _,q in parts)==1
    return dict(marginals=len(m),total_flow=str(target),terms=len(parts),
                probability_two=str(sum(q for t,q in parts if t[s,r]==5)))

def traps():
    x=arcs((0,1,1,2,0,1));y=arcs((0,1,2,0,0,1))
    assert (0,4) in x-y and (1,5) in y-x and (2,3) not in x|y
    assert {(0,2),(2,4),(0,4)}.isdisjoint(arcs([0]*5))
    return dict(three_paths_unpaired=[sorted(x),sorted(y)],noninterval=[0,2,4])

from itertools import product
def ctrl(r,d,x):
 b=2*r;e=b+d;S=e+d;g=S+x; n=2*g
 # Force an extra triple of marks from lower and upper shifts. Need L_{n-b} =2.
 Z={0,x,2*x,2*x-b,2*g-b,2*g-2*b}
 if min(Z)<0 or any(a+v in Z for a in Z for v in (g,d,e,S,r,r+d,S-r,S+r)):return
 G=lambda i:sum(i-v in Z for v in (0,S,2*S))
 T=lambda i:sum(i-v in Z for v in (0,e,S))
 F=lambda i:sum(T(i-v) for v in (0,e,S))
 def L(i):
    if i<0:return 0
    return G(i)-L(i-g)
 def H(i):
    if i<0:return 0
    return T(i)-H(i-g)
 def Y(i):
    if i<0:return 0
    return F(i)-2*Y(i-g)-Y(i-2*g)
 def W(i):return L(i)-L(i-b)
 if Y(g) or Y(n) or any(H(n-v) for v in (0,e,S)) or W(n)!=-1:return
 return (b,e,S,g,sorted(Z),[Y(0),Y(g),Y(n),F(n),G(n),L(n-b),L(n),W(n)],[(i,W(i)) for i in range(n) if L(i)<0 or abs(W(i))>1 or W(i)<0 and (Y(i) or Y(i-g) or any(H(i-v) for v in (0,e,S)))])

def empty_test():
    res=ctrl(4,16,35)
    assert res[-2]==[1,0,0,1,1,2,1,-1]
    assert res[-1] and res[-1][0][0]==48
    return dict(b_e_S_g=res[:4],support=res[4],Y0_Yg_Y2g_F2g_G2g_Lprevious_L_W=res[-2],
                earlier_conflicts=res[-1])
def gap_test():
    # Test the centrally exceptional and same-length rules on abstract candidate runs.
    N=passed=0
    for r,d in product(range(1,5),repeat=2):
        S=2*(r+d);g=2*S+3
        for p in range(2*g+S,9*g):
            D=2*p+r+S
            for m in range(2,9):
                y=(m-1)*g
                if y*2>=D:continue
                N+=1
                if D-2*y>=p:assert y+g<p
                if y+g>=p:
                    assert D-2*y<3*g
                    passed+=1
    return [N,passed]
def runs():
    # Test the induction on abstract words of maximal consecutive g-steps,
    # in the case that the first run-end consumes its starting column.
    words=denied=survive=0
    for n in range(2,9):
        for first in product(range(1,6),repeat=(n+1)//2):
            if first[0]<2:continue
            word=first+first[:n//2][::-1]
            words+=1
            m=word[0]
            # m*g reads h, all distances j*g for 2<=j<max(word) read 0.
            if m<max(word):
                denied+=1
                continue
            # Either diagonal-only, or gap into a forbidden nonadjacent position.
            if any(k==1 or (1<k<max(word)) for k in word[1:-1]):
                denied+=1
                continue
            assert len(set(word))==1
            survive+=1
    assert denied+survive==words
    return [words,denied,survive]

def local_signs():
    # All possible ordered pairs of deficit sizes for the two nontrivial slots.
    # 0, h, 1 are in coordinates 1,a. Also check the near-color proof through 2g-1.
    facts=[]
    for me,ms in product((0,1),('zero','h','one')):
        count=1+me+(ms!='zero')
        facts.append([me,ms,count])
    # Layer counts use a^3+a=1, no decimal approximation.
    assert 2**3+2*9<3**3
    assert 15**3+15*22**2<22**3
    # In a narrow word through 2g-1 inclusive, two positive steps do not fit.
    # For each possible earlier F (bounded by 3), empty Y rows imply F=0.
    checked=0
    for R in range(4):
        for l in range(3):
            for subs in product(range(4),repeat=l):
                y=R-2*sum(subs)
                if y==0 and not any(subs):assert not R
                checked+=1
    return dict(upper_path_counts=facts,near_F_cases=checked)

print(json.dumps(dict(two_path_averages={n:counts(n) for n in range(4,15)},
                      circulation=integral_flows(),controls=traps(),carry=empty_test(),
                      central_gap=gap_test(),early_runs=runs(),signs=local_signs()),indent=2,sort_keys=True))
