import NoCubic21

noncomputable section
open Polynomial Finset Green28 Green28R17
namespace Green28R21

theorem normalize_single {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t}) :
    ∃ U V : Poly,∃ j,Single U V j ∧ U.coeff j=A.coeff t ∧ weightValues V=weightValues B := by
  obtain ⟨a,b,U,V,su,sv,N⟩:=split_lowest ma mb ha hb bits
  have one : (fracs A).card=1:=by rw [sole,card_singleton]
  have inj : Function.Injective (a+·):=fun _ _ e=>Nat.add_left_cancel e
  rw [←su,fracs_shift,card_image_of_injective _ inj] at one
  obtain ⟨j,ok⟩:=card_eq_one.mp one
  have atj : a+j=t:=by simpa [←su,fracs_shift,ok] using sole
  exact ⟨U,V,j,⟨N,ok⟩,by rw [←su,←atj,coeff_X_pow_mul',if_pos (by omega),show a+j-a=j by omega],
    by rw [←sv,weightValues_shift]⟩

/-- The monic minimum polynomial of the unique strictly fractional entry has degree
    at least four over the rationals, with no condition on the number of entries of B. -/
theorem single_fraction_degree {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t}) :
    4≤(minpoly ℚ (A.coeff t)).natDegree ∧ (minpoly ℚ (A.coeff t)).natDegree<(weightValues B).card := by
  obtain ⟨U,V,j,S,c,w⟩:=normalize_single ma mb ha hb bits sole
  rw [rational_min_degree (factor_integral ma mb bits t),←c,←w]
  exact ⟨normalized_degree_ge_four S,single_degree_lt_values S⟩

/-- The two leading nontrivial elementary symmetric functions are binary integers.
    The integer monic minimum polynomial maps to the rational minimum polynomial. -/
theorem single_fraction_trace_coefficients {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t}) :
    let m:=minpoly ℤ (A.coeff t)
    (-m.coeff (m.natDegree-1)=0 ∨ -m.coeff (m.natDegree-1)=1) ∧
    (m.coeff (m.natDegree-2)=0 ∨ m.coeff (m.natDegree-2)=1) := by
  obtain ⟨U,V,j,S,c,_⟩:=normalize_single ma mb ha hb bits sole
  obtain ⟨J,K,i,H,short,v⟩:=orient_single S
  let m:=minpoly ℤ (J.coeff i)
  have cap : 3≤m.natDegree:=single_degree_ge_three H
  let n:=m.natDegree-3
  have dg : m.natDegree=n+3:=by dsimp [n];omega
  have tr:=short_actual_trace H (k:=n+1) dg short
  have sq:=short_actual_second H dg short
  rw [←c,←v]
  change (-m.coeff (m.natDegree-1)=0 ∨ -m.coeff (m.natDegree-1)=1) ∧
    (m.coeff (m.natDegree-2)=0 ∨ m.coeff (m.natDegree-2)=1)
  rw [show m.natDegree-1=n+1+1 by omega,show m.natDegree-2=n+1 by omega]
  exact ⟨tr,sq⟩

theorem five_fractional_values {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (one : (fracs A).card=1) :
    5≤(weightValues B).card := by
  obtain ⟨t,sole⟩:=card_eq_one.mp one
  have ⟨a,b⟩:=single_fraction_degree ma mb ha hb bits sole
  omega

theorem five_fractional_values_right {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (one : (fracs B).card=1) :
    5≤(weightValues A).card:=five_fractional_values mb ma hb ha (by rwa [mul_comm]) one

end Green28R21
