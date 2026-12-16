"""Local exact checks. None of these calculations supplies a Lean hypothesis."""
import json
from collections import Counter
from check import ROOT,require,digest

def at(f,i):
    return f.get(i,0)

def mul(f,g):
    h=Counter()
    for i,a in f.items():
        for j,b in g.items():h[i+j]+=a*b
    return dict(h)

def shift(f,p):
    return {p+i:c for i,c in f.items()}

def boundary(p):
    f={0:1}
    g={0:1,3*p:1}
    h={0:1,3*p:2,6*p:1}
    require(mul(f,h)==mul(g,g) and h[3*p]==2,"relaxed square")
    require(len(set(h)|set(shift(g,p))|set(shift(f,2*p)))==6,"relaxed spacing")
    require(at(g,3*p)==1 and all(at(shift(f,j),3*p)==0 for j in (0,p,2*p)),"relaxed quotient")

def strip_test(p,D=6):
    masks=[sum(1<<j for j in range(D+1) if n>>j&1) for n in range(1,1<<(D+1),2)]
    vec={n:{j:1 for j in range(D+1) if n>>j&1} for n in masks}
    products={(x,y):mul(vec[x],vec[y]) for x in masks for y in masks}
    count=prefix=full=0
    dist=Counter()
    for a in masks:
        for b in masks:
            if (a<<p)&b:continue
            f,g=vec[a],vec[b]
            fp=a<<(2*p)
            for c in masks:
                if c&(fp|(b<<p)):continue
                count+=1
                gg,fh,fg,ff=[products[v] for v in ((b,b),(a,c),(a,b),(a,a))]
                # The p and 2p rows solve uniquely for e and r, regardless of desired signs.
                e=at(fh,p)-at(gg,p)
                r=at(gg,2*p)-at(fh,2*p)+e*at(fg,p)
                def error(i):
                    return at(gg,i)-at(fh,i)+e*at(fg,i-p)-r*at(ff,i-2*p)
                if any(error(j) for j in range(2*p+1)):continue
                prefix+=1
                if any(error(j) for j in range(2*p+1,2*D+2*p+1)):continue
                full+=1
                k=at(g,2*p)+e*at(f,p)-at(f,2*p)
                require(e in (0,1) and k in (-1,0,1),"endpoint bits")
                require(all(at(g,j)==at(f,j)-e*at(f,j-p)+k*at(f,j-2*p)
                            for j in range(D+2*p+1)),"rigidity")
                dist[f"{e},{r},{k}"]+=1
    require(full>0 and prefix>full,"prefix controls")
    return dict(p=p,max_mask_degree=D,disjoint_triples=count,through_2p=prefix,
                full_identity=full,epsilon_rho_lambda=dict(dist),violations=0)

def coordinate_examples():
    # Synthetic quotient algebra Q[t]/(t^n-2), testing the projection signs.
    # A=1+t*x^p, B=(1+x^d)*sum_j(-t)^j*x^(jp), j=0,...,n-1.
    # AB is rational. A is not monic and these are not fairness instances.
    total=0
    for n in range(3,14):
        for p in (1,2,5,37):
            d=n*p+7
            # Each monomial is (X-exponent, t-exponent, scalar).
            A=[(0,0,1),(p,1,1)]
            B=[(j*p+i,j,(-1)**j) for j in range(n) for i in (0,d)]
            coeff=Counter()
            for i,l,x in A:
                for j,m,y in B:
                    s,k=divmod(l+m,n)
                    coeff[i+j,k]+=x*y*2**s
            actual={key:v for key,v in coeff.items() if v}
            require(actual=={(0,0):1,(d,0):1,(n*p,0):2*(-1)**(n-1),
                             (n*p+d,0):2*(-1)**(n-1)},"rational product")
            for k in range(1,n):
                F={j:c*(-1)**k for j,t,c in B if t==k}
                J={}
                for j,t,c in B:
                    s,index=divmod(t+1,n)
                    if index==k:J[j]=-c*2**s*(-1)**k
                require(set(F.values())=={1} and F==shift(J,p),"class equation")
                require(min(J)==min(F)-p and J[min(J)]==1,"first position")
                require(F!={j:-v for j,v in shift(J,p).items()},"opposite sign")
                total+=1
    return total

def measure():
    for p in range(1,129):boundary(p)
    record=json.loads((ROOT/"evidence/interface-check.json").read_bytes())
    require(record["boundary"]==dict(p=[1,128],h_binary=False,square_identity=True,
           disjoint=True,third_term_beyond_2p=True),"early record")
    return dict(boundaries=128,local_triples=[strip_test(p) for p in (1,2,3)],
                synthetic_coordinates=coordinate_examples(),all_integer=True,
                source=digest((ROOT/"scripts/controls.py").read_bytes()))

if __name__=="__main__":
    print(json.dumps(measure(),indent=2,sort_keys=True))
