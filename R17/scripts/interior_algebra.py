"""Generate ring identities excluding three interior partners. Uses only exact rationals."""
from fractions import Fraction
from itertools import product
from math import lcm
from pathlib import Path
import argparse

# Rational polynomials in u, in ascending order. The empty tuple denotes zero.
def poly(*entries):
    entries=list(map(Fraction,entries))
    while entries and not entries[-1]:
        entries.pop()
    return tuple(entries)

ONE=poly(1)
X=poly(0,1)
def plus(a,b):
    return poly(*((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))))
def scale(a,k):return poly(*(k*v for v in a))
def minus(a,b):return plus(a,scale(b,-1))
def times(a,b):
    terms=[0]*(len(a)+len(b))
    for i,c in enumerate(a):
        for j,d in enumerate(b):terms[i+j]+=c*d
    return poly(*terms)
def total(parts):
    ans=()
    for p in parts:ans=plus(ans,p)
    return ans
def divide(a,b):
    q=()
    while a and len(a)>=len(b):
        step=poly(*([0]*(len(a)-len(b))),a[-1]/b[-1])
        q=plus(q,step)
        a=minus(a,times(step,b))
    return q,a
def bezout(a,b):
    r,s,t=a,ONE,()
    x,y,z=b,(),ONE
    while x:
        q,rem=divide(r,x)
        r,x,s,y,t,z=x,rem,y,minus(s,times(q,y)),z,minus(t,times(q,z))
    unit=1/r[-1]
    g,s,t=scale(r,unit),scale(s,unit),scale(t,unit)
    assert plus(times(s,a),times(t,b))==g
    den=lcm(*(v.denominator for p in (s,t) for v in p))
    return g,den,scale(s,den),scale(t,den)
def fmt(p):
    result=[]
    for i,v in reversed(list(enumerate(p))):
        if not v:continue
        assert v.denominator==1
        power=("" if i==0 else "u" if i==1 else f"u^{i}")
        n=int(abs(v))
        body=(power if power and n==1 else str(n)+("*"+power if power else ""))
        result.append(("-" if v<0 else "+" if result else "")+body)
    return "("+"".join(result or ["0"])+")"
def factors(g,den):
    expr=str(den)
    proof="(by norm_num : ("+str(den)+":ℝ)≠0)"
    for p,v,h in [(X,"u","nz0"),(poly(-1,1),"(u-1)","nz1"),(poly(1,-1,1),"(u^2-u+1)","nz2")]:
        while True:
            q,r=divide(g,p)
            if r:break
            g=q;expr=f"({expr}*{v})";proof=f"(mul_ne_zero {proof} {h})"
    assert g==ONE
    return expr,proof

def adjugate(matrix):
    def adj(i,j):
        a,b=[r for r in range(3) if r!=j]
        c,d=[s for s in range(3) if s!=i]
        return scale(minus(times(matrix[a][c],matrix[b][d]),times(matrix[a][d],matrix[b][c])),(-1)**(i+j))
    return [[adj(i,j) for j in range(3)] for i in range(3)]

def row_indices(i,k):
    a,b=[j for j in range(3) if j!=i]
    return ((a,),(b,),(a,b))[k]

