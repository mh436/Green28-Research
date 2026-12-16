import Letters34
import Mathlib.Tactic.Choose

noncomputable section
open Polynomial Finset Green28
namespace Green28R34

def Cubic (t : Row) (a : ℝ) : Prop :=
  a^3 + t.k*a^2 + t.m*a + t.l = 0

def Independent3 (a : ℝ) : Prop :=
  ∀ x y z : ℤ, (x : ℝ) + a*y + a^2*z = 0 → y = 0 ∧ z = 0

def WeightA (a : ℝ) (z : Letter) : ℝ := z.u + a*z.v
def WeightB (a : ℝ) (z : Letter) : ℝ := z.w - a*z.q + a^2*z.r

def LeftSet (a : ℝ) (x : ℝ) := x = 0 ∨ x = 1 ∨ x = a
def RightSet (t : Row) (a : ℝ) (x : ℝ) :=
  x = 0 ∨ x = 1 ∨ x = 1-a ∨ x = t.x + t.y*a + t.z*a^2 ∨ x = t.d + t.e*a + t.f*a^2

structure Fits (t : Row) (a : ℝ) (A B : Poly) : Prop where
  pos : 0 < a
  lt : a < 1
  a0 : A.coeff 0 = 1
  b0 : B.coeff 0 = 1
  ha : Nonneg A
  hb : Nonneg B
  bits : Binary (A*B)
  left : ∀ i, LeftSet a (A.coeff i)
  right : ∀ i, RightSet t a (B.coeff i)
  used : ∃ i, A.coeff i = a

variable {t : Row} {a : ℝ} {A B : Poly}

theorem Fits.ends (c : Fits t a A B) {i : ℕ} (hi : 0 < i) :
    A.coeff i + B.coeff i ≤ 1 := by
  let Z : Finset (ℕ × ℕ) := {(i,0),(0,i)}
  have sub : Z ⊆ antidiagonal i := by
    intro x h
    simp only [Z, mem_insert,mem_singleton] at h
    rcases h with rfl|rfl <;> simp
  have ne : (i,0) ≠ ((0,i) : ℕ × ℕ) := by simp [hi.ne']
  have le := sum_le_sum_of_subset_of_nonneg
    (f:=fun x : ℕ × ℕ => A.coeff x.1 * B.coeff x.2) sub
    (fun x _ _ => mul_nonneg (c.ha x.1) (c.hb x.2))
  have bound : (A*B).coeff i ≤ 1 := by rcases c.bits i with h|h <;> simp [h]
  rw [coeff_mul] at bound
  simpa [Z,ne,c.a0,c.b0] using le.trans bound

theorem chooseLetter {u v : ℝ} (pa : 0 < a) (hv : 0 ≤ v) (e : u+v ≤ 1)
    (x : LeftSet a u) (y : RightSet t a v) :
    ∃ z ∈ alphabet t, u = WeightA a z ∧ v = WeightB a z := by
  rcases x with rfl|rfl|rfl
  · rcases y with rfl|rfl|rfl|rfl|rfl
    · exact ⟨zeroL, by simp [alphabet], by simp [WeightA, zeroL], by simp [WeightB,zeroL]⟩
    · exact ⟨⟨0,0,1,0,0⟩, by simp [alphabet], by simp [WeightA], by simp [WeightB]⟩
    · exact ⟨⟨0,0,1,1,0⟩, by simp [alphabet], by simp [WeightA], by simp [WeightB]⟩
    · exact ⟨⟨0,0,t.x,-t.y,t.z⟩, by simp [alphabet], by simp [WeightA],
        by simp [WeightB]; ring⟩
    · exact ⟨⟨0,0,t.d,-t.e,t.f⟩, by simp [alphabet], by simp [WeightA],
        by simp [WeightB]; ring⟩
  · exact ⟨⟨1,0,0,0,0⟩, by simp [alphabet], by simp [WeightA], by simp [WeightB]; linarith⟩
  · rcases y with rfl|rfl|rfl|rfl|rfl
    · exact ⟨⟨0,1,0,0,0⟩, by simp [alphabet], by simp [WeightA], by simp [WeightB]⟩
    · linarith
    · exact ⟨touch, by simp [alphabet], by simp [WeightA,touch], by simp [WeightB,touch]⟩
    · exact ⟨⟨0,1,t.x,-t.y,t.z⟩, by simp [alphabet], by simp [WeightA],
        by simp [WeightB]; ring⟩
    · exact ⟨⟨0,1,t.d,-t.e,t.f⟩, by simp [alphabet], by simp [WeightA],
        by simp [WeightB]; ring⟩

theorem Fits.letters (c : Fits t a A B) :
    ∃ L : ℕ → Letter, L 0 = origin ∧ (∀ i, 0 < i → L i ∈ alphabet t) ∧
      (∀ i, A.coeff i = WeightA a (L i)) ∧ (∀ i, B.coeff i = WeightB a (L i)) ∧
      ∃ N : ℕ, ∀ i ≥ N, L i = zeroL := by
  let N := A.natDegree+B.natDegree+1
  have H (i : ℕ) : ∃ z : Letter, (i = 0 → z = origin) ∧
      (0 < i → z ∈ alphabet t) ∧ A.coeff i = WeightA a z ∧ B.coeff i = WeightB a z ∧
      (N ≤ i → z = zeroL) := by
    by_cases iz : i = 0
    · subst i
      exact ⟨origin, fun _ => rfl, by omega, by simp [c.a0, WeightA,origin],
        by simp [c.b0,WeightB,origin], by dsimp [N]; omega⟩
    by_cases hn : N ≤ i
    · have ha := coeff_eq_zero_of_natDegree_lt (p:=A) (n:=i) (by dsimp [N] at hn; omega)
      have hb := coeff_eq_zero_of_natDegree_lt (p:=B) (n:=i) (by dsimp [N] at hn; omega)
      exact ⟨zeroL, fun w => (iz w).elim, by simp [alphabet], by simp [ha,WeightA,zeroL],
        by simp [hb,WeightB,zeroL], fun _ => rfl⟩
    obtain ⟨z,h,e,f⟩ := chooseLetter c.pos (c.hb i) (c.ends (by omega)) (c.left i) (c.right i)
    exact ⟨z,fun w => (iz w).elim,fun _ => h,e,f,fun w => (hn w).elim⟩
  choose L h using H
  exact ⟨L,(h 0).1 rfl,fun i => (h i).2.1,fun i => (h i).2.2.1,fun i => (h i).2.2.2.1,
    N, fun i => (h i).2.2.2.2⟩

theorem realize (f : ℕ → ℤ) {N : ℕ} (h : ∀ i ≥ N, f i = 0) :
    ∃ P : ZP, ∀ i, P.coeff i = f i := by
  classical
  refine ⟨∑ i ∈ range N, monomial i (f i), fun i => ?_⟩
  by_cases hi : i < N
  · simp [finset_sum_coeff, coeff_monomial,hi]
  · simp [finset_sum_coeff, coeff_monomial,hi,h i (le_of_not_gt hi)]

end Green28R34
