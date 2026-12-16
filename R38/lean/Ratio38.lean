import Catalogue38

noncomputable section
open Polynomial Finset Green28 Green28R34
namespace Green28R38
variable {a : ℝ} {A B : Poly}

theorem ratio (d : Frame false) (hp : 0<d.H.eval 1) (jp : 0<d.J.eval 1) :
    d.V.eval 1 < d.U.eval 1 ∧ d.U.eval 1 < 2*d.V.eval 1 := by
  have vp : 0 < d.V.eval 1 := by
    have w := d.v.atMost d.p
    rw [d.vp] at w
    omega
  have q := congrArg (fun Z : ZP => Z.eval 1) d.eqQ
  have r := congrArg (fun Z : ZP => Z.eval 1) d.eqR
  simp only [mid, Bool.false_eq_true, ↓reduceIte, eval_mul, eval_add, eval_sub] at q r
  constructor
  · have kp := d.positive
    apply lt_of_mul_lt_mul_right _ (show 0≤d.J.eval 1+d.J.eval 1+d.K.eval 1 by omega)
    rw [r]
    exact mul_lt_mul_of_pos_left (by omega) vp
  · have h := count4 d
    apply lt_of_mul_lt_mul_right _ hp.le
    rw [q,mul_comm 2,mul_assoc]
    exact mul_lt_mul_of_pos_left (by omega) vp

/-- Recover the coefficient counts without introducing auxiliary hypotheses. -/
def number (A : Poly) (x : ℝ) := (A.support.filter fun i => A.coeff i = x).card

theorem read_count {X : ZP} {x : ℝ} (pos : 0<x)
    (data : ∀ i, X.coeff i = if A.coeff i=x then 1 else 0) : X.eval 1 = (number A x : ℤ) := by
  have e : X.support = A.support.filter fun i => A.coeff i=x := by
    ext i
    rw [mem_filter,mem_support_iff,mem_support_iff,data]
    split
    · rename_i h
      simp [h,pos.ne']
    · rename_i h
      simp [h]
  rw [total,e]
  unfold number
  trans ∑ _i∈A.support.filter (fun i => A.coeff i=x), (1:ℤ)
  · exact sum_congr rfl fun i hi => by rw [data,if_pos (mem_filter.mp hi).2]
  · simp

theorem tr_counts (tr : Four) (c : Fits row04 a A B)
    (la : ∀ i, A.coeff i = WeightA a (tr.L i)) :
    tr.b.U.eval 1=(number A 1:ℤ) ∧ tr.b.V.eval 1=(number A a:ℤ) := by
  have comp (i : ℕ) : tr.b.U.coeff i = (if A.coeff i=1 then 1 else 0) ∧
      tr.b.V.coeff i = (if A.coeff i=a then 1 else 0) := by
    have types : (tr.b.U.coeff i = 0 ∧ tr.b.V.coeff i = 0) ∨
        (tr.b.U.coeff i = 1 ∧ tr.b.V.coeff i = 0) ∨
        (tr.b.U.coeff i = 0 ∧ tr.b.V.coeff i = 1) := by
      by_cases hi : i=0
      · right;left;rw [hi,tr.u,tr.v,tr.start];decide
      have mu := (tr.bounds (.inl rfl) i).1
      have mx := (tr.bounds (.inl rfl) i).2.1
      have cases := vFlag a row04 (tr.L i) (tr.legal i (Nat.pos_of_ne_zero hi))
      rw [←tr.v,←tr.u] at cases
      omega
    rw [la,WeightA,←tr.u,←tr.v]
    rcases types with ⟨u,v⟩|⟨u,v⟩|⟨u,v⟩ <;>
      simp [u,v,c.pos.ne,c.lt.ne,c.lt.ne']
  exact ⟨read_count zero_lt_one fun i => (comp i).1,read_count c.pos fun i => (comp i).2⟩

end Green28R38
