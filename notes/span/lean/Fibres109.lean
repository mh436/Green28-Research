import Witness109
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108
namespace G109
variable {U V W : ZP} {a : ℝ} {B : RP} {s t i j : ℕ}

/-- Each pair translates to a simultaneous pair of real light contributions.
    The translating pair may depend on i and j. -/
theorem distance (h : Compatible U V W s t) (dV : V.natDegree ≤ U.natDegree)
    (hi : i∈W.support) (hj : j∈W.support) :
    ∃ x∈V.support, ∃ y∈V.support, i+y=j+x := by
  let D := U.natDegree
  have dj : j ≤ D := by
    have := le_natDegree_of_ne_zero (mem_support_iff.mp hj)
    have := h.last
    omega
  let n := i+(D-j)
  have p : 0 < (W*reflect D W).coeff n := by
    rw [coeff_mul]
    have H := single_le_sum (s:=antidiagonal n) (f:=fun x : ℕ×ℕ =>
      W.coeff x.1 * (reflect D W).coeff x.2)
      (fun x _ => show 0 ≤ W.coeff x.1 * (reflect D W).coeff x.2 by
        rcases h.bits x.1 with z|z <;> rcases revbits h.bits D x.2 with w|w <;> simp [z,w])
      (mem_antidiagonal.mpr rfl : (i,D-j)∈antidiagonal n)
    apply lt_of_lt_of_le _ H
    dsimp only
    rw [coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self dj,
      (h.bits j).resolve_left (mem_support_iff.mp hj),
      (h.bits i).resolve_left (mem_support_iff.mp hi)]
    decide
  change 0 < (W*reflect U.natDegree W).coeff n at p
  rw [h.corr,coeff_mul] at p
  by_contra! bad
  refine (ne_of_gt p) (Finset.sum_eq_zero ?_)
  rintro ⟨x,y⟩ hxy
  have z : x+y=n := mem_antidiagonal.mp hxy
  by_cases k : x ∈ V.support
  · rw [coeff_reflect]
    by_cases r : y≤D
    · rw [revAt_le r]
      apply mul_eq_zero_of_right
      by_contra f
      exact bad x k (D-y) (mem_support_iff.mpr f) (by omega)
    rw [revAt_eq_self_of_lt (show U.natDegree<y by omega)]
    exact mul_eq_zero_of_right _ (coeff_eq_zero_of_natDegree_lt (by omega))
  apply mul_eq_zero_of_left
  by_contra f
  exact k (mem_support_iff.mpr f)

def fibre (W : ZP) (B : RP) (i : ℕ) :=
  (cells W i).filter (fun j => B.coeff (i-j)≠0)

theorem four (c : Input a U V B) (ha : G103.Root a)
    (h : Compatible U V W s t)
    (big : 3*(1+a^2)<2*((liftR W*B).coeff i)) :
    4≤(fibre W B i).card := by
  by_contra! few
  let J := fibre W B i
  have loc (j : ℕ) (hj : j∈J) : j∈W.support ∧ j≤i := by
    obtain ⟨x,y⟩ := (cell i j).mp (mem_filter.mp hj).1
    exact ⟨mem_support_iff.mpr x,y⟩
  have ub (n : ℕ) : ∑ j ∈ cells V n, B.coeff (n-j) ≤ 1+a^2 := by
    rw [←G103.Poly.conv c.hv]
    have r : (liftR U+C a*liftR V)*B=liftR (mask (act a U V*B).support) := as_int c.bin
    apply (dominates ha c.hu c.hb r n).trans
    rcases mask_bits (act a U V*B).support n with e|e <;> simp [e,add_nonneg zero_le_one (sq_nonneg a)]
  apply (not_le.mpr big)
  rw [G103.Poly.conv h.bits,←sum_subset (show J ⊆ cells W i from filter_subset _ _)
     (f:=fun j => B.coeff (i-j)) (by
       intro j hj hn
       by_contra non
       exact hn (mem_filter.mpr ⟨hj,non⟩))]
  apply triple_cap _ (add_nonneg zero_le_one (sq_nonneg a)) (by change (fibre W B i).card≤3; omega)
  · intro j hj
    let n := V.natDegree+(i-j)
    have w : V.natDegree∈cells V n := (cell _ _).mpr
      ⟨leadingCoeff_ne_zero.mpr c.nv,Nat.le_add_right _ _⟩
    have b := (single_le_sum (f:=fun x => B.coeff (n-x)) (fun _ _ => c.hb _) w).trans (ub n)
    simpa [n] using b
  intro j hj l hl ne
  obtain ⟨j0,j1⟩ := loc j hj
  obtain ⟨l0,l1⟩ := loc l hl
  obtain ⟨x,hx,y,hy,dxy⟩ := distance h c.dv.le j0 l0
  let n := x+(i-j)
  have sub : ({x,y} : Finset ℕ) ⊆ cells V n := by
    intro z hz
    simp only [mem_insert,mem_singleton] at hz
    rcases hz with rfl|rfl
    · exact (cell _ _).mpr ⟨mem_support_iff.mp hx,by omega⟩
    exact (cell _ _).mpr ⟨mem_support_iff.mp hy,by omega⟩
  have b := (sum_le_sum_of_subset_of_nonneg (f:=fun z => B.coeff (n-z))
    sub (fun _ _ _ => c.hb _)).trans (ub n)
  rwa [sum_insert (by simp;omega),sum_singleton,show n-x=i-j by omega,
    show n-y=i-l by omega] at b
end G109
#check G109.four
#print axioms G109.four
