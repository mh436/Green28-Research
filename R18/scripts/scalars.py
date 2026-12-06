"""Produce small Lean proofs for the five endpoint sums and every ordinary row of width four."""
from fractions import Fraction as F
from itertools import product
from math import gcd, isqrt, lcm
from pathlib import Path
import runpy

ROOT = Path(__file__).resolve().parents[1]
REVIEW = ROOT / "review/Green28-R18-three-values-check.py"
COUNTS = [v for v in product(range(5),repeat=3) if sum(v)<=4]
SHAPES = ["2*u","2*(1-u)","2*w","u+w","(1-u)+w"]
H = "(1-u*(1-u))"
LABELS = [".u",".v",".w"]

def primitive(values):
    den=lcm(*(F(z).denominator for z in values))
    raw=[int(den*z) for z in values]
    return tuple(v//gcd(*raw) for v in raw)

def pack(T,N,x,y):
    return (*primitive((1,-T,N)),*primitive((1,x,y)))

def survivors():
    info=runpy.run_path(str(REVIEW))["CORES"]
    return [(pack(T,N,F(x),F(y)),[tuple(v) for v in centers]) for (T,N,x,y),centers in info.items()]

def seed(s,counts):
    i,j,k=counts
    if s<2:
        T,N=[(3,1),(-1,-1)][s]
        # Divide (1-j+(j-i)u) by k+u using the conjugate k+T-u.
        norm=k*(k+T)+N
        x=F((1-j)*(k+T)+(j-i)*N,norm)
        y=F((j-i)*k-(1-j),norm)
    else:
        c,b,a=[(F(1,2),F(-1,2),F(1,2)),(1,-2,1),(0,0,1)][s-2]
        T,N=F(j-i-k*b,1+k*a),F(j+k*c-1,1+k*a)
        x,y=c-a*N,b+a*T
    return pack(T,N,x,y)

def symbols(p):
    A,B,C,D,X,Y=p
    return [(0,0),(D,0),(0,D),(D,-D),(X,Y)]

def coefficient_pair(p, center, ordinary):
    A,B,C,D,X,Y=p
    bits=symbols(p)
    a,b=bits[center]
    return (-C*b+A*sum(bits[j][0] for j in ordinary),
            A*a-B*b+A*sum(bits[j][1] for j in ordinary))

def possible_row(p,s):
    for i,j,k in COUNTS:
        pair=coefficient_pair(p,s,[2]*i+[3]*j+[4]*k)
        if pair==(p[0]*p[3],0):
            return True
    return False

def lit(x):
    q=F(x)
    if q.denominator!=1:
        return f"({q.numerator}/{q.denominator})"
    return f"({q.numerator})" if q<0 else str(q.numerator)

def param(p):
    return "⟨"+",".join(map(str,p))+"⟩"

def candidate_data():
    goods=[param(p) for p,_ in survivors()]
    return """import ScalarRows

namespace Green28R18
def finalParams : List Params := ["""+",".join(goods)+"""]
def Candidate (u w : ℝ) : Prop := ∃ p∈finalParams, Realizes p u w
end Green28R18
"""

def refute_sign(p):
    A,B,C,D,X,Y=p
    d=B*B-4*A*C
    if d>=0 and isqrt(d)**2==d:
        r1,r2=F(-B-isqrt(d),2*A),F(-B+isqrt(d),2*A)
        return f"""    have factors : (u-{lit(r1)})*(u-{lit(r2)})=0 := by nlinarith only [poly]
    rcases mul_eq_zero.mp factors with e|e
    · apply alpha.irr ({lit(r1)}:ℚ); norm_num; linarith only [e]
    · apply alpha.irr ({lit(r2)}:ℚ); norm_num; linarith only [e]"""
    L,R=F(0),F(1)
    if Y:
        lo,hi=sorted((F(-X,Y),F(D-X,Y)))
        L,R=max(L,lo),min(R,hi)
    if L>=R or not Y and not 0<X<D:
        return "    linarith only [alpha.up,alpha.ub,alpha.wp,alpha.wb,weight]"
    f=lambda z:A*z*z+B*z+C
    # Polarization gives the sign of the quadratic on this open rational interval.
    polar=A*L*R+B*(L+R)/2+C
    signs=[f(L),polar,f(R)]
    assert min(signs)>=0 or max(signs)<=0, (p,signs)
    return f"""    have lo : {lit(L)}<u := by linarith only [alpha.up,alpha.ub,alpha.wp,alpha.wb,weight]
    have hi : u<{lit(R)} := by linarith only [alpha.up,alpha.ub,alpha.wp,alpha.wb,weight]
    nlinarith only [poly,sq_pos_of_pos (sub_pos.mpr lo),sq_pos_of_pos (sub_pos.mpr hi),
      mul_pos (sub_pos.mpr lo) (sub_pos.mpr hi)]"""

def leaf(s,c,idx,goods):
    p=seed(s,c);A,B,C,D,X,Y=p;i,j,k=c
    num=lambda k:f"({lit(k)}:ℝ)"
    P=f"{num(A)}*u^2+{num(B)}*u+{num(C)}=0"
    W=f"{num(D)}*w={num(X)}+{num(Y)}*u"
    center="w" if s<2 else "u"
    quad="sh" if s<2 else "sh,eq"
    st=f"""private theorem leaf{idx} {{u w : ℝ}} (alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠{H}) (sh : {H}={SHAPES[s]}) (eq : (⟨{i},{j},{k}⟩ : Counts).eqn u w {center}) : Candidate u w := by
  replace eq : u*{center}+{num(i)}*u+{num(j)}*(1-u)+{num(k)}*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : {P} := by nlinarith only [{quad}]
  have weight : {W} := by
"""
    if s<2:
        st+=f"    apply mul_right_cancel₀ (show u+{num(k)}≠0 by have e:=alpha.up;linarith only [e])\n    nlinarith only [eq,poly]\n"
    else:
        st+="    nlinarith only [sh,poly]\n"
    st+=f"  let p : Params:={param(p)}\n  have test : Realizes p u w := by\n    constructor\n    · norm_num [p] at poly ⊢; exact poly\n    · norm_num [p] at weight ⊢; exact weight\n"
    if p in goods:
        return st+"  exact ⟨p,by decide,test⟩\n"
    missing=next((s for s in (2,3,4) if not possible_row(p,s)),None)
    if missing is not None:
        center,label=LABELS[missing-2],["atU","atV","atW"][missing-2]
        return st+f"  exact (no_scalar_row test alpha.irr {center} _rows.{label} (by decide)).elim\n"
    end="  exfalso\n  exact (by\n"
    if (X,Y)==(0,0): reason="    linarith only [weight,alpha.wp]"
    elif (X,Y)==(D,0): reason="    linarith only [weight,alpha.wb]"
    elif (X,Y)==(0,D):reason="    apply alpha.wu;linarith only [weight]"
    elif (X,Y)==(D,-D):reason="    apply alpha.wv;linarith only [weight]"
    elif (A*X,A*Y)==(D*(A-C),-D*(A+B)):
        reason="    apply _wh;nlinarith only [poly,weight]"
    else:reason=refute_sign(p)
    # The unused test is needed only for the positive and absent-row cases.
    prefix=st.split("  let p : Params")[0]
    if s>=3 and "weight" not in reason:
        prefix=prefix.replace("have weight :", "have _weight :")
    return prefix+end+reason+")\n"

def files():
    goods={p for p,_ in survivors()}
    out={"Candidates":candidate_data()}
    for s,shape in enumerate(SHAPES):
        lines=["import Candidates\n\nnamespace Green28R18.Family"+str(s)+"\n"]
        lines.extend(leaf(s,c,i,goods).replace('alpha','_alpha') for i,c in enumerate(COUNTS))
        lines.append(f"""theorem classify {{u w : ℝ}} (alpha : Alphabet u w) (rows : Rows u w)
    (wh : w≠{H}) (sh : {H}={shape}) : Candidate u w := by
  obtain ⟨c,hc,eq⟩:=rows.{"atW" if s<2 else "atU"}
  simp only [shortCounts,List.mem_cons,List.not_mem_nil,or_false] at hc
  rcases hc with """+"|".join(["rfl"]*len(COUNTS)))
        lines.extend(f"  · exact leaf{i} alpha rows wh sh eq" for i in range(len(COUNTS)))
        lines.append(f"end Green28R18.Family{s}")
        out[f"Family{s}"]="\n".join(lines)+"\n"
    return out

if __name__=="__main__":
    for name,source in files().items():
        (ROOT/"generated"/(name+".lean")).write_bytes(source.encode())
    print("Generated five families with 35 seed proofs each.")
