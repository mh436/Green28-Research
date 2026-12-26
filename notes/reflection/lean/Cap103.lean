import Read103
import Pair103
noncomputable section
open Polynomial Finset
namespace G103.Poly
variable {D : ℕ} {U V F : ZP} {B : RP} {b : ℝ}

def cells (V : ZP) (i : ℕ) := V.support.filter (fun j => j ≤ i)
theorem cell (i j : ℕ) : j ∈ cells V i ↔ V.coeff j ≠ 0 ∧ j ≤ i := by
  simp [cells,mem_support_iff]

theorem conv (v : Bits V) (B : RP) (i : ℕ) :
    (liftR V * B).coeff i = ∑ j ∈ cells V i, B.coeff (i-j) := by
  rw [coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ
    (fun p q => (liftR V).coeff p * B.coeff q)]
  have sub : cells V i ⊆ range (i+1) :=
    fun j hj => mem_range.mpr (Nat.lt_succ_of_le ((cell _ _).mp hj).2)
  rw [← sum_subset sub (f:=fun j => (liftR V).coeff j * B.coeff (i-j)) (by
    intro j hj nj
    have sj : j ≤ i := Nat.le_of_lt_succ (mem_range.mp hj)
    have e : V.coeff j=0 := by
      by_contra h
      exact nj ((cell i j).mpr ⟨h,sj⟩)
    simp [e])]
  apply Finset.sum_congr rfl
  intro j hj
  rw [lift_coeff,(v j).resolve_left ((cell _ _).mp hj).1,Int.cast_one,one_mul]

theorem pos_conv (v : Bits V) (bb : ∀ i, 0 ≤ B.coeff i) (i : ℕ) :
    0 ≤ (liftR V*B).coeff i := by
  rw [conv v]
  exact Finset.sum_nonneg fun _ _ => bb _

theorem flipped_cap (v : Bits V) (dv : V.natDegree ≤ D) (small : V.support.card ≤ 3)
    (bb : ∀ i, 0 ≤ B.coeff i) (bn : 0 ≤ b) (bound : ∀ i, (liftR V * B).coeff i ≤ b) (i : ℕ) :
    2*((liftR (reflect D V)*B).coeff i) ≤ 3*b := by
  let W := reflect D V
  have w : Bits W := by intro n;rw [show W = reflect D V from rfl,coeff_reflect];apply v
  have size : (cells W i).card ≤ 3 := by
    apply (card_le_card (filter_subset _ _)).trans
    rw [show W = reflect D V from rfl,reflect_support]
    exact card_image_le.trans small
  have loc (p : ℕ) (hp : p ∈ cells W i) : p ≤ i ∧ p ≤ D ∧ V.coeff (D-p) ≠ 0 := by
    obtain ⟨e,h⟩ := (cell i p).mp hp
    have d := (le_natDegree_of_ne_zero e).trans (reflected_le dv)
    rw [show W = reflect D V from rfl,coeff_reflect,revAt_le d] at e
    exact ⟨h,d,e⟩
  have ub (n : ℕ) : ∑ j ∈ cells V n, B.coeff (n-j) ≤ b := by rw [←conv v];exact bound n
  rw [conv w]
  apply triple_cap _ bn size
  · intro p hp
    obtain ⟨_,_,h⟩ := loc p hp
    let n := (D-p)+(i-p)
    have z : D-p ∈ cells V n := (cell _ _).mpr ⟨h,Nat.le_add_right _ _⟩
    have l := (single_le_sum (f:=fun j => B.coeff (n-j)) (fun _ _ => bb _) z).trans (ub n)
    simpa [n] using l
  · intro p hp q hq ne
    obtain ⟨pi,pd,pv⟩ := loc p hp
    obtain ⟨qi,qd,qv⟩ := loc q hq
    let n := (D-q)+(i-p)
    have z : ({D-q,D-p} : Finset ℕ) ⊆ cells V n := by
      intro j hj
      simp only [mem_insert,mem_singleton] at hj
      rcases hj with rfl|rfl
      · exact (cell _ _).mpr ⟨qv,by dsimp only [n];omega⟩
      · exact (cell _ _).mpr ⟨pv,by dsimp only [n];omega⟩
    have l := (sum_le_sum_of_subset_of_nonneg (f:=fun j => B.coeff (n-j))
      z (fun _ _ _ => bb _)).trans (ub n)
    rw [sum_insert (by simp;omega),sum_singleton, show n-(D-q)=i-p by dsimp only [n];omega,
      show n-(D-p)=i-q by dsimp only [n];omega] at l
    exact l
end G103.Poly
