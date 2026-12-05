import WideEnd

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R09

namespace Green28R11

variable {A B : Poly} {g h p s q t : ℕ}

/-- A fractional first coefficient forces a strictly fractional sum of the
    two cubic coefficients. The quadratic coefficients are unrestricted. -/
theorem cubic_sum_of_fractional_first (c : Normalized A B) (frac : ¬ Bit (B.coeff 1)) :
    0 < A.coeff 3 + B.coeff 3 ∧ A.coeff 3 + B.coeff 3 < 1 := by
  have pos : 0 < B.coeff 1 :=
    lt_of_le_of_ne (c.hb 1) (fun e => frac (Or.inl e.symm))
  have lt : B.coeff 1 < 1 :=
    lt_of_le_of_ne (c.ub 1) (fun e => frac (Or.inr e))
  have upper (i : ℕ) : A.coeff i * B.coeff 1 < 1 := calc
    _ ≤ 1 * B.coeff 1 := mul_le_mul_of_nonneg_right (c.ua i) (c.hb 1)
    _ < 1 := by simpa only [one_mul] using lt
  have f1 := c.bits 1
  rw [mul_coeff_one, c.a0, c.b0, one_mul, mul_one] at f1
  have first := f1.resolve_left (ne_of_gt (add_pos_of_pos_of_nonneg pos (c.ha 1)))
  have a1pos : 0 < A.coeff 1 := by linarith only [first, lt]
  have mix1 := mul_pos a1pos pos
  have diag2 : (A * B).coeff 2 = B.coeff 2 + A.coeff 1 * B.coeff 1 + A.coeff 2 := by
    rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
    norm_num [Finset.sum_range_succ, c.a0, c.b0]
  have f2 := c.bits 2
  rw [diag2] at f2
  have second := f2.resolve_left (by linarith only [mix1, c.hb 2, c.ha 2])
  have mass : 0 < A.coeff 2 + B.coeff 2 := by linarith only [second, upper 1]
  have mixpos : 0 < A.coeff 1 * B.coeff 2 + A.coeff 2 * B.coeff 1 := by
    by_cases bpos : 0 < B.coeff 2
    · exact add_pos_of_pos_of_nonneg (mul_pos a1pos bpos) (mul_nonneg (c.ha 2) (c.hb 1))
    · have apos : 0 < A.coeff 2 := by linarith only [mass, bpos]
      exact add_pos_of_nonneg_of_pos (mul_nonneg (c.ha 1) (c.hb 2)) (mul_pos apos pos)
  have m1 : A.coeff 1 * B.coeff 2 ≤ B.coeff 2 := by
    simpa only [one_mul] using mul_le_mul_of_nonneg_right (c.ua 1) (c.hb 2)
  have m2 : A.coeff 2 * B.coeff 1 ≤ A.coeff 2 := by
    simpa only [mul_one] using mul_le_mul_of_nonneg_left (c.ub 1) (c.ha 2)
  have mixlt : A.coeff 1 * B.coeff 2 + A.coeff 2 * B.coeff 1 < 1 := by
    linarith only [second, mix1, m1, m2]
  have diag3 : (A * B).coeff 3 =
      B.coeff 3 + A.coeff 1 * B.coeff 2 + A.coeff 2 * B.coeff 1 + A.coeff 3 := by
    rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
    norm_num [Finset.sum_range_succ, c.a0, c.b0]
  have f3 := c.bits 3
  rw [diag3] at f3
  have third := f3.resolve_left (by linarith only [mixpos, c.ha 3, c.hb 3])
  constructor <;> linarith only [third, mixpos, mixlt]

/-- A cubic hole on one side and a binary cubic coefficient on the other
    suffice to read the opposite first coefficient. -/
theorem quadratic_prefix_bit (c : Normalized A B) (hole : A.coeff 3 = 0)
    (b3 : Bit (B.coeff 3)) : Bit (B.coeff 1) := by
  by_contra frac
  obtain ⟨pos, lt⟩ := cubic_sum_of_fractional_first c frac
  rcases b3 with h | h <;> linarith only [hole, h, pos, lt]

/-- The actual wide end isolates the full upper rectangle for every h < g. -/
theorem wide_upper_rectangle (c : BandFrame A B g h p) (f : BandGeometry A B g h p s q)
    (sep : h < g) (wide : g ≤ q) :
    down (A * B) ((3*g+h)+(g+q)) = down A (3*g+h) * down B (g+q) := by
  have da := c.da
  have db := c.db
  have sq := f.sq
  have budget := f.budget
  apply down_rectangle
  intro i j ai bj
  have al := f.aBand i ai
  have bl := f.bBand j bj
  have di := le_natDegree_of_ne_zero ai
  have dj := le_natDegree_of_ne_zero bj
  omega

/-- The constants of the two suffixes may vanish, even simultaneously. -/
theorem wide_upper_bits (c : BandFrame A B g h p) (f : BandGeometry A B g h p s q)
    (sep : h < g) (wide : g ≤ q) (widths : p+q+t = g+h) (short : p ≤ 2 ∨ t ≤ 2) :
    Binary (down A (3*g+h)) ∧ Binary (down B (g+q)) := by
  let D := down A (3*g+h)
  let G := down B (g+q)
  have da := c.da
  have db := c.db
  have md := suffix_degree_monic A c.ma (3*g+h) (by omega)
  have mg := suffix_degree_monic B c.mb (g+q) (by omega)
  have bits : Binary (D * G) := by
    change Binary (down A (3*g+h) * down B (g+q))
    rw [← wide_upper_rectangle c f sep wide]
    exact fun n => (coeff_down _ _ n).symm ▸ c.bf _
  have hD : Nonneg D := fun n => (coeff_down _ _ n).symm ▸ c.ha _
  have hG : Nonneg G := fun n => (coeff_down _ _ n).symm ▸ c.hb _
  have swap : Binary (G * D) := by rwa [mul_comm]
  have bD : Binary D := by
    rcases short with lo | hi
    · exact small_factor_binary_any D G md.2 mg.2 hD hG bits (md.1.trans_le (by omega))
    · have bG := small_factor_binary_any G D mg.2 md.2 hG hD swap (mg.1.trans_le (by omega))
      exact binary_cofactor D G mg.2 bG hD hG bits
  exact ⟨bD, binary_cofactor G D md.2 bD hG hD swap⟩

