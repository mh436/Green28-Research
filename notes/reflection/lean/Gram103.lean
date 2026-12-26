import Row103
import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/- Cubic monomials indexed by the exponents of V,W. In a product with
   the reflected second column, the two exponents of that column swap. -/
namespace G103.Algebra
open Finset
abbrev Exp := ℕ × ℕ
def exps : List Exp :=
  [(0,0),(1,0),(0,1),(2,0),(1,1),(0,2),(3,0),(2,1),(1,2),(0,3)]
def key (u v : Exp) : Exp := (u.1+v.2,u.2+v.1)
abbrev Ledger := List (Exp × K)

def enter (u : Exp) (d : K) : Ledger → Ledger
| [] => [(u,d)]
| (v,t)::ts => if u=v then (v,d.plus t)::ts else (v,t)::enter u d ts

def offdiag (u : Exp) : Lin → List Exp → Ledger → Ledger
| [],_,s => s
| _::_,[],s => s
| d::ds,v::vs,s => enter (key u v) d (enter (key v u) d (offdiag u ds vs s))
def collect : Q → List Exp → Ledger
| [],_ => []
| _::_,[] => []
| (d,r)::rs,u::us => enter (key u u) d (offdiag u r us (collect rs us))
noncomputable def weight (a : ℝ) (g : Exp → ℝ) : Ledger → ℝ
| [] => 0
| (v,t)::ts => t.val a * g v + weight a g ts

variable {a : ℝ} {ι : Type*}
theorem weight_enter (a : ℝ) (g : Exp → ℝ) (u : Exp) (d : K) (s : Ledger) :
    weight a g (enter u d s) = d.val a * g u + weight a g s := by
  induction s with
  | nil => rfl
  | cons t ts ih =>
    obtain ⟨v,t⟩ := t
    rw [enter]
    split
    · subst u
      rw [weight,weight,K.v_plus];ring
    · rw [weight,weight,ih];ring

theorem weight_zero {s : Ledger} (a : ℝ) (g : Exp → ℝ)
    (test : s.all (fun t => t.2.isZero) = true) : weight a g s = 0 := by
  induction s with
  | nil => rfl
  | cons t ts ih =>
    obtain ⟨v,t⟩ := t
    simp only [List.all_cons,Bool.and_eq_true] at test
    rw [weight,K.ofZero test.1,ih test.2,zero_mul,zero_add]

def products (T : Finset ι) (f : ι → Exp → ℝ) (g : Exp → ℝ) (us : List Exp) :=
  ∀ u ∈ us, ∀ v ∈ us, ∑ i ∈ T, f i u*f i v = g (key u v)

theorem offdiag_spec {T : Finset ι} {f : ι → Exp → ℝ} {g : Exp → ℝ}
    (a : ℝ) (u : Exp) (ds : Lin) (vs : List Exp) (s : Ledger)
    (gram : products T f g (u::vs)) :
    weight a g (offdiag u ds vs s) =
    (∑ i ∈ T, 2*f i u * lin a ds (vs.map (f i))) + weight a g s := by
  induction ds generalizing vs with
  | nil => simp [offdiag,lin]
  | cons d ds ih =>
    cases vs with
    | nil => simp [offdiag]
    | cons v vs =>
      have sub : products T f g (u::vs) := by
        intro w hw z hz
        have inc : ∀ x : Exp, x∈u::vs → x∈u::v::vs := by
          intro x hx
          simp only [List.mem_cons] at *
          exact hx.imp_right Or.inr
        exact gram w (inc w hw) z (inc z hz)
      have h1 := gram u (by simp) v (by simp)
      have h2 := gram v (by simp) u (by simp)
      rw [offdiag,weight_enter,weight_enter,ih vs sub,← h1,← h2]
      rw [Finset.mul_sum,Finset.mul_sum,← add_assoc,← add_assoc,← Finset.sum_add_distrib,
        ← Finset.sum_add_distrib]
      congr 1
      apply Finset.sum_congr rfl
      intro i _
      simp only [List.map,lin];ring

theorem collect_spec {T : Finset ι} {f : ι → Exp → ℝ} {g : Exp → ℝ}
    (a : ℝ) (M : Q) (us : List Exp) (gram : products T f g us) :
    weight a g (collect M us) =
    ∑ i ∈ T, qeval a M (us.map (f i)) := by
  induction M generalizing us with
  | nil => simp [collect,weight,qeval]
  | cons d M ih =>
    obtain ⟨d,r⟩ := d
    cases us with
    | nil => simp [collect,weight]
    | cons u us =>
      have sub : products T f g us :=
        fun v hv w hw => gram v (List.mem_cons_of_mem _ hv) w (List.mem_cons_of_mem _ hw)
      have h1 := gram u (by simp) u (by simp)
      rw [collect,weight_enter,offdiag_spec a _ _ _ _ gram,ih us sub,← h1,Finset.mul_sum,
        ← Finset.sum_add_distrib,← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro i _
      simp only [List.map,qeval];ring

theorem lin_sum (a : ℝ) (T : Finset ι) (f : ι → Exp → ℝ) (ds : Lin) (us : List Exp) :
    (∑ i ∈ T, lin a ds (us.map (f i))) =
      lin a ds (us.map fun u => ∑ i ∈ T, f i u) := by
  induction ds generalizing us with
  | nil => simp [lin]
  | cons d ds ih =>
    cases us with
    | nil => simp
    | cons u us =>
      simp only [List.map,lin,Finset.sum_add_distrib,← Finset.mul_sum,ih]
end G103.Algebra
