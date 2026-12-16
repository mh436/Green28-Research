import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Multiset
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

noncomputable section
namespace Green28R31

abbrev Row := List (List ℕ)
abbrev Pattern := List Row

def rowValue (w : ℕ → ℝ) (row : Row) : ℝ :=
  (row.map (fun m => (m.map w).prod)).sum

def holds (w : ℕ → ℝ) : Pattern → Prop
  | [] => True
  | row::rest => rowValue w row=1 ∧ holds w rest

def Impossible (p : Pattern) : Prop :=
  ∀ w : ℕ → ℝ, (∀ i, 0<w i ∧ w i<1) → holds w p → False

theorem all_rows {w : ℕ → ℝ} {p : Pattern} (h : ∀ r∈p,rowValue w r=1) : holds w p := by
  induction p with
  | nil => exact True.intro
  | cons r p ih =>
    exact ⟨h r (by simp),ih (fun t ht => h t (List.mem_cons_of_mem _ ht))⟩

theorem strict_factor {x y : ℝ} (hx : 0<x) (hy : y<1) : 0<x-x*y :=
  sub_pos.mpr (by simpa only [mul_one] using mul_lt_mul_of_pos_left hy hx)

theorem strict_times {x y : ℝ} (hx : 0<x ∧ x<1) (hy : 0<y ∧ y<1) :
    0<x*y ∧ x*y<1 :=
  ⟨mul_pos hx.1 hy.1,lt_trans (sub_pos.mp (strict_factor hx.1 hy.2)) hx.2⟩

/-- A reference obstruction with two whole convolution classes. -/
theorem sample : Impossible [[[0],[1]],[[0,2],[1,3]]] := by
  intro w hw h
  simp only [holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,_⟩:=h
  have pos:=add_pos (strict_factor (hw 0).1 (hw 2).2) (strict_factor (hw 1).1 (hw 3).2)
  apply pos.ne'
  linear_combination e0-e1

end Green28R31
