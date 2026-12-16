import Shift38

noncomputable section
open Polynomial Finset Green28 Green28R34
namespace Green28R38
variable {a : ℝ} {A B : Poly}

theorem preY (tr : Four) (c : Fits row04 a A B)
    (lb : ∀ i, B.coeff i = WeightB a (tr.L i)) {i : ℕ} (hi : i<tr.p)
    (nz : tr.b.D.coeff i≠0) : B.coeff i = 1 := by
  have r := (transmit tr.b.u tr.b.r tr.quiet tr.low).1 i (by omega)
  have q := tr.low i hi
  rw [tr.tail,T,←tr.r,r,mul_zero,add_zero] at q
  rw [tr.r] at r
  rw [tr.data,D,r,mul_zero,sub_zero] at nz
  have be : B.coeff i = ((tr.L i).w : ℝ) := by simp [lb,WeightB,q,r]
  have iz : 0 ≤ (tr.L i).w := by
    have l := c.hb i
    rw [be] at l
    exact_mod_cast l
  by_cases ho : i=0
  · exact ho ▸ c.b0
  have le : B.coeff i ≤ 1 := by linarith [c.ends (Nat.pos_of_ne_zero ho), c.ha i]
  rw [be] at le ⊢
  have il : (tr.L i).w ≤ 1 := by exact_mod_cast le
  rw [show (tr.L i).w=1 by omega,Int.cast_one]

theorem no_unit_pair (c : Fits row04 a A B) {x y : ℕ} (py : 0 < y)
    (ax : A.coeff x = 1) (by1 : B.coeff y = 1) : A.coeff (x+y) ≠ 1 := by
  intro axy
  let S : Finset (ℕ × ℕ) := {(x,y),(x+y,0)}
  have sub : S ⊆ antidiagonal (x+y) := by
    intro z hz
    simp only [S,mem_insert,mem_singleton] at hz
    rcases hz with rfl|rfl <;> simp
  have le := sum_le_sum_of_subset_of_nonneg
    (f:=fun z : ℕ × ℕ => A.coeff z.1 * B.coeff z.2) sub
    (fun z _ _ => mul_nonneg (c.ha z.1) (c.hb z.2))
  have b : (A*B).coeff (x+y) ≤ 1 := by rcases c.bits (x+y) with h|h <;> simp [h]
  rw [coeff_mul] at b
  have w := le.trans b
  have ne : (x,y) ≠ (x+y,0) := fun h => py.ne' (congrArg Prod.snd h)
  rw [sum_insert (by simpa using ne),sum_singleton] at w
  norm_num [ax,axy,c.b0,by1] at w

/-- Obstruction to losing an early U slot. Its replacement needs an
    early positive Y, paired with a V at or beyond the first deviation. -/
theorem gap_witness (tr : Four) (c : Fits row04 a A B)
    (la : ∀ i, A.coeff i = WeightA a (tr.L i))
    (lb : ∀ i, B.coeff i = WeightB a (tr.L i))
    {n i : ℕ} (lo : Low (residual tr) n) (ip : i<tr.p)
    (ui : tr.b.U.coeff i=1) (ai : A.coeff i=1) (miss : tr.b.V.coeff (i+tr.p)=0) :
    ∃ s y, n ≤ s ∧ 0 < y ∧ s+y=i+tr.p ∧ A.coeff s=a ∧ B.coeff y=1 := by
  have u : NN tr.b.U := fun h => (tr.bounds (.inl rfl) h).1
  have q : NN tr.b.Q := fun h => (tr.bounds (.inl rfl) h).2.2.2.1
  have cell := u.cell q i tr.p
  rw [ui,tr.q,tr.first,show touch.q=1 from rfl,one_mul,tr.b.q,coeff_mul] at cell
  obtain ⟨⟨s,y⟩,pair,nz⟩ := exists_ne_zero_of_sum_ne_zero (ne_of_gt (lt_of_lt_of_le zero_lt_one cell))
  have eq : s+y=i+tr.p := mem_antidiagonal.mp pair
  have vs : tr.b.V.coeff s ≠ 0 := left_ne_zero_of_mul nz
  have ps : tr.p ≤ s := le_of_not_gt fun l => vs (tr.quiet s l)
  have py : 0 < y := by
    by_contra hy
    exact vs (by rw [show s=i+tr.p by omega,miss])
  have by1 := preY tr c lb (i:=y) (by omega) (right_ne_zero_of_mul nz)
  have sv : tr.b.V.coeff s=1 := by
    rw [tr.v] at vs ⊢
    exact ((vFlag a row04 (tr.L s) (tr.legal s (by omega))).resolve_left (fun h => vs h.1)).1
  refine ⟨s,y,?_,py,eq,?_,by1⟩
  · by_contra h
    have f := lo s (not_le.mp h)
    rw [residual,coeff_sub,coeff_X_pow_mul',if_pos ps,sv,sub_eq_zero,tr.u] at f
    have hu : A.coeff (s-tr.p) = 1 := by
      have z := tr.quiet (s-tr.p) (by omega)
      rw [tr.v] at z
      simp [la,WeightA,←f,z]
    exact no_unit_pair c py hu by1 (by rwa [show s-tr.p+y=i by omega])
  · rw [tr.v] at vs sv
    have w := (vFlag a row04 (tr.L s) (tr.legal s (by omega))).resolve_left (fun h => vs h.1)
    simp [la,WeightA,sv,w.2]

end Green28R38
