import Project40

noncomputable section
open Polynomial Finset Green28 Green28R34 Green28R38
namespace Green28R40

/-- Consequences of the real unit interval. No coefficient bound on q. -/
structure Rule (z : Letter) : Prop where
  u : digit z.u
  v : digit z.v
  occupied : z.r≠0 ∨ z.q≠0 → z.u=0
  zero : z.r=0 → z.q=0 → digit z.w
  unit : z.r=0 → z.q=0 → z.v=1 → z.w=0
  touch : z.r=0 → z.q=1 → z.w=1
  neg : z.r=0 → z.q= -1 → z.w=0
  one : z.r=1 → z.q=1 → z.w=1
  plus : z.r=1 → z.q=2 → z.w=1
  minus : z.r=1 → z.q= -1 → z.w≤0

def Legal (z : Letter) : Prop :=
  (z.u=0 ∧ z.v=0) ∨ (z.u=1 ∧ z.v=0) ∨ (z.u=0 ∧ z.v=1)

variable {a : ℝ} {A B : Poly} {z : Letter}

theorem unit_rule (pos : 0<a) (lt : a<1) (ind : Independent3 a) (h : Legal z)
    (lo : 0≤WeightB a z) (hi : WeightA a z + WeightB a z ≤ 1) : Rule z := by
  have bp : 0≤WeightA a z := by
    rcases h with ⟨u,v⟩|⟨u,v⟩|⟨u,v⟩ <;> simp [WeightA,u,v,pos.le]
  have up := (le_add_of_nonneg_left bp).trans hi
  unfold Legal at h
  unfold WeightA WeightB at hi
  unfold WeightB at lo up
  have pin (w : ℤ) (l : (0:ℝ)<w) (u : (w:ℝ)<2) : w=1 := by
    norm_cast at l u
    omega
  have pin0 (w : ℤ) (l : (-1:ℝ)<w) (u : (w:ℝ)<1) : w=0 := by
    have l' : (-1:ℤ)<w := by exact_mod_cast l
    have u' : w<1 := by exact_mod_cast u
    omega
  have sq := sq_pos_of_pos pos
  have short : a^2<a := by nlinarith
  refine ⟨by unfold digit;omega,by unfold digit;omega,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · intro ne
    by_contra nz
    have u : z.u=1 := by omega
    have v : z.v=0 := by omega
    rw [u,v,Int.cast_one,Int.cast_zero] at hi
    have e := ind z.w (-z.q) z.r (by push_cast;linarith)
    omega
  · intro r q
    rw [r,q,Int.cast_zero] at lo up
    have e : (0:ℝ)≤z.w ∧ (z.w:ℝ)≤1 := by constructor <;> linarith
    norm_cast at e
    unfold digit
    omega
  · intro r q v
    have u : z.u=0 := by omega
    rw [u,v,r,q,Int.cast_one,Int.cast_zero] at hi
    rw [r,q,Int.cast_zero] at lo
    exact pin0 _ (by linarith) (by linarith)
  · intro r q
    rw [r,q,Int.cast_one,Int.cast_zero] at lo up
    exact pin _ (by linarith) (by linarith)
  · intro r q
    rw [r,q] at lo up
    push_cast at lo up
    exact pin0 _ (by linarith) (by linarith)
  · intro r q
    rw [r,q,Int.cast_one] at lo up
    exact pin _ (by linarith) (by linarith)
  · intro r q
    rw [r,q] at lo up
    push_cast at lo up
    exact pin _ (by linarith) (by linarith [sq_pos_of_ne_zero (sub_ne_zero.mpr lt.ne)])
  · intro r q
    rw [r,q] at up
    push_cast at up
    have uw : (z.w:ℝ)<1 := by linarith
    norm_cast at uw
    omega

theorem coordinate_unique (ind : Independent3 a) {y z : Letter}
    (eq : WeightB a y=WeightB a z) : y.q=z.q ∧ y.r=z.r ∧ y.w=z.w := by
  unfold WeightB at eq
  have h := ind (y.w-z.w) (z.q-y.q) (y.r-z.r) (by push_cast;linarith)
  have e : y.q=z.q := by omega
  have u : y.r=z.r := by omega
  rw [e,u] at eq
  exact ⟨e,u,by exact_mod_cast (show (y.w:ℝ)=z.w by linarith)⟩

end Green28R40
