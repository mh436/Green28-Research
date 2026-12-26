import FourLimit112R
import Cancel111
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
structure Window (b : Bridge U V U W) (p q n d i j S e : ℕ) : Prop where
  data : Data U V W p q n d i j S
  gap : Low (q+1) (U-1)
  short : U.natDegree<4*q+5
  alpha : (err p U V).coeff n=0
  ne : n=2*p+e
  eq : e=2*(q-p)+d
  pe : p≤e
  ei : e<i
  iq : 2*i≤e+q
  rd : q-p<d

theorem window (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (alpha : (err p U V).coeff n=0) (small : U.natDegree<4*q+5)
    (gap : Low (q+1) (U-1)) : Window b p q n d i j S (n-2*p) := by
  obtain ⟨z,zp,le,one⟩ := filled b h alpha small
  obtain ⟨ei,iq⟩ := twice_first b h alpha small gap
  have c : q<z := by
    by_contra! bad
    have atz := gap z (by omega)
    rw [coeff_sub,coeff_one,if_neg (show z≠0 by omega)] at atz
    omega
  have ge := (zero_delay b h.cut h.beta alpha).1
  have st := h.cut.st
  have a := h.at_n
  exact ⟨h,gap,small,alpha,by omega,by omega,by omega,ei,iq,by omega⟩

def flag (A : ZP) (n i : ℕ) : Prop := i≤n ∧ A.coeff (n-i)=1

theorem read_flag (f : Side U V U W) (hs : First p V) (lo : n<p+i) :
    read n i f.b.A=0 ∨ read n i f.b.A=1 ∧ flag f.b.A n i := by
  rcases le_or_gt i n with l|l
  · rw [read_at _ l]
    have h := f.lowBit hs (show n-i<p by omega)
    unfold flag
    omega
  exact Or.inl (read_lt _ (by omega))

theorem quiet (A : ZP) (l : Low (q+1) (U-1)) (uq : t≤q) :
    (U*A).coeff t=A.coeff t := by
  have s := (l.right A) t (by omega)
  rwa [sub_mul,one_mul,coeff_sub,sub_eq_zero] at s

theorem lightVal (A : ZP) (f : Four V p i j S) (hv : Bits V)
    (l : Low (q+1) (U-1)) (it : 0<i) (ij : i<j) (js : j<S) (tq : t≤q) (ts : t<S) :
    (err p U V*A).coeff (2*p+t) = read t i A + read t j A := by
  have h : err p U V=X^(2*p)*(X^i+X^j+X^S-(U-1)) := by
    rw [err,dev,emit f hv it ij js]
    simp only [two_mul,pow_add]
    ring
  rw [h,mul_assoc,mul_comm (X^(2*p)),Nat.add_comm (2*p),coeff_mul_X_pow,sub_mul,
    coeff_sub,(l.right A) t (by omega),add_mul,add_mul,coeff_add,coeff_add]
  change read t i A+read t j A+read t S A-0=_
  rw [read_lt _ ts];omega
end G112Audit
#check G112Audit.window
#print axioms G112Audit.window
#check G112Audit.read_flag
#print axioms G112Audit.read_flag
#check G112Audit.quiet
#print axioms G112Audit.quiet
#check G112Audit.lightVal
#print axioms G112Audit.lightVal
