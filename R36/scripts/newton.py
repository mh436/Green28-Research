"""R36 independent arithmetic check. Build halves by admissible power sums, then test the whole word."""
import json
from math import isqrt
from collections import Counter
from check import ROOT, require, save, digest

TOP=48


def maxima(d):
    # Trace of [[2,1],[1,1]]^i equals phi^(2i)+phi^(-2i).
    a,b,c,e=1,0,0,1
    caps=[0]
    for i in range(1,TOP+1):
        a,b,c,e=2*a+b,a+b,2*c+e,c+e
        R=d*d*(a+e+2)
        m=(isqrt(R-1))//2
        require(4*m*m<R<=4*(m+1)**2,"strict bound")
        caps.append(m)
    return caps


def half(d,count,front,caps):
    # Choose integer moments first. Invert the Newton equation only for divisible numerators.
    layer=[((1,),(d,))]
    for j in range(1,count+1):
        nxt=[]
        for word,ps in layer:
            shift=sum(word[t]*ps[j-t] for t in range(1,j))
            for N in range(-caps[j],caps[j]+1):
                v,rem=divmod(-N-shift,j)
                if rem:continue
                if j==1 and (4*v<=-3*d or (front and v not in (0,1))):continue
                nxt.append((word+(v,),ps+(N,)))
        layer=nxt
    return [x for x,_ in layer]


def moment_fail(s,caps):
    # Formal logarithmic derivative -X S'(X)/S(X), coefficient list from 0.
    d=len(s)-1
    z=[0]
    for j in range(1,TOP+1):
        n=-j*s[j] if j<=d else 0
        for i in range(1,min(j,d+1)):
            n-=s[i]*z[j-i]
        if not -caps[j]<=n<=caps[j]:
            return j
        z.append(n)
    return 0


def jump(s):
    d=len(s)-1
    # First noncentral position j below p, with unknown p > j.
    i=1
    while i<=d and s[i] in (0,1):
        i+=1
    if i<=d and (s[i]<=-d or s[i]>d):
        return ('early',i)
    # For j>p, only p<=i and p<d are possible. Extend S by zeros.
    ext=s+(0,)*d
    for p in range(2,min(i+1,d)):
        for j in range(p+1,2*p):
            v=ext[j]
            if s[j-p]==1:
                if v==s[p]:continue
                if abs(s[p]-v)>d:return ('pair',p,j)
            else:
                if v in (0,1):continue
                if v<=-d or v>d:return ('large',p,j)
            break
    return None


def closing(s):
    d=len(s)-1
    require(s[0]==s[-1]==1 and all(-d<x<=d for x in s),"unbounded endpoint branch")
    rows=[]
    for t in range(1,d):
        for p in range(t+1,d):
            if any(x not in (0,1) for x in s[:p]):continue
            if s[t]!=1:continue
            h=s[p]-(s[p+t] if p+t<=d else 0)
            if h<=d:continue
            rows.append([p,t,h,s[p],s[d-t]])
            require(s[p]!=s[d-t],"endpoint equality survives")
    return rows


def scan(d):
    caps=maxima(d)
    L=half(d,d//2,True,caps)
    R=[w[::-1] for w in half(d,(d-1)//2,False,caps)]
    tally=Counter()
    final=[]
    survivors=[]
    for u in L:
        for v in R:
            s=u+v
            # Jump requires a difference >= h, allowing the implicit zero.
            if max(s)-min(0,min(s))<=d:continue
            tally['range']+=1
            total=sum(s)
            if total<=0 or total**2*(2*d)**d >= (5*d+4*min(s[1],s[d-1]))**d:continue
            tally['arithmetic']+=1
            failure=moment_fail(s,caps)
            if not failure:failure=moment_fail(s[::-1],caps)
            if failure:continue
            tally['two_sided']+=1
            survivors.append(' '.join(map(str,s)))
            witness=jump(s)
            if witness is None:continue
            tally['jump']+=1
            final.append(dict(s=list(s),witness=list(witness),tests=closing(s)))
    return dict(d=d,low=len(L),high=len(R),pairs=len(L)*len(R),stages=dict(tally),
                after_moments=survivors,residuals=sorted(final,key=lambda v:v['s']))


def recompute(verbose=False):
    out=[]
    for d in range(2,9):
        item=scan(d)
        if verbose:print(item,flush=True)
        out.append(item)
    # Only compare after independently computing every table.
    given=json.loads((ROOT/'evidence/review-tables.json').read_bytes())
    require(len(given)==len(out),"number of degrees")
    for row,ref in zip(out,given):
        require((row["d"],row["low"],row["high"],row["pairs"])==
                (ref["d"],ref["front"],ref["back"],ref["pairs"]),"word counts")
        require([v["s"] for v in row["residuals"]]==sorted(ref["last"]),"residuals")
    return dict(max_moment=TOP,total_pairs=sum(x['pairs'] for x in out),
                results=out,comparisons="pair counts and sorted pre-endpoint residuals agree",
                source=digest((ROOT/"scripts/newton.py").read_bytes()))


if __name__=="__main__":
    save(ROOT/'evidence/independent.json',recompute(True))
