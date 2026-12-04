import Green28.Fairness
import Green28.FiniteSupports

noncomputable section
open Polynomial Finset
open Green28.SupportCheck

namespace Green28

private def chosen (keep : ℕ → Bool) : ℕ → List ℕ
  | 0 => []
  | n+1 => if keep n then n :: chosen keep n else chosen keep n

private theorem chosen_option (keep : ℕ → Bool) (n : ℕ) : chosen keep n ∈ subsets n := by
  induction n with
  | zero => simp [chosen, subsets]
  | succ n ih =>
    cases h : keep n <;> simp [chosen, subsets, h, ih]

private theorem mem_chosen (keep : ℕ → Bool) (i n : ℕ) :
    i ∈ chosen keep n ↔ i < n ∧ keep i = true := by
  induction n with
  | zero => simp [chosen]
  | succ n ih =>
    cases h : keep n <;> simp only [chosen, h, Bool.false_eq_true, if_false, if_true, List.mem_cons, ih]
    · constructor
      · rintro ⟨hi, hh⟩
        exact ⟨by omega, hh⟩
      · rintro ⟨hi, hh⟩
        have hn : i ≠ n := by rintro rfl; simp_all
        exact ⟨by omega, hh⟩
    · constructor
      · rintro (rfl | ⟨hi, hh⟩)
        · exact ⟨by omega, h⟩
        · exact ⟨by omega, hh⟩
      · rintro ⟨hi, hh⟩
        by_cases eq : i = n
        · exact Or.inl eq
        · exact Or.inr ⟨by omega, hh⟩

private def supportList (A : Poly) : List ℕ := by
  classical
  exact A.natDegree :: chosen (fun i => decide (A.coeff i ≠ 0)) A.natDegree

private theorem support_option (A : Poly) : supportList A ∈ options A.natDegree := by
  classical
  apply List.mem_map.mpr
  exact ⟨_, chosen_option _ _, rfl⟩

private theorem mem_supportList (A : Poly) (ma : A.Monic) (i : ℕ) :
    i ∈ supportList A ↔ A.coeff i ≠ 0 := by
  classical
  simp only [supportList, List.mem_cons, mem_chosen, decide_eq_true_eq]
  constructor
  · rintro (rfl | ⟨_, hi⟩)
    · rw [ma.coeff_natDegree]
      exact one_ne_zero
    · exact hi
  · intro hi
    have le := le_natDegree_of_ne_zero hi
    by_cases h : i = A.natDegree
    · exact Or.inl h
    · exact Or.inr ⟨by omega, hi⟩

private theorem alone_iff (S T : List ℕ) (i j : ℕ) : alone S T i j = true ↔
    ∀ u ∈ S, ∀ v ∈ T, u+v = i+j → u = i := by
  simp only [alone, List.all_eq_true, Bool.or_eq_true, bne_iff_ne, beq_iff_eq]
  constructor
  · intro h u hu v hv eq
    exact (h u hu v hv).resolve_left (fun ne => ne eq)
  · intro h u hu v hv
    by_cases eq : u+v = i+j
    · exact Or.inr (h u hu v hv eq)
    · exact Or.inl eq

