from collections import Counter
import json
# coordinate tuple (g,delta,S,d); every bit has a common offset t
class I(tuple):
 def __add__(s,t):return I(a+b for a,b in zip(s,t))
 def __sub__(s,t):return I(a-b for a,b in zip(s,t))
 def __mul__(s,k):return I(k*a for a in s)
 __rmul__=__mul__
 def __repr__(s):return ''.join(str(x)+q for x,q in zip(s,'gqSd') if x) or '0'
g,q,S,d=[I(int(i==j) for i in range(4)) for j in range(4)]
o=0*g;v=2*g+q;e=S-d;b=S-2*d

def symbolic(drop=''):
    rows=[]
    def add(a,b=(),n=0):
        # sum a >= sum b + n
        c=Counter(a)
        c.subtract(b)
        rows.append(({i:k for i,k in c.items() if k},n))
    def G(i):return (i,i-S,i-2*S)
    def T(i):return (i,i-S,i-e)
    def F(i):return T(i)+T(i-e)+T(i-S)
    for t in [o,q]:
        A,V,C,P=g+t,v+t,v-g+t,t+q
        assert C-g==P and 2*g+t-v==t-q
        # z is 1 when this invocation is active, 0 on a skipped second call.
        z=[t]
        if t==o:add(z,n=1)
        elif drop=='again':continue
        # direction of t from the low row when marked
        add([A-2*S],z)
        add([V-S],z)
        for i in [t,C,P,t-e,t-S,t-b,P-S,P-e,V]:
            add([],G(i)+tuple(z),-2)
        for i in [C,V,V-S,V-e,C-S,C-e,g+V-S,g+V-e,A-S,t-S,P-S,P-e,P,t-e,A]:
            add([],T(i),-1)
        for m,key in [(S,'omega'),(e,'nu')]:
            if drop!='zero':
                # G_(t-m) = 0 if t marked. Only earlier signs needed.
                add([],G(t-m)+tuple(z),-1)
            if drop!=key:
                add(G(g+V-m)+G(t-m),G(A-m))
            add(G(2*g+t-m)+G(t-m),G(A-m))
        add(G(P),G(C)+tuple(z),-1)
        add(G(C),G(P)+tuple(z),-1)
        if drop!='light':
            add(T(A),[2*g+t-S,t],-1)
            g1=T(A-S)+T(g+V-S)+T(V-S)
            add(T(C-S)+T(t-S),g1,-2)
            add(T(t-S),g1+T(P-S),-3)
            add(T(C),T(P)+T(V)+tuple(z),-2)
            add(T(P),T(C)+T(V)+tuple(z),-2)
            # When T_(V-e)=0 a capped row must have all three slots empty.
            add(T(V-e)+T(P-e),T(g+V-e)+T(C-e),-1)
            add(T(V-e),T(g+V-e)+T(C-e)+T(t-e),-2)
        add(G(P),[P-2*e])
        if drop!='end':
            for m in F(C):add(G(t-b),[V-2*e,m,t],-2)
        # If G_(t-b)>0 and the v row uses the middle, then g cannot
        # use it or the first (forbidden distance d when A-e is marked).
        add([t-b],G(t-b)+(V-2*e,A-e,t),-3)
        add([A-b-2*S],G(t-b)+(V-2*e,A-e,t),-3)
        if t==o and drop!='earliest':
            add([],[t-b,A-b-2*S],-1)
    var=sorted({x for row,n in rows for x in row})
    for i in var:
        for a in (g,v,v-g,S,d,e):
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
    out={k:symbolic(k) for k in ['all','omega','nu','light','end','earliest','zero','again']}
    assert out["all"]["witness"] is None
    assert all(rec['witness'] for k,rec in out.items() if k!="all")
    print(json.dumps(out,sort_keys=True,indent=2))
main()
