import DigitRecovery

noncomputable section
open Polynomial Green28 Green28R03 Green28R13
namespace Green28R14

/-- Four binary pieces in the singleton-middle case. The lowest term of D
can have positive degree. H at its inner edge is assumed occupied. -/
theorem recover_short (P D E H : Poly) (α : ℝ) (h : Nat) (pos : 0<h) (ap : 0<α)
    (np : Nonneg P) (nd : Nonneg D) (ne : Nonneg E) (nh : Nonneg H)
    (du : ∀ i, D.coeff i≤1) (hu : ∀ i, H.coeff i≤1) (dn : D≠0)
    (p0 : P.coeff 0=1) (e0 : E.coeff 0=1) (occupied : H.coeff 0≠0)
    (bi : Binary (P*E)) (bj : Binary (P*H+X^h*(C α*E)))
    (bk : Binary (D*E+C α*H)) (bt : Binary (D*H)) :
    α=1 ∧ Binary D ∧ Binary H ∧ Binary P ∧ Binary E := by
  have h0 := positive_constant_unit D H dn occupied nd nh du hu bt
  have d0bit : Bit (D.coeff 0) := by simpa only [mul_coeff_zero,h0,mul_one] using bt 0
  have k0 : Bit (D.coeff 0+α) := by
    simpa only [coeff_add,mul_coeff_zero,coeff_C_zero,h0,e0,mul_one] using bk 0
  have base : D.coeff 0=0 ∧ α=1 := by
    rcases d0bit with d | d <;> rcases k0 with k | k <;> constructor <;> linarith only [d,k,ap]
  obtain ⟨d0,rfl⟩ := base
  simp only [C_1,one_mul] at bj bk
  have all (n : Nat) : Bit (D.coeff n) ∧ Bit (H.coeff n) ∧ Bit (P.coeff n) ∧ Bit (E.coeff n) := by
    induction n using Nat.strong_induction_on with
    | h n ih =>
      by_cases zero : n=0
      · subst n; exact ⟨Or.inl d0,Or.inr h0,Or.inr p0,Or.inr e0⟩
      have db : Bit (D.coeff n) := by
        apply read_left D H n nd h0 (bt n)
        intro i j eq low
        by_cases iz : i=0
        · simp only [iz,d0,zero_mul]; exact weight_bit (Or.inl rfl)
        · exact bit_times (ih i low).1 (ih j (by omega)).2.1
      have hb : Bit (H.coeff n) := by
        apply subtract_weight (nh n) (coeff_weight D E n (by
          intro i j eq
          by_cases iz : i=0
          · simp only [iz,d0,zero_mul]; exact weight_bit (Or.inl rfl)
          have eb := (ih j (by omega)).2.2.2
          by_cases last : i=n
          · exact bit_times (last ▸ db) eb
          · exact bit_times (ih i (by omega)).1 eb))
        simpa only [coeff_add,add_comm] using bk n
      have pb : Bit (P.coeff n) := by
        apply read_left P H n np h0 (subtract_weight (product_nn P H np nh n)
          (shifted_weight E pos (fun i hi => (ih i hi).2.2.2)) (by simpa only [coeff_add] using bj n))
        intro i j eq il
        by_cases last : j=n
        · exact bit_times (ih i il).2.2.1 (last ▸ hb)
        · exact bit_times (ih i il).2.2.1 (ih j (by omega)).2.1
      refine ⟨db,hb,pb,read_right P E n ne p0 (bi n) ?_⟩
      intro i j eq jl
      by_cases last : i=n
      · exact bit_times (last ▸ pb) (ih j jl).2.2.2
      · exact bit_times (ih i (by omega)).2.2.1 (ih j jl).2.2.2
  exact ⟨rfl,fun n => (all n).1,fun n => (all n).2.1,fun n => (all n).2.2.1,fun n => (all n).2.2.2⟩

end Green28R14