private theorem one_of_alone (A B : Poly) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bc : Binary (A*B)) {i j : ℕ}
    (ai : A.coeff i ≠ 0) (bj : B.coeff j ≠ 0)
    (one : alone (supportList A) (supportList B) i j = true) : A.coeff i = 1 := by
  have hsingle : (A*B).coeff (i+j) = A.coeff i * B.coeff j := by
    rw [coeff_mul]
    apply Finset.sum_eq_single (i,j)
    · intro z hz hz'
      obtain ⟨u,v⟩ := z
      have he : u+v=i+j := Finset.mem_antidiagonal.mp hz
      by_cases au : A.coeff u = 0
      · simp [au]
      by_cases bv : B.coeff v = 0
      · simp [bv]
      have ui := (alone_iff _ _ _ _).mp one u ((mem_supportList A ma u).mpr au)
        v ((mem_supportList B mb v).mpr bv) he
      exact (hz' (Prod.ext ui (by dsimp; omega))).elim
    · simp
  have e := bc (i+j)
  rw [hsingle] at e
  exact (one_pair (ha i) (hb j) (coeff_bound A B mb ha hb bc i)
    (coeff_bound B A ma hb ha (by rwa [mul_comm B A]) j)
    (e.resolve_left (mul_ne_zero ai bj))).1

private theorem forced_one (A B : Poly) (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A)
    (hb : Nonneg B) (bc : Binary (A*B)) {i : ℕ} (hi : i ∈ supportList A)
    (hf : forced (supportList A) (supportList B) i = true) : A.coeff i = 1 := by
  obtain ⟨j, hj, h⟩ := List.any_eq_true.mp hf
  exact one_of_alone A B ma mb ha hb bc ((mem_supportList _ ma _).mp hi)
    ((mem_supportList _ mb _).mp hj) h

private theorem alone_of_ones (A B : Poly) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bc : Binary (A*B)) {i j : ℕ}
    (ai : A.coeff i = 1) (bj : B.coeff j = 1) :
    alone (supportList A) (supportList B) i j = true := by
  apply (alone_iff _ _ _ _).mpr
  intro u hu v hv he
  by_contra h
  let D := Finset.antidiagonal (i+j)
  let term := fun z : ℕ × ℕ => A.coeff z.1 * B.coeff z.2
  have base : (i,j) ∈ D := Finset.mem_antidiagonal.mpr rfl
  have other : (u,v) ∈ D.erase (i,j) := Finset.mem_erase.mpr
    ⟨fun eq => h (congrArg Prod.fst eq), Finset.mem_antidiagonal.mpr he⟩
  have positive : 0 < term (u,v) := mul_pos
    (lt_of_le_of_ne (ha u) (Ne.symm ((mem_supportList _ ma _).mp hu)))
    (lt_of_le_of_ne (hb v) (Ne.symm ((mem_supportList _ mb _).mp hv)))
  have hrest := Finset.single_le_sum (f := term) (fun z _ => mul_nonneg (ha z.1) (hb z.2)) other
  have hsum := Finset.sum_erase_add D term base
  have term1 : term (i,j) = 1 := by simp [term, ai, bj]
  have bound : (A*B).coeff (i+j) ≤ 1 := by rcases bc (i+j) with he|he <;> simp [he]
  rw [coeff_mul] at bound
  change ∑ z ∈ D, term z ≤ 1 at bound
  linarith

/-- Independently check all pairs of support masks. A constant term may vanish. -/
theorem fair_degree_ten (F : Poly) (bf : Binary F) (hd : F.natDegree ≤ 10) : Fair F := by
  classical
  intro A B ma mb ha hb e
  subst F
  rw [ma.natDegree_mul mb] at hd
  have degrees := List.all_eq_true.mp through_ten A.natDegree (List.mem_range.mpr (by omega))
  have pair := List.all_eq_true.mp degrees B.natDegree (List.mem_range.mpr (by omega))
  have one := List.all_eq_true.mp pair (supportList A) (support_option A)
  have yes := List.all_eq_true.mp one (supportList B) (support_option B)
  have flip : Binary (B*A) := by rwa [mul_comm B A]
  change classified (supportList A) (supportList B) = true at yes
  simp only [classified, Bool.or_eq_true] at yes
  rcases yes with allUnits | clash
  · have binA : Binary A := by
      intro i
      by_cases hi : A.coeff i = 0
      · exact Or.inl hi
      have mem := (mem_supportList A ma i).mpr hi
      exact Or.inr (forced_one A B ma mb ha hb bf mem (List.all_eq_true.mp allUnits i mem))
    exact ⟨binA, binary_cofactor B A ma binA hb ha flip⟩
  · obtain ⟨i, hi, coll⟩ := List.any_eq_true.mp clash
    obtain ⟨j, hj, multi⟩ := List.any_eq_true.mp coll
    obtain ⟨si, fi⟩ := List.mem_filter.mp hi
    obtain ⟨sj, fj⟩ := List.mem_filter.mp hj
    have ai := forced_one A B ma mb ha hb bf si fi
    have bj := forced_one B A mb ma hb ha flip sj fj
    have solo := alone_of_ones A B ma mb ha hb bf ai bj
    simp [solo] at multi

#print axioms fair_degree_ten

end Green28
