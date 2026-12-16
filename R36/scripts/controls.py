"""Independent checks of the power bounds and of the cuts in Prefix36. Standard library only."""
from collections import Counter
from fractions import Fraction
import json
from check import require, ROOT, save, digest
from newton import maxima, moment_fail, TOP


def lucas():
    a,b=2,1
    out=[]
    for _ in range(2*TOP+1):
        out.append(a)
        a,b=b,a+b
    return out


def trace_fail(v,L):
    # Multiplication by X^k in Z[X]/(X^d + v[1] X^(d-1) + ... + v[d]).
    # The trace is the sum of kth powers, also for repeated roots.
    d=len(v)-1
    residues=[[1]+[0]*(d-1)]
    for _ in range(TOP+d-1):
        last=residues[-1]
        residues.append([(last[i-1] if i else 0)-last[-1]*v[d-i] for i in range(d)])
    for k in range(1,TOP+1):
        trace=sum(residues[k+i][i] for i in range(d))
        if 4*trace*trace>=d*d*(L[2*k]+2):
            return k
    return 0


def cut(s):
    d=len(s)-1
    j=next(i for i,z in enumerate(s) if z not in (0,1))
    require(j>0 and all(-d<z<=d for z in s[:j+1]),"no permissive cut")
    return j


def scan_words(rows,L):
    ctr=Counter()
    dist=Counter()
    for row in rows:
        words=[tuple(map(int,x.split())) for x in row["after_moments"]]
        require(len(set(words))==len(words)==row["stages"].get("two_sided",0),"word inventory")
        for s in words:
            d=row["d"]
            require(len(s)==d+1 and s[0]==s[-1]==1,"length")
            for v in [s,s[::-1]]:
                require(trace_fail(v,L)==0,"multiplication trace")
            ctr["words"]+=1
            if min(s)<=-d or max(s)>d:ctr["large_at_h=d+1"]+=1
            j,l=cut(s),cut(s[::-1])
            dist[f"{j},{l}"]+=1
            require(j+l<=d,"cut lengths")
            # All t<p with t<=l, p<=j. No prefix recursion for P, no call to jump().
            for p in range(2,j+1):
                for t in range(1,min(l,p-1)+1):
                    ctr["positions"]+=1
                    same=s[p]==s[d-t]
                    require(s[t] in (0,1),"low bit")
                    row_possible=s[p+t]<=-d if s[t]==0 else s[p]-s[p+t]>=d+1
                    ctr["same"]+=int(same)
                    ctr["top"]+=int(row_possible)
                    require(not (same and row_possible),"simultaneously passes both cuts")
    return dict(stats=dict(ctr),lengths=dict(dist),orders_per_side=TOP)


def measure():
    controls=json.loads((ROOT/"evidence/independent.json").read_bytes())
    L=lucas()
    equal=0
    for d in range(2,9):
        caps=maxima(d)
        for k,m in enumerate(caps[1:],1):
            bound=d*d*(L[2*k]+2)
            require(4*m*m<bound<=4*(m+1)*(m+1),"strict Lucas test")
            equal+=4*(m+1)**2==bound
    checks=scan_words(controls["results"],L)
    neg=[]
    for v in [(1,3,1),(1,-2,1),(1,1,1),(1,0,-4,0,1),(1,1,1,0,8,1),(1,0,0,0,-1)]:
        actual=trace_fail(v,L)
        require(actual==moment_fail(v,maxima(len(v)-1)),"negative moment control")
        neg.append([list(v),actual])
    require(neg[0][1]>0 and neg[1][1]==0 and equal>0,"boundary probes")
    # Sharpness of the descent hypothesis as an isolated polynomial implication.
    # g=1+X, U=1+X^2, S=g^h, R0=U^h. At X=-1 the divisibility g|U fails.
    from math import comb
    examples=[]
    for h in range(2,10):
        S=[comb(h,i) for i in range(h+1)]
        R0=[comb(h,i//2) if i%2==0 else 0 for i in range(2*h+1)]
        require(sum(c*(-1)**i for i,c in enumerate(S))==0 and
                sum(c*(-1)**i for i,c in enumerate(R0))==2**h,"strict cutoff")
        examples.append([h,len(S)-1,len(R0)-1])
    x,y=Fraction(-11,5),Fraction(1,2)
    require(2+x+y>0 and 7-4*x+2*y>0 and 7+2*x-4*y>0 and x<-2,"cubic weakened bound")
    return dict(two_cuts=checks,strict_limits=dict(pairs=7*TOP,integer_equality_excluded=equal),
                trace_probes=neg,descent_at_equality=examples,cubic_real_only=[str(x),str(y)],
                script_sha256={n:digest((ROOT/"scripts"/n).read_bytes()) for n in ("newton.py","controls.py")})


if __name__=="__main__":
    value=measure()
    save(ROOT/"evidence/controls.json",value)
    print(json.dumps(value,indent=2))
