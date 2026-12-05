import EndArithmetic

noncomputable section
open Polynomial Green28 Green28R03 Green28R06 Green28R13
namespace Green28R14

theorem sum_weight {ι : Type*} (s : Finset ι) (f : ι → ℝ) (each : ∀ i∈s, Weight (f i)) :
    Weight (∑ i ∈ s, f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨0,by simp⟩
  | @insert i s fresh ih =>
    rw [Finset.sum_insert fresh]
    exact weight_add (each i (by simp)) (ih (by intro j hj; exact each j (Finset.mem_insert_of_mem hj)))

theorem coeff_weight (P Q : Poly) (n : Nat)
    (each : ∀ i j, i+j=n → Weight (P.coeff i*Q.coeff j)) : Weight ((P*Q).coeff n) := by
  rw [coeff_mul]
  exact sum_weight _ _ (fun ij h => each ij.1 ij.2 (Finset.mem_antidiagonal.mp h))

theorem product_nn (P Q : Poly) (hp : Nonneg P) (hq : Nonneg Q) : Nonneg (P*Q) := by
  intro n
  rw [coeff_mul]
  exact Finset.sum_nonneg (fun ij _ => mul_nonneg (hp ij.1) (hq ij.2))

theorem read_left (P Q : Poly) (n : Nat) (hp : Nonneg P) (unit : Q.coeff 0=1)
    (bit : Bit ((P*Q).coeff n)) (earlier : ∀ i j, i+j=n → i<n → Weight (P.coeff i*Q.coeff j)) :
    Bit (P.coeff n) := by
  rw [diagonal_coeff,Finset.sum_range_succ,Nat.sub_self,unit,mul_one,add_comm] at bit
  exact subtract_weight (hp _) (sum_weight _ _ (by
    intro i hi
    have il := Finset.mem_range.mp hi
    exact earlier i (n-i) (by omega) il)) bit

theorem read_right (P Q : Poly) (n : Nat) (hq : Nonneg Q) (unit : P.coeff 0=1)
    (bit : Bit ((P*Q).coeff n)) (earlier : ∀ i j, i+j=n → j<n → Weight (P.coeff i*Q.coeff j)) :
    Bit (Q.coeff n) := by
  apply read_left Q P n hq unit (by rwa [mul_comm])
  intro j i eq near
  rw [mul_comm]
  exact earlier i j (by omega) near

theorem shifted_weight (P : Poly) {h n : Nat} (pos : 0<h) (earlier : ∀ i, i<n → Bit (P.coeff i)) :
    Weight ((X^h*P).coeff n) := by
  rw [coeff_X_pow_mul']
  split_ifs with hn
  · exact weight_bit (earlier _ (by omega))
  · exact ⟨0,by simp⟩

theorem bit_times {x y : ℝ} (a : Bit x) (b : Bit y) : Weight (x*y) :=
  weight_mul (weight_bit a) (weight_bit b)

/-- A positive constant opposite the first occupied coefficient must be one,
even when the first polynomial starts strictly above zero. -/
theorem positive_constant_unit (D H : Poly) (dn : D≠0) (h0 : H.coeff 0≠0)
    (nd : Nonneg D) (nh : Nonneg H) (du : ∀ i, D.coeff i≤1) (hu : ∀ i, H.coeff i≤1)
    (bits : Binary (D*H)) : H.coeff 0=1 := by
  classical
  have existsD : ∃ i, D.coeff i≠0 := ⟨D.natDegree,by rw [coeff_natDegree]; exact leadingCoeff_ne_zero.mpr dn⟩
  let m := Nat.find existsD
  have dm : D.coeff m≠0 := Nat.find_spec existsD
  have eq := coeff_single_pair D H m 0 (by
    intro i j sum di _
    have bound : m≤i := Nat.find_min' existsD di
    omega)
  have bit := eq ▸ bits (m+0)
  exact (one_pair (nd _) (nh _) (du _) (hu _) (bit.resolve_left (mul_ne_zero dm h0))).2

/-- Four complete binary pieces, with T=D. The recovered order in each positive
degree is C, E, P. The statement has no bound on any of the degrees. -/
theorem recover_long (P C D E : Poly) (h : Nat) (pos : 0<h)
    (np : Nonneg P) (nc : Nonneg C) (nd : Nonneg D) (ne : Nonneg E)
    (p0 : P.coeff 0=1) (e0 : E.coeff 0=1) (cpos : C.coeff 0≠0)
    (bi : Binary (P*E)) (bj : Binary (C*E + X^h*P)) (bk : Binary (D*E+C)) (bd : Binary D) :
    Binary C ∧ Binary E ∧ Binary P := by
  have c0 : C.coeff 0=1 := by
    have bit := bj 0
    simp only [coeff_add,mul_coeff_zero,e0,mul_one,coeff_X_pow,if_neg (by omega : 0≠h),zero_mul,add_zero] at bit
    exact bit.resolve_left cpos
  have d0 : D.coeff 0=0 := by
    have bit := bk 0
    simp only [coeff_add,mul_coeff_zero,e0,c0,mul_one] at bit
    rcases bit with h | h <;> linarith only [h,nd 0]
  have all (n : Nat) : Bit (C.coeff n) ∧ Bit (E.coeff n) ∧ Bit (P.coeff n) := by
    induction n using Nat.strong_induction_on with
    | h n ih =>
      by_cases zero : n=0
      · subst n; exact ⟨Or.inr c0,Or.inr e0,Or.inr p0⟩
      have cb : Bit (C.coeff n) := by
        apply subtract_weight (nc _) (coeff_weight D E n (by
          intro i j eq
          by_cases iz : i=0
          · simp only [iz,d0,zero_mul]; exact ⟨0,by simp⟩
          · exact bit_times (bd _) (ih j (by omega)).2.1))
        simpa only [coeff_add,add_comm] using bk n
      have eb : Bit (E.coeff n) := by
        apply read_right C E n ne c0 (subtract_weight (product_nn C E nc ne n)
          (shifted_weight P pos (fun i hi => (ih i hi).2.2)) (by simpa only [coeff_add] using bj n))
        intro i j eq jn
        by_cases last : i=n
        · exact bit_times (last ▸ cb) (ih j jn).2.1
        · exact bit_times (ih i (by omega)).1 (ih j jn).2.1
      refine ⟨cb,eb,read_left P E n np e0 (bi n) ?_⟩
      intro i j eq il
      by_cases last : j=n
      · exact bit_times (ih i il).2.2 (last ▸ eb)
      · exact bit_times (ih i il).2.2 (ih j (by omega)).2.1
  exact ⟨fun n => (all n).1,fun n => (all n).2.1,fun n => (all n).2.2⟩

end Green28R14
