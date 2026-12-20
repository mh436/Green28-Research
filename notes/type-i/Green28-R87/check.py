from collections import Counter
import json
# coordinate tuple (g,v,S,d), symbolic, positive tested using (K,B0,2r,d)
class I(tuple):
 def __add__(s,t):return I(a+b for a,b in zip(s,t))
 def __sub__(s,t):return I(a-b for a,b in zip(s,t))
 def __mul__(s,k):return I(k*a for a in s)
 __rmul__=__mul__
 def __repr__(s):return ''.join(str(x)+q for x,q in zip(s,'gvSd') if x) or '0'
g,v,S,d=[I(int(i==j) for i in range(4)) for j in range(4)]
o=0*g;D=v-g;K=D-3*S;B0=g-D;e=S-d;b=S-2*d
def coords(i):
 a,b,c,d=i
 return a+2*b,a+b,3*a+6*b+c,6*a+12*b+2*c+d
def le(i):return max(coords(i))<=0
def lt(i):return i!=o and le(i)

# All indices below have implicit +t with 0<=t<=K.  Hence before() tests
# negativity at the largest t. Coinciding tuples need not be identified.
def before(i):return lt(i+K)
def symbolic(drop=''):
    rows=[]
    def add(a,b=(),n=0):
        # sum a >= sum b + n
        q=Counter(a)
        q.subtract(b)
        rows.append(({i:c for i,c in q.items() if c and not before(i)},n))
    def G(i):return (i,i-S,i-2*S)
    def T(i):return (i,i-S,i-e)
    def F(i):return T(i)+T(i-e)+T(i-S)
    A,V,C,P=g,v,D,o-B0
    for i in [o,g-2*S,v-S]:
        add([i],n=1)
    for i in [o,C,P,o-e,o-S,o-2*S,o-b,P-S,P-e]:
        add([],G(i),-1)
    # g+(t-S),g+(t-e) and their shifts. For i+v both g,v terms enter.
    for p0 in [S,e]:
        # L_(g+v+t-p0)>=0, so G there >= L_(A-p0)+L_(V-p0)
        add(G(g+v-p0)+G(o-p0)*2+G(C-p0),G(A-p0)+G(V-p0)+G(P-p0))
        add(G(A+A-p0)+G(o-p0),G(A-p0))
        add(G(C-p0+v)+G(P-p0),G(C-p0))
    # G_V consumed, since G_t=1
    add([],G(V),-1)
    add(G(P),G(C))
    # 2g+t-S -> light a forces c_A <= h, whence T_A=1 (c_t=h)
    add(T(A),[2*g-S])
    # If p+g+v+t-2S has a light and c_(g+t-2S)=h, then c_(v+t-2S)=0.
    # At p+v+t-2S, c_(C-2S)=h then requires T_(V-2S).
    if drop!='light':
        add(T(V-2*S)+T(o-2*S)+T(P-2*S),T(g+v-2*S)+T(A-2*S)+T(C-2*S),-2)
        # second pair: T_(g+v-e)=1 caps c_(v-e); T_(C-e)=1 with
        # T_(P-e)=0 gives h. v reads at most h on this nonempty row.
        add(T(V-e)+T(P-e),T(g+v-e)+T(C-e),-1)
    # W_alpha and W_C when F_alpha or F_C is positive. W_V always.
    # Z_(alpha-2e) -> F_alpha>0 hence G_alpha >= Z_(alpha-2e)
    add(G(P),[P-2*e])
    if drop!='empty':
        # L_C=0 and Z_(V-2e)=1 force G_(t-b)>=1 if F_C>0.
        for m in F(C):add(G(o-b),[V-2*e,m],-1)
    for j in [o-3*S,o-S-e,o-2*S-e,P,P-2*S-e,o-b,o-b-S,o-b-2*S]:
        assert lt(j)
        if drop!='order':
            for a in (g-S,v-2*S,g+2*S,v+S):add([j+a],[j])
    var=sorted({x for row,n in rows for x in row})
    for i in var:
        for a in (g,v,D,S,d,e):
            if i+a in var:add([],[i,i+a],-1)
    stats=Counter()
    def solve(vals):
        stats['nodes']+=1
        while True:
            old=len(vals)
            split=None
            for row,n in rows:
                rem=n-sum(c*vals[i] for i,c in row.items() if i in vals)
                left=[(i,c) for i,c in row.items() if i not in vals]
                slack=sum(max(0,c) for i,c in left)-rem
                if slack<0:
                    stats['cuts']+=1
                    return None
                for i,c in left:
                    if abs(c)>slack:vals[i]=int(c>0)
                if rem>0 and left and (split is None or len(left)<len(split)):split=left
            if old==len(vals):break
        if not split:
            assert all(sum(c*vals.get(i,0) for i,c in row.items())>=n for row,n in rows)
            return [i for i in var if vals.get(i)]
        k=split[0][0]
        for bit in [0,1]:
            a=solve({**vals,k:bit})
            if a is not None:return a
        return None
    return dict(variables=len(var),constraints=len(rows),stats=stats,witness=solve({}))
def main():
    out={k:symbolic(k) for k in ['all','light','empty','order']}
    assert out['all']['witness'] is None
    assert all(out[k]['witness'] for k in ['light','empty','order'])
    print(json.dumps(out,sort_keys=True,indent=2))
main()
