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
    # i=g+t-p0. The only two rows going past 3g are i+v.
    for p0,key in [(S,"omega"),(e,"nu")]:
        assert lt(g+v-p0+K-(2*v-2*S)) and lt(g+v-p0+K-(4*g-S-d))
        assert before(A-p0-v) and before(2*g-p0-3*g)
        if drop!=key:
            add(G(g+v-p0)+G(o-p0),G(A-p0))
        # v-slot here is t+B0-p0, not t-B0-p0. Retain only the g-slot.
        assert 2*g-p0-v == B0-p0 and 2*g-p0-v != P-p0
        add(G(2*g-p0)+G(o-p0),G(A-p0))
    add([],G(V),-1)
    add(G(P),G(C))
    for i in [A,V,V-S,V-e,C-S,C-e,g+v-S,g+v-e,A-S,o-S,P-S,P-e]:
        add([],T(i),-1)
    if drop!='light':
        add(T(A),[2*g-S])
        # T_(A-S)=T_omega=T_(V-S)=1 and T_(t-S)=0
        # force T_(C-S)=1 and T_(alpha-S)=0.
        u=T(A-S)+T(g+v-S)+T(V-S)
        add(T(C-S)+T(o-S),u,-2)
        add(T(o-S),u+T(P-S),-3)
        # At p+V, T_V=1 and c_t=h force c_C=0. At p+C with
        # T_C=0 this makes c_alpha integral, hence T_alpha=0.
        assert C-g == P and V-g == C and V-v == o
        add(T(C),T(P)+T(V),-1)
        # At p+nu the light caps c_(V-e). At p+V-e three
        # ordinary slots <=h cannot fill the row with no light.
        add(T(V-e)+T(P-e),T(g+v-e)+T(C-e),-1)
    # W_alpha and W_C when F_alpha or F_C is positive. W_V always.
    # Z_(alpha-2e) -> F_alpha>0 hence G_alpha >= Z_(alpha-2e)
    add(G(P),[P-2*e])
    if drop!='empty':
        # L_C=0 and Z_(V-2e)=1 force G_(t-b)>=1 if F_C>0.
        for m in F(C):add(G(o-b),[V-2*e,m],-1)
    for j in [o-3*S,o-S-e,o-2*S-e,P,o-b,o-b-S,o-b-2*S]:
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
    out={k:symbolic(k) for k in ['all','omega','nu','light','empty','order']}
    assert out['all']['witness'] is None
    assert all(out[k]['witness'] for k in ['omega','nu','light','empty','order'])
    print(json.dumps(out,sort_keys=True,indent=2))
main()
