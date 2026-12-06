import ActualThird22

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R17 Green28R21
namespace Green28R22

theorem low_bit {A B : Poly} {t : ℕ} (S : Single A B t) {i} (it : i<t) :
    B.coeff i=0 ∨ B.coeff i=1 := by
  by_contra! h
  have :=S.first_weight.2.2 i (mem_fracs.mpr h)
  omega

theorem fractional_row_hole {A B : Poly} {t p : ℕ} (S : Single A B t)
    (pu : p∈units A) (pp : 0<p) (pt : p≤t) : B.coeff (t-p)=0 := by
  rcases low_bit S (show t-p<t by omega) with z|o
  · exact z
  · have hit:=unit_pair_unique A B S.ha S.hb S.bits p (t-p) t 0 (mem_units.mp pu) o
      S.fraction.1 (S.b0 ▸ one_ne_zero) (by omega)
    exact (S.fraction.2 (hit ▸ mem_units.mp pu)).elim

theorem integer_remainder {A B : Poly} {t : ℕ} (S : Single A B t) (j : ℕ)
    (others : ∀p∈(units A).erase 0,slot B p j=0 ∨ slot B p j=1) :
    ∃ z : ℤ,B.coeff j=(z:ℝ)-A.coeff t*slot B t j := by
  classical
  let U:=(units A).erase 0
  let count:ℤ:=∑p∈U,if slot B p j=1 then (1:ℤ) else 0
  have eq : (count:ℝ)=∑p∈U,slot B p j:=by
    dsimp [count];rw [Int.cast_sum]
    apply sum_congr rfl
    intro p hp;rcases others p hp with h|h <;> simp [h]
  have row:=triangular_row S j
  rw [←eq] at row
  rcases S.bits j with v|v
  · refine ⟨-count,?_⟩;rw [v] at row;push_cast;linarith only [row]
  · refine ⟨1-count,?_⟩;rw [v] at row;push_cast;linarith only [row]

theorem integral_bit {b : ℝ} {z : ℤ} (eq : b=(z:ℝ)) (lo : 0≤b) (hi : b≤1) : b=0 ∨ b=1 := by
  rw [eq] at lo hi ⊢
  have l : 0≤z:=by exact_mod_cast lo
  have h : z≤1:=by exact_mod_cast hi
  rcases (show z=0 ∨ z=1 by omega) with e|e <;> simp [e]

theorem before_next_unit {A B : Poly} {t a k : ℕ} (S : Single A B t)
    (least : ∀i∈units A,i≠0 → a≤i) (ka : k<a) (gap : B.coeff k=0) :
    B.coeff (t+k)=0 ∨ B.coeff (t+k)=1 := by
  have ordinary (p) (hp : p∈(units A).erase 0) : slot B p (t+k)=0 ∨ slot B p (t+k)=1:=by
    obtain ⟨nz,un⟩:=mem_erase.mp hp
    have :=least p un nz
    by_cases fit : p≤t+k
    · rw [slot,if_pos fit]
      exact low_bit S (by omega)
    · simp [slot,fit]
  obtain ⟨z,eq⟩:=integer_remainder S (t+k) ordinary
  simp [slot,gap] at eq
  exact integral_bit eq (S.hb _) (S.toNormalized.ub _)

/-- The genuine coefficient at twice the fractional position is determined even
    when the first unit lies below it, provided that t is below twice the first unit. -/
theorem near_double {A B : Poly} {t a : ℕ} (S : Single A B t) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (near : t<2*a) :
    B.coeff (2*t)=1-A.coeff t*(1-A.coeff t) ∧ A.coeff t<1/2 := by
  let u:=A.coeff t
  have u0 : 0<u:=S.positive
  have u1 : u<1:=S.below
  have ordinary (p) (hp : p∈(units A).erase 0) : slot B p (2*t)=0 ∨ slot B p (2*t)=1:=by
    obtain ⟨nz,un⟩:=mem_erase.mp hp
    have la:=least p un nz
    by_cases fit : p≤2*t
    · rw [slot,if_pos fit]
      by_cases pt : p≤t
      · rw [show 2*t-p=t+(t-p) by omega]
        exact before_next_unit S least (by omega) (fractional_row_hole S un (Nat.pos_of_ne_zero nz) pt)
      · exact low_bit S (by omega)
    · simp [slot,fit]
  obtain ⟨z,eq⟩:=integer_remainder S (2*t) ordinary
  rw [slot,if_pos (by omega),show 2*t-t=t by omega,S.first_weight.2.1] at eq
  have small : u*(1-u)<1:=by nlinarith only [u1,sq_nonneg u]
  have strict : 0<u*(1-u):=mul_pos u0 (by linarith only [u1])
  have low:=S.hb (2*t)
  have high:=S.toNormalized.ub (2*t)
  change B.coeff (2*t)=(z:ℝ)-u*(1-u) at eq
  have zl : (0:ℝ)<z:=by linarith only [eq,low,strict]
  have zh : (z:ℝ)<2:=by linarith only [eq,high,small]
  have zl' : (0:ℤ)<z:=by exact_mod_cast zl
  have zh' : z<(2:ℤ):=by exact_mod_cast zh
  rw [show z=1 by omega,Int.cast_one] at eq
  refine ⟨eq,?_⟩
  have copy:=(S.least_unit_contact au ap least).2
  have occ : a+t∈B.support:=mem_support_iff.mpr (copy ▸ S.fraction.1)
  have row:=S.equation occ
  have inc : 2*t∈fiber (units A) (fracs B) (t+(a+t)) :=
    mem_fiber.mpr ⟨mem_fracs.mpr ⟨by linarith only [eq,small],by linarith only [eq,strict]⟩,a,au,by omega⟩
  have le:=single_le_sum (f:=B.coeff) (fun i _=>S.hb i) inc
  rw [copy] at row
  change (∑j∈fiber (units A) (fracs B) (t+(a+t)),B.coeff j)+u*u=1 at row
  have half : u≤1/2:=by
    by_contra! big
    nlinarith only [row,le,eq,mul_pos u0 (show 0<2*u-1 by linarith only [big])]
  apply lt_of_le_of_ne half
  simpa using Green28R18.fractional_irrational S (1/2)

end Green28R22
