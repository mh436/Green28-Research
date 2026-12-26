import JFrame112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

def eqpay (f : Side U V U W) := f.F-f.K

theorem charge_eq (f : Side U V U W) :
    U^2 * eqpay f = V^2 * (U*f.b.A) + V^3 * f.b.A := by
  have v := f.b.aa
  simp only [eqpay,Side.K,norm,nm] at v ⊢
  norm_num at v
  linear_combination -v

theorem gap_pay (eq : U^2*Y=V^2*(U*A)+V^3*A)
    (u0 : U.coeff 0=1) (lp : Low p V) : Low (2*p) Y := by
  apply Low.strip _ (show (U^2).coeff 0=1 by rw [sq,coeff_mul_zero,u0,one_mul])
  rw [mul_comm Y,eq,show V^3=V^2*V by ring,sq,two_mul]
  exact ((lp.prod lp).right _).plus (((lp.prod lp).right _).right _)

theorem enough_pay (f : Side U V U W) :
    (gain f).coeff t ≤ (eqpay f).coeff t+1 ∧
    (2≤(gain f).coeff t → (gain f).coeff t≤(eqpay f).coeff t) ∧
    (eqpay f).coeff t ≤ (gain f).coeff t+1 := by
  rw [eqpay,gain,coeff_sub,coeff_sub]
  have hh := f.bh t
  rcases f.bf t with ft|ft
  · have b := f.cost t
    rw [ft,Int.cast_zero] at b
    have := bank_zero f (le_antisymm b.2.1 b.1)
    omega
  omega

theorem times_u (eq : U^2*Y=V^2*(U*A)+V^3*A)
    (u0 : U.coeff 0=1) (v : V=X^p*W) (gap : Low d (U-1)) (light : Low d (W-1))
    (bound : t<p+d) :
    (U*Y).coeff (2*p+t)=(W^2*A).coeff t+read t p A := by
  let Z := U*Y-V^2*A-X^(3*p)*A
  have zz : Z*U=X^(3*p)*(W^3-U)*A := by
    dsimp only [Z]
    rw [show X^(3*p)=(X^p:ZP)^3 by rw [Nat.mul_comm,pow_mul]]
    rw [v] at eq ⊢
    linear_combination eq
  have low : Low (3*p+d) Z := by
    apply Low.strip _ u0
    rw [zz]
    have a := (light.right (W^2+W+1)).minus gap
    rw [show (W-1)*(W^2+W+1)-(U-1)=W^3-U by ring] at a
    exact ((lowX _).prod a).right _
  have e := low (t+2*p) (by omega)
  have v2 : V^2=X^(2*p)*W^2 := by rw [v,mul_pow,←pow_mul,Nat.mul_comm p 2]
  simp only [Z,coeff_sub,v2,mul_assoc (X^(2*p))] at e
  rw [mul_comm (X^(2*p)),coeff_mul_X_pow,Nat.add_comm t (2*p)] at e
  have r := read_change (i:=2*p+t) (x:=3*p) (j:=t) (y:=p) A (by omega)
  unfold G105.read at r ⊢
  omega
end G112Audit
#check G112Audit.charge_eq
#print axioms G112Audit.charge_eq
#check G112Audit.gap_pay
#print axioms G112Audit.gap_pay
#check G112Audit.enough_pay
#print axioms G112Audit.enough_pay
#check G112Audit.times_u
#print axioms G112Audit.times_u
