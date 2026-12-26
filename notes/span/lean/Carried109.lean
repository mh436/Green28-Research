import Labels109
noncomputable section
open Polynomial Finset G103.Poly G103.Label G104 G105 G106Audit
namespace G109
variable {H L : Finset ℤ} {z a : ℝ} {p : ℤ → ℝ}

theorem real_involution (A : RP) (z : A.coeff 0≠0) : A.reverse.reverse=A := by
  have e : A.reverse.natDegree=A.natDegree := by
    apply le_antisymm A.reverse_natDegree_le
    apply le_natDegree_of_ne_zero
    rw [coeff_reverse,revAt_le le_rfl,Nat.sub_self]
    exact z
  ext j
  rw [coeff_reverse,coeff_reverse,e,revAt_invol]

/-- Retain the actual origin used in the finite encoding. Based on Integer106R. -/
theorem with_partner (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (major : H.Nonempty) (minor : L.Nonempty) (sep : Disjoint H L)
    (nonneg : ∀ x, 0 ≤ p x) (positive : ∃ x, 0 < p x)
    (finite : ∃ b e : ℤ, p b≠0 ∧ ∀ x, p x ≠ 0 → b ≤ x ∧ x ≤ e)
    {c : ℝ} (hc : 0 < c)
    (uni : ∀ n : ℤ, G103.sumWeight H L z a p n = 0 ∨ G103.sumWeight H L z a p n = c) :
    ∀ l ∈ H ∪ L, (∀ x ∈ H ∪ L, l≤x) →
      ∃ B : RP, Input a (indic l H) (indic l L) B ∧ ∃ b : ℤ, ∀ n : ℕ, B.coeff n = z/c * p (b+n) := by
  intro l hl low
  have hu : ∀ x ∈ H, l ≤ x := fun x h => low x (mem_union.mpr (Or.inl h))
  have hv : ∀ x ∈ L, l ≤ x := fun x h => low x (mem_union.mpr (Or.inr h))
  obtain ⟨b,e,pb,bds⟩ := finite
  obtain ⟨j,hj⟩ := positive
  let q := fun x => z/c*p x
  have scale := div_pos hz hc
  have supp : ∀ x, q x ≠ 0 → b ≤ x ∧ x ≤ e := by
    intro x hq
    exact bds _ (fun h => hq (by dsimp [q]; rw [h,mul_zero]))
  have nz : encoding q b e ≠ 0 := by
    intro h
    have t := read_q supp (off b j)
    rw [h,coeff_zero,off_cast (bds j hj.ne').1,show b+(j-b)=j by ring] at t
    exact (mul_pos scale hj).ne t
  have pos : NN (encoding q b e) := by
    intro i
    rw [read_q supp]
    exact mul_nonneg scale.le (nonneg _)
  have prod : Bin (act a (indic l H) (indic l L) * encoding q b e) := by
    intro i
    let n := l+b+(i:ℤ)
    rw [act,add_mul,mul_assoc (C a),coeff_add,coeff_C_mul,sum_conv hu supp,sum_conv hv supp]
    have g : readAt H q n + a*readAt L q n = G103.sumWeight H L z a p n / c := by
      simp only [readAt,q,G103.sumWeight,←Finset.mul_sum]
      ring
    change readAt H q n + a*readAt L q n = 0 ∨ readAt H q n + a*readAt L q n = 1
    rw [g]
    rcases uni n with h|h
    · exact Or.inl (by rw [h,zero_div])
    · exact Or.inr (by rw [h,div_self hc.ne'])
  have model := normalise pa la (mask_bits _) (mask_bits _) (mask_nonzero hu major)
    (mask_nonzero hv minor) (apart_shifts hu hv sep) pos nz prod
  let U := indic l H
  let V := indic l L
  let D := (act a U V).natDegree
  have bot : (act a U V).coeff 0≠0 := by
    rcases mem_union.mp hl with h|h
    · have e := (occupancy pa la (mask_bits _) (mask_bits _) (apart_shifts hu hv sep) 0).2.1.mpr
        (first_mask h)
      exact e.trans_ne one_ne_zero
    · have e := (occupancy pa la (mask_bits _) (mask_bits _) (apart_shifts hu hv sep) 0).2.2.mpr
        (first_mask h)
      exact e.trans_ne pa.ne'
  have wd : U.natDegree≤D := by
    have w := (occupancy pa la (mask_bits _) (mask_bits _) (apart_shifts hu hv sep) U.natDegree).2.1.mpr
      (mono_of_bit (mask_bits _) (mask_nonzero hu major)).coeff_natDegree
    exact le_natDegree_of_ne_zero (w.trans_ne one_ne_zero)
  have r : (reflect D U).natDegree=D := by
    refine le_antisymm (reflected_le wd) ?_
    have eq : (act a (reflect D U) (reflect D V)).natDegree=(reflect D U).natDegree :=
      (act_degree a model.hu model.u model.dv).1
    rw [←eq,flip_act]
    apply le_natDegree_of_ne_zero
    rw [coeff_reflect,revAt_le le_rfl,Nat.sub_self]
    exact bot
  have res := model.reverse
  change Input a (reflect (reflect D U).natDegree (reflect D U))
     (reflect (reflect D U).natDegree (reflect D V)) _ at res
  rw [r,twice,twice] at res
  let A := encoding q b e
  have zero : A.coeff 0≠0 := by
    dsimp only [A]
    rw [read_q supp, Nat.cast_zero,add_zero]
    exact mul_ne_zero scale.ne' pb
  have twiceA := real_involution A zero
  change Input a (indic l H) (indic l L) A.reverse.reverse at res
  rw [twiceA] at res
  exact ⟨A,res,b,read_q supp⟩
end G109