/-- Transfer through the full reversed A tail, keeping the strict endpoint. -/
theorem wide_tail (c : BandFrame A B g h p) (f : BandGeometry A B g h p s q)
    (sep : h < g) (wide : g ≤ q) (widths : p+q+t = g+h) (short : p ≤ 2 ∨ t ≤ 2) :
    ∀ j, t < p+j → Bit (B.coeff j) := by
  have bd := (wide_upper_bits c f sep wide widths short).1
  have sq := f.sq
  have da := c.da
  have db := c.db
  have tail (i : ℕ) (hi : s < i) : Bit (A.coeff i) := by
    by_cases absent : A.coeff i = 0
    · exact Or.inl absent
    have loc := f.aBand i absent
    have upper : 3*g+h ≤ i := by omega
    simpa only [coeff_down, Nat.sub_add_cancel upper] using bd (i-(3*g+h))
  intro j hj
  exact binary_suffix_cofactor ⟨c.ma,c.mb,c.ha,c.hb,c.bf,c.a0,c.b0⟩ tail (by omega)

/-- Fifth-layer actual forward wide end; no fairness assumptions appear. -/
theorem fifth_wide_end (c : BandFrame A B g 5 p) (f : BandGeometry A B g 5 p s q)
    (hg : 6 ≤ g) (wide : g ≤ q) : Binary A ∧ Binary B := by
  let t := g+5-(p+q)
  have widths : p+q+t = g+5 := by have := f.budget; dsimp [t]; omega
  have tail := wide_tail c f (by omega) wide widths (by omega)
  have norm : Normalized A B := ⟨c.ma,c.mb,c.ha,c.hb,c.bf,c.a0,c.b0⟩
  suffices bb : Binary B from ⟨binary_cofactor A B c.mb bb c.ha c.hb c.bf, bb⟩
  by_cases large : t ≤ p
  · intro j
    by_cases zero : j = 0
    · exact Or.inr (zero ▸ c.b0)
    exact tail j (by omega)
  by_cases small : p ≤ 1
  · have holes (i : ℕ) (lo : 2 ≤ i) (hi : i ≤ 5) : A.coeff i = 0 := by
      by_contra nz
      have loc := Green28R08.first_A_band c i nz
      omega
    have bit1 : Bit (A.coeff 1) := by
      by_contra frac
      have loc := Green28R08.first_A_band c 1 (fun e => frac (Or.inl e))
      exact linear_run_fraction norm (by decide : 0 < 5) frac holes (tail 5 (by omega))
    have lowBits (i : ℕ) (hi : i ≤ 5) : Bit (A.coeff i) := by
      rcases (show i=0 ∨ i=1 ∨ 2≤i by omega) with rfl | rfl | rest
      · exact Or.inr c.a0
      · exact bit1
      · exact Or.inl (holes i rest hi)
    intro j
    by_cases low : j ≤ 5
    · exact binary_prefix_cofactor c.ha c.hb c.bf c.a0 lowBits j low
    exact tail j (by omega)
  have cubicHole : A.coeff 3 = 0 := by
    by_contra nz
    have loc := Green28R08.first_A_band c 3 nz
    omega
  have bit1 := quadratic_prefix_bit norm cubicHole (tail 3 (by omega))
  intro j
  rcases (show j=0 ∨ j=1 ∨ 2≤j by omega) with rfl | rfl | rest
  · exact Or.inr c.b0
  · exact bit1
  · exact tail j (by omega)

/-- Each width is read from the actual low support in its own orientation. -/
theorem fifth_wide_either (c : BandFrame A B g 5 p) (cross : BandCrossing A B g 5)
    (hg : 6 ≤ g) (wide : g ≤ actualWidth A (2*g+5) ∨ g ≤ actualWidth A.reverse (2*g+5)) :
    Binary A ∧ Binary B := by
  rcases wide with low | high
  · obtain ⟨s,q,f⟩ := c.bands cross
    rw [geometry_width f (by omega)] at low
    exact fifth_wide_end c f hg low
  obtain ⟨s,q,f⟩ := c.reflected.bands (c.reflected_crossing cross)
  rw [geometry_width f (by omega)] at high
  have both := fifth_wide_end c.reflected f hg high
  exact ⟨(bit_reflect A _).1 both.1, (bit_reflect B _).1 both.2⟩

end Green28R11

#check Green28R11.cubic_sum_of_fractional_first
#print axioms Green28R11.cubic_sum_of_fractional_first
#check Green28R11.quadratic_prefix_bit
#print axioms Green28R11.quadratic_prefix_bit
#check Green28R11.wide_upper_rectangle
#print axioms Green28R11.wide_upper_rectangle
#check Green28R11.wide_upper_bits
#print axioms Green28R11.wide_upper_bits
#check Green28R11.wide_tail
#print axioms Green28R11.wide_tail
#check Green28R11.fifth_wide_end
#print axioms Green28R11.fifth_wide_end
#check Green28R11.fifth_wide_either
#print axioms Green28R11.fifth_wide_either
