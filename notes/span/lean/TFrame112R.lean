import SCommon112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

structure ReflectNeed (b : Bridge U V U W) (p q n d i j S c m l r x y z : ℕ) : Prop where
  inside : read c i b.f.b.A + read c j b.f.b.A = 1
  qi : read q i b.f.b.A = 0
  qj : read q j b.f.b.A = 0
  short : q+(d+l) < i+c+p
  room : p+m < 2*q+c
  charge : 3 ≤ (U^2 * (b.f.H-b.f.K)).coeff (p+2*m)

theorem t_off (f : Side U V U W) (zero : f.B.coeff t=0) :
    (f.b.A+f.b.P).coeff t=0 ∧ (f.b.P+f.b.Q).coeff t=0 := by
  have v := f.b.entry t
  rw [zero] at v
  have eq := f.ind (f.b.A.coeff t+f.b.Q.coeff t) (-f.b.P.coeff t)
    (f.b.Q.coeff t) (by push_cast; norm_num at v; linarith only [v])
  rw [coeff_add,coeff_add]
  omega

theorem t_pair (f : Side U V U W) : U*(f.b.P+f.b.Q)=V*(f.b.A+f.b.P) := by
  have e := pdef (p:=0) f
  have v : U*f.b.P=V*f.b.A := by
    rw [dev] at e
    linear_combination e
  have w : U*f.b.Q=V*f.b.P := by
    apply mul_left_cancel₀ (nz0 f.raw.u)
    linear_combination f.qeq - V*v
  rw [mul_add,mul_add,v,w]

theorem t_pay (f : Side U V U W) : f.F-f.K=V*(f.b.P+f.b.Q) := by
  apply mul_left_cancel₀ (nz0 f.raw.u)
  rw [h_true,mul_left_comm U V,t_pair,sq,mul_assoc]

theorem t_four (form : Four V p i j S) (hv : Bits V)
    (ip : 0<i) (ij : i<j) (js : j<S) (A : ZP) (t : ℕ) :
    (V*A).coeff (p+t)=A.coeff t+read t i A+read t j A+read t S A := by
  have eq : V=X^p*(1+X^i+X^j+X^S) := by
    rw [emit form hv ip ij js]
    simp only [pow_add]
    ring
  rw [eq,mul_assoc,mul_comm (X^p),Nat.add_comm p t,coeff_mul_X_pow]
  simp only [add_mul,one_mul,coeff_add,G105.read]

theorem t_bits (f : Side U V U W) (hs : First p V) :
    Low (2*p) (f.F-f.K) := gap_pay (charge_eq f) f.raw.u hs.low

theorem t_shift (hc : Heavy U c m) (hu : Bits U)
    (A : ZP) (low : Low k A) (lt : t<k+2*m) :
    (U*A).coeff t=A.coeff t+read t c A+read t m A+read t (2*m-c) A := by
  rw [heavy_emit hc hu]
  simp only [add_mul,one_mul,coeff_add,
    show ∀ (j : ℕ) (P : ZP) (i : ℕ), (X^j*P).coeff i=read i j P from fun _ _ _ => rfl]
  rw [read_low low lt,add_zero]
end G112Audit
#check G112Audit.t_off
#print axioms G112Audit.t_off
#check G112Audit.t_pair
#print axioms G112Audit.t_pair
#check G112Audit.t_pay
#print axioms G112Audit.t_pay
#check G112Audit.t_four
#print axioms G112Audit.t_four
#check G112Audit.t_bits
#print axioms G112Audit.t_bits
#check G112Audit.t_shift
#print axioms G112Audit.t_shift
