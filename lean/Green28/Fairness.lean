import Green28.RealWindows

noncomputable section
open Polynomial
namespace Green28

theorem one_pair {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (ux : x ≤ 1) (uy : y ≤ 1)
    (h : x*y = 1) : x = 1 ∧ y = 1 := by
  have hh := mul_le_mul_of_nonneg_left uy hx
  have hk := mul_le_mul_of_nonneg_right ux hy
  rw [h, mul_one] at hh
  rw [h, one_mul] at hk
  exact ⟨le_antisymm ux hh, le_antisymm uy hk⟩

theorem coeff_bound (A B : Poly) (mb : B.Monic) (ha : Nonneg A)
    (hb : Nonneg B) (bin : Binary (A*B)) (i : ℕ) : A.coeff i ≤ 1 := by
  have hc : (A*B).coeff (i+B.natDegree) ≤ 1 := by
    rcases bin (i+B.natDegree) with h|h <;> simp [h]
  simpa [mb.coeff_natDegree] using (term_le_coeff A B ha hb i B.natDegree).trans hc

private theorem nonneg_cut (A : Poly) (g : ℕ → Prop) (ha : Nonneg A) : Nonneg (cut A g) := by
  intro n
  rw [coeff_cut]
  split
  · exact ha n
  · exact le_rfl

private theorem bound_cut (A : Poly) (g : ℕ → Prop) (ha : ∀ i, A.coeff i ≤ 1) (n : ℕ) :
    (cut A g).coeff n ≤ 1 := by
  rw [coeff_cut]
  split <;> simp [ha]

private theorem cut_nonzero (A : Poly) (t : ℕ) (ha : A.coeff 0 = 1) :
    cut A (· ≤ t) ≠ 0 := by
  intro e
  have h := congrArg (fun P : Poly => P.coeff 0) e
  simp [coeff_cut, ha] at h

private theorem binary_cut (A : Poly) (g : ℕ → Prop) (ha : Binary A) : Binary (cut A g) := by
  intro n
  by_cases hg : g n <;> simp [hg, ha n]

private theorem cut_true (A : Poly) : cut A (fun _ => True) = A := by
  ext n
  simp

private theorem pieces_monic (A B : Poly) (na : A ≠ 0) (nb : B ≠ 0)
    (ha : Nonneg A) (hb : Nonneg B) (ua : ∀ i, A.coeff i ≤ 1)
    (ub : ∀ i, B.coeff i ≤ 1) (bin : Binary (A*B)) : A.Monic ∧ B.Monic := by
  have e := bin (A.natDegree + B.natDegree)
  rw [coeff_mul_degree_add_degree] at e
  have hn := mul_ne_zero (leadingCoeff_ne_zero.mpr na) (leadingCoeff_ne_zero.mpr nb)
  exact one_pair (ha _) (hb _) (ua _) (ub _) (e.resolve_left hn)

private theorem down_monic (A : Poly) (ma : A.Monic) (t : ℕ) (ht : t ≤ A.natDegree) :
    (down A t).Monic := by
  have he : (down A t).coeff (A.natDegree-t) = 1 := by
    simpa [coeff_down, Nat.sub_add_cancel ht] using ma.coeff_natDegree
  have hd : (down A t).natDegree = A.natDegree-t := by
    apply le_antisymm
    · apply natDegree_le_iff_coeff_eq_zero.mpr
      intro i hi
      rw [coeff_down]
      apply coeff_eq_zero_of_natDegree_lt
      omega
    · apply le_natDegree_of_ne_zero
      rw [he]
      exact one_ne_zero
  show (down A t).coeff (down A t).natDegree = 1
  rwa [hd]

private def integerModel (A : Poly) : ℤ[X] := by
  classical
  exact ⟨Finsupp.mapRange (fun x : ℝ => if x = 0 then (0 : ℤ) else 1) (by simp) A.toFinsupp⟩

private theorem model_map (A : Poly) (bin : Binary A) : (integerModel A).map (Int.castRingHom ℝ) = A := by
  ext n
  rw [coeff_map]
  simp only [integerModel, coeff_ofFinsupp, Finsupp.mapRange_apply, toFinsupp_apply]
  rcases bin n with h|h <;> simp [h]

/-- A binary monic divisor has an integral quotient. The coefficient box then gives binarity. -/
theorem binary_cofactor (A B : Poly) (mb : B.Monic) (bb : Binary B)
    (ha : Nonneg A) (hb : Nonneg B) (bc : Binary (A*B)) : Binary A := by
  let f := Int.castRingHom ℝ
  have hm : (integerModel B).Monic := by
    apply Polynomial.monic_of_injective (f := f) (Int.cast_injective)
    simpa [f, model_map B bb] using mb
  let Z := integerModel (A*B) /ₘ integerModel B
  have hZ : Z.map f = A := by
    dsimp [Z]
    rw [map_divByMonic _ hm, show f = Int.castRingHom ℝ from rfl, model_map _ bc, model_map _ bb,
      mul_comm A B, mul_divByMonic_cancel_left A mb]
  intro i
  have he : (Z.coeff i : ℝ) = A.coeff i := by
    simpa [f, coeff_map] using congrArg (fun P : Poly => P.coeff i) hZ
  have h0 : (0 : ℝ) ≤ Z.coeff i := he ▸ ha i
  have h1 : (Z.coeff i : ℝ) ≤ 1 := he ▸ coeff_bound A B mb ha hb bc i
  have i0 : (0 : ℤ) ≤ Z.coeff i := by exact_mod_cast h0
  have i1 : Z.coeff i ≤ (1 : ℤ) := by exact_mod_cast h1
  have ii : Z.coeff i = 0 ∨ Z.coeff i = 1 := by omega
  rcases ii with h|h <;> simp_all

private theorem oriented (A B : Poly) (d L k : ℕ) (hL : L+k = 2*d ∨ 2*d < L) (sep : 2*k < d)
    (mA : A.Monic) (mB : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bc : Binary (A*B)) (c0 : (A*B).coeff 0 = 1)
    (degrees : A.natDegree+B.natDegree = L+d) (small : B.natDegree ≤ d)
    (gap : ∀ n, (A*B).coeff n ≠ 0 → n ≤ d ∨ L ≤ n)
    (low : Fair (cut (A*B) (· ≤ d))) (bottom : Fair (cut (A*B) (· ≤ k)))
    (top : Fair (down (A*B) (L+d-k))) : Binary A ∧ Binary B := by
  have ua := coeff_bound A B mB ha hb bc
  have ub := coeff_bound B A mA hb ha (by rwa [mul_comm B A])
  rw [mul_coeff_zero] at c0
  obtain ⟨a0, b0⟩ := one_pair (ha 0) (hb 0) (ua 0) (ub 0) c0
  let b := B.natDegree
  let p := d-b
  let U := cut A (· ≤ d)
  let s := U.natDegree
  let q := d-s
  have hbp : b+p = d := by dsimp [b,p]; omega
  have hm : A.natDegree = L+p := by dsimp [b,p]; omega
  have u_ne : U ≠ 0 := cut_nonzero A d a0
  have sd : s ≤ d := by
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro n hn
    simp [U, Nat.not_le.mpr hn]
  have hsq : s+q = d := by dsimp [q]; omega
  have hspos : A.coeff s ≠ 0 := by
    have hh : U.coeff s ≠ 0 := by
      rw [show s = U.natDegree from rfl, coeff_natDegree]
      exact leadingCoeff_ne_zero.mpr u_ne
    simpa only [U, coeff_cut, if_pos sd] using hh
  have hmax (i : ℕ) (ai : A.coeff i ≠ 0) (id : i ≤ d) : i ≤ s := by
    apply le_natDegree_of_ne_zero
    simpa only [U, coeff_cut, if_pos id] using ai
  have bbin : Binary B := by
    by_cases close : s+b < L
    · have hclosed : cut (A*B) (· ≤ d) = U * B := by
        have hh := cut_mul A B (· ≤ d) (· ≤ d) (fun _ => True) (by
          intro i j ai bj
          have hj : j ≤ b := le_natDegree_of_ne_zero bj
          have hg := gap (i+j) (nonzero_sum A B ha hb ai bj)
          constructor
          · intro hij
            exact ⟨by omega, trivial⟩
          · rintro ⟨hid, _⟩
            have hi := hmax i ai hid
            omega)
        simpa only [cut_true, U] using hh
      have binprod : Binary (U*B) := hclosed ▸ binary_cut _ _ bc
      have mons := pieces_monic U B u_ne mB.ne_zero (nonneg_cut _ _ ha) hb
        (bound_cut _ _ ua) ub binprod
      exact (low U B mons.1 mB (nonneg_cut _ _ ha) hb hclosed.symm).2
    · have cross : L ≤ s+b := by omega
      have btop : B.coeff b ≠ 0 := by rw [show b = B.natDegree from rfl, mB.coeff_natDegree]; exact one_ne_zero
      have eqL : L+k = 2*d := by omega
      have eqs := real_windows A B d L k b s p q eqL sep hbp hsq cross hm rfl ha hb
        (b0 ▸ one_ne_zero) btop hspos hmax gap
      have binprod := eqs.1 ▸ binary_cut (A*B) (· ≤ k) bc
      have mons := pieces_monic _ _ (cut_nonzero A p a0) (cut_nonzero B q b0)
        (nonneg_cut _ _ ha) (nonneg_cut _ _ hb) (bound_cut _ _ ua) (bound_cut _ _ ub) binprod
      have lowB := (bottom _ _ mons.1 mons.2 (nonneg_cut _ _ ha) (nonneg_cut _ _ hb) eqs.1.symm).2
      have highB := (top _ _ (down_monic A mA L (by omega))
        (down_monic B mB (L-d) (by change L-d ≤ b; omega))
        (fun i => (coeff_down A L i).symm ▸ ha (i+L))
        (fun j => (coeff_down B (L-d) j).symm ▸ hb (j+(L-d))) eqs.2.symm).2
      intro j
      by_cases hj : j ≤ q
      · simpa [hj] using lowB j
      by_cases bz : B.coeff j = 0
      · exact Or.inl bz
      have hsum := gap (s+j) (nonzero_sum A B ha hb hspos bz)
      have above : L-d ≤ j := by omega
      simpa only [coeff_down, Nat.sub_add_cancel above] using highB (j-(L-d))
  exact ⟨binary_cofactor A B mB bbin ha hb bc, bbin⟩

/-- Intrinsic form of the two-block criterion. F need only have the indicated
    empty gap; no separate positivity at d or L is needed. -/
theorem fair_of_windows (F : Poly) (d L k : ℕ) (hL : L+k = 2*d ∨ 2*d < L) (sep : 2*k < d)
    (bin : Binary F) (c0 : F.coeff 0 = 1) (deg : F.natDegree = L+d)
    (gap : ∀ n, F.coeff n ≠ 0 → n ≤ d ∨ L ≤ n)
    (low : Fair (cut F (· ≤ d))) (bottom : Fair (cut F (· ≤ k)))
    (top : Fair (down F (L+d-k))) : Fair F := by
  intro A B mA mB ha hb e
  subst F
  have hdeg := (mA.natDegree_mul mB).symm.trans deg
  have hbd : B.natDegree ≤ d ∨ L ≤ B.natDegree := by
    have c : A.coeff 0 * B.coeff 0 = 1 := by simpa using c0
    have a0 : A.coeff 0 ≠ 0 := by intro h; simp [h] at c
    have bz : B.coeff B.natDegree ≠ 0 := by rw [mB.coeff_natDegree]; exact one_ne_zero
    simpa using gap (0+B.natDegree) (nonzero_sum A B ha hb a0 bz)
  rcases degree_split d L A.natDegree B.natDegree hdeg hbd with ⟨_,sm⟩ | ⟨_,sm⟩
  · exact oriented A B d L k hL sep mA mB ha hb bin c0 hdeg sm gap low bottom top
  · rw [mul_comm A B] at bin c0 gap low bottom top
    exact (oriented B A d L k hL sep mB mA hb ha bin c0 (by omega) sm gap low bottom top).symm

#print axioms fair_of_windows

private theorem linear_binary (A : Poly) (m : A.Monic) (deg : A.natDegree ≤ 1)
    (constant : A.coeff 0 = 0 ∨ A.coeff 0 = 1) : Binary A := by
  intro i
  by_cases h0 : i = 0
  · simpa [h0] using constant
  by_cases ht : i = A.natDegree
  · exact Or.inr (ht ▸ m.coeff_natDegree)
  · exact Or.inl (coeff_eq_zero_of_natDegree_lt (by omega))

/-- This short base range also covers polynomials with zero constant term. -/
theorem fair_degree_two (F : Poly) (bf : Binary F) (deg : F.natDegree ≤ 2) : Fair F := by
  intro A B mA mB ha hb e
  subst F
  rw [mA.natDegree_mul mB] at deg
  have ba (ab : Binary A) : Binary A ∧ Binary B :=
    ⟨ab, binary_cofactor B A mA ab hb ha (by rwa [mul_comm B A])⟩
  have bb (bi : Binary B) : Binary A ∧ Binary B :=
    ⟨binary_cofactor A B mB bi ha hb bf, bi⟩
  by_cases ad : A.natDegree = 0
  · exact ba (linear_binary A mA (by omega) (Or.inr (ad ▸ mA.coeff_natDegree)))
  by_cases bd : B.natDegree = 0
  · exact bb (linear_binary B mB (by omega) (Or.inr (bd ▸ mB.coeff_natDegree)))
  have h := bf 0
  rw [mul_coeff_zero] at h
  rcases h with zero | one
  · rcases mul_eq_zero.mp zero with az | bz
    · exact ba (linear_binary A mA (by omega) (Or.inl az))
    · exact bb (linear_binary B mB (by omega) (Or.inl bz))
  · obtain ⟨a0, _⟩ := one_pair (ha 0) (hb 0) (coeff_bound A B mB ha hb bf 0)
      (coeff_bound B A mA hb ha (by rwa [mul_comm B A]) 0) one
    exact ba (linear_binary A mA (by omega) (Or.inr a0))


end Green28
