"""Exact integer checks of the switched quartic norm quotient through 3t+a."""
import json
from collections import Counter

def product(x,y,J):
    return [sum(x[i]*y[j-i] for i in range(j+1)) for j in range(J+1)]

def shifted(x,k,j):
    return x[j-k] if j>=k else 0

def quotient(x,p):
    q=[]
    for j in range(len(x)):
        q.append(x[j]-sum(p[i]*q[j-i] for i in range(1,j+1)))
    return q

def test():
    counts=Counter()
    examples={}
    for a in range(1,6):
        for t in range(2*a,3*a):
            for h in range(1,2*a+2):
                s=t+h
                d=t+s
                J=3*t+a
                for C,N in ((-1,-1),(3,1)):
                    for extra in (set(),{2*a,d-2*a}):
                        p=[int(i in {0,a,d-a,d}|extra) for i in range(J+1)]
                        e=[1]+[int((i+2*h)%5==0)-int((i+3*a)%7==0) for i in range(1,J+1)]
                        powers=[[1]+[0]*J]
                        for _ in range(4): powers.append(product(powers[-1],p,J))
                        def norm(r):
                            return [sum(v*shifted(powers[4-i],i*r,j) for i,v in enumerate((1,1,1,C,N))) for j in range(J+1)]
                        F=product(norm(t),e,J)
                        G=product(norm(s),e,J)
                        Q=quotient(F,p)
                        S=quotient(Q,p)
                        K=quotient(S,p)
                        for j in range(J+1):
                            rev3=C*shifted(K,3*s,j)
                            cross=-shifted(K,t+2*s,j)
                            v=(F[j]+shifted(Q,s,j)-shifted(Q,t,j)+shifted(S,2*s,j)-shifted(S,s+t,j)+(1-C)*shifted(K,3*t,j)+cross+rev3)
                            assert v==G[j]
                            counts["coefficients"]+=1
                            if j==J:
                                counts["parameter_sets"]+=1
                                for name,z in (("reverse_cubic",rev3),("mixed_cubic",cross)):
                                    if z:
                                        counts[name+"_nonzero_at_endpoint"]+=1
                                        examples.setdefault(name,dict(a=a,t=t,s=s,C=C,N=N,cutoff=j,term=z))
    return {"scope":"Formal integer identity with general signed D. No positivity or actual-product assertion.",**counts,"omission_controls":examples}
if __name__=="__main__": print(json.dumps(test(),indent=2))
