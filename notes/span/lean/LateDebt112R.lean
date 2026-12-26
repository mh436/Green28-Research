import LateBase112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
theorem nonneg_prod {P A : ZP} (pos : ∀ j, 0≤P.coeff j)
    (nn : ∀ j, j≤t → 0≤A.coeff j) : 0 ≤ (P*A).coeff t :=
  mul_nn_early pos (k:=0) (fun j h => by omega) (fun j h => nn j (by omega))

theorem lower_cube (b : Bridge U V U W) (h : LateCase b p q n d i j S)
    (tp : t<p) (choice : t=j ∨ t=S) :
    3+3*read t (2*i) b.f.b.A≤(V^3*b.f.b.A).coeff (3*p+t) := by
  have di := h.data.di
  have ij := h.data.ij
  have dp := h.data.pos
  have sd := h.data.endpt
  let Z := X^i+X^j+(X^S:ZP)
  let T := X^j+(X^S:ZP)
  have av : V=X^p*(1+Z) := by
    rw [emit h.data.form b.f.raw.hv (by omega) ij (by omega)]
    dsimp only [Z]
    simp only [pow_add]
    ring
  rw [show V^3=(X^p*(1+Z))^3 by rw [av],mul_pow,←pow_mul,show p*3=3*p by omega,mul_assoc,mul_comm (X^(3*p)),
    Nat.add_comm (3*p),coeff_mul_X_pow]
  have pos (k : ℕ) : 0≤Z.coeff k := by
    dsimp only [Z]
    simp only [coeff_add,coeff_X_pow]
    split_ifs <;> omega
  have pos2 (k : ℕ) : 0≤(Z*Z).coeff k := nonneg_prod pos (fun _ _ => pos _)
  have pos3 (k : ℕ) : 0≤(Z^3).coeff k := by
    rw [show Z^3=Z*Z*Z by ring]
    exact nonneg_prod pos2 (fun _ _ => pos _)
  have rest (k : ℕ) : 0≤(Z^2-X^(2*i)).coeff k := by
    rw [show Z^2-X^(2*i)=(Z+X^i)*T by
      dsimp only [Z,T]; rw [two_mul,pow_add];ring]
    apply nonneg_prod
    · intro a
      rw [coeff_add,coeff_X_pow]
      split <;> have := pos a <;> omega
    intro a _
    dsimp only [T]
    simp only [coeff_add,coeff_X_pow]
    split_ifs <;> omega
  have aa (k : ℕ) (l : k≤t) : 0≤b.f.b.A.coeff k := by
    have := b.f.lowBit h.data.cut.hs (show k<p by omega)
    omega
  have w : 1≤(Z*b.f.b.A).coeff t := by
    have v : ∀ k, 0≤(Z-X^t).coeff k := by
      intro k
      dsimp only [Z]
      simp only [coeff_sub,coeff_add,coeff_X_pow]
      split_ifs <;> omega
    have z := nonneg_prod v aa
    rw [sub_mul,coeff_sub,mul_comm (X^t),coeff_mul_X_pow',if_pos le_rfl,
      Nat.sub_self,b.f.a0] at z
    omega
  have l := nonneg_prod rest aa
  rw [sub_mul,coeff_sub] at l
  have last := nonneg_prod pos3 aa
  have base := aa t le_rfl
  rw [show (1+Z)^3=1+C (3:ℤ)*Z+C (3:ℤ)*Z^2+Z^3 by norm_num;ring]
  simp only [G105.read,add_mul,one_mul,coeff_add,mul_assoc (C _),coeff_C_mul]
  omega
end G112Audit
#check G112Audit.nonneg_prod
#print axioms G112Audit.nonneg_prod
#check G112Audit.lower_cube
#print axioms G112Audit.lower_cube