def theorem(key):
    weights="abc"
    selections=[row_indices(i,k) for i,k in enumerate(key)]
    rows=["u*"+weights[i]+"+"+("+".join(weights[j] for j in sel)) for i,sel in enumerate(selections)]
    M=[[X if i==j else ONE if j in selections[i] else () for j in range(3)] for i in range(3)]
    adj=adjugate(M)
    D=total(times(a,b[0]) for a,b in zip(M[0],adj))
    Z=list(map(total,adj))
    W=minus(times(X,D),Z[0])
    name="case"+"".join(map(str,key))
    lines=[f"theorem {name} {{u a b c : ℝ}} (lo : 0<u) (hi : u<1)",
           "    "+" ".join(f"(h{i} : {row}=1)" for i,row in enumerate(rows)),
           "    (ends : Sub3 (1-u*(1-u)) a b c) (mark : u=1/2 ∨ a=u) : False := by",
           "  have nz0 : u≠0 := lo.ne'","  have nz1 : u-1≠0 := sub_ne_zero.mpr hi.ne",
           "  have nz2 : u^2-u+1≠0 := by nlinarith only [sq_nonneg (u-1/2)]"]
    for i,w in enumerate(weights):
        terms=[f"{fmt(d)}*({rows[j]}-1)" for j,d in enumerate(adj[i]) if d]
        used=",".join(f"h{j}" for j,d in enumerate(adj[i]) if d)
        lines.extend([f"  have a{i} : {fmt(D)}*{w}={fmt(Z[i])} := by",
                      "    calc",f"      _={fmt(Z[i])}+"+"+".join(terms)+" := by ring",
                      f"      _=_ := by rw [{used}];ring"])
    lines+=["  rcases ends with e|e|e|e|e|e|e|e"]
    for indices in [(),(0,),(1,),(2,),(0,1),(0,2),(1,2),(0,1,2)]:
        right="+".join(weights[i] for i in indices) or "0"
        E=minus(times(D,poly(1,-1,1)),total(Z[i] for i in indices))
        assert sum(v*Fraction(1,2)**i for i,v in enumerate(E))!=0
        g,den,s,t=bezout(E,W)
        G,nonzero=factors(g,den)
        terms="".join(f"+({fmt(D)}*{weights[i]}-{fmt(Z[i])})" for i in indices)
        rewrites=",".join(["e"]+[f"a{i}" for i in indices])
        lines += [f"  · have eqE : {fmt(E)}=0 := by","      calc",
                  f"        _={fmt(D)}*(1-u*(1-u)-({right})){terms} := by ring",
                  f"        _=_ := by rw [{rewrites}];ring",
                  "    rcases mark with half|marked",
                  "    · rw [half] at eqE; norm_num at eqE",
                  f"    · have eqW : {fmt(W)}=0 := by","        calc",
                  f"          _={fmt(D)}*u-{fmt(Z[0])} := by ring",
                  "          _=0 := sub_eq_zero.mpr (marked ▸ a0)",
                  f"      apply {nonzero}","      calc",
                  f"        {G}={fmt(s)}*{fmt(E)}+{fmt(t)}*{fmt(W)} := by ring",
                  "        _=0 := by rw [eqE,eqW];ring"]
    body="\n".join(lines)
    for name in ("nz0","nz1","nz2"):
        if body.count(name)==1:
            lines=[line for line in lines if not line.startswith("  have "+name+" ")]
    if not any("lo.ne'" in line for line in lines):lines[0]=lines[0].replace("(lo :", "(_lo :")
    if not any("hi.ne" in line for line in lines):lines[0]=lines[0].replace("(hi :", "(_hi :")
    return "\n".join(lines)

def generate(out):
    out.mkdir(parents=True,exist_ok=True)
    entries={}
    def save(name,data):
        entries[name]=data.encode()
        (out/(name+".lean")).write_bytes(entries[name])
    modules=[]
    for i,j in product(range(3),repeat=2):
        module=f"InteriorScalar{i}{j}"
        modules.append(module)
        body="\n\n".join(theorem((i,j,k)) for k in range(3))
        save(module,"import FourScalars\n\nnamespace Green28R17.Interior\n\n"+body+"\n\nend Green28R17.Interior\n")
    lines=["import "+m for m in modules]+["","namespace Green28R17","",
           "def PairChoice (u w a b : ℝ) : Prop := u*w+a=1 ∨ u*w+b=1 ∨ u*w+a+b=1","",
           "theorem three_interiors {u a b c : ℝ} (lo : 0<u) (hi : u<1)",
           "    (i : PairChoice u a b c) (j : PairChoice u b a c) (k : PairChoice u c a b)",
           "    (e : Sub3 (1-u*(1-u)) a b c) (mark : u=1/2 ∨ a=u) : False := by",
           "  rcases i with i|i|i <;> rcases j with j|j|j <;> rcases k with k|k|k"]
    for key in product(range(3),repeat=3):
        lines.append("  · exact Interior.case"+"".join(map(str,key))+" lo hi i j k e mark")
    save("InteriorScalar","\n".join(lines)+"\n\nend Green28R17\n")
    return entries

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("out",type=Path)
    print(len(generate(p.parse_args().out)),"exact scalar modules")
