import ExclusionTerms
import CornerEquality

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16
namespace Green28R27

/-- A row is full when exactly two distinct cells occur in its entire sum class. -/
def ExactPair {r c s} (G : Grid r c s) (i j k l : Nat) : Prop :=
  G.x k+G.y l=G.x i+G.y j ∧ excluded G i j k

/-- The R16 grid already contains the two-class strict domination rule.
    Two further facts are needed to eliminate the parallel classes. -/
structure Mass {r c s} (G : Grid r c s) : Prop where
  pair : ∀ {i j k l}, i<r → j<c → k<r → l<c → i≠k →
    ExactPair G i j k l → G.a i*G.b j+G.a k*G.b l=1
  strict : ∀ {i j k l m n}, i<r → j<c → k<r → l<c → m<r → n<c →
    i≠k → i≠m → k≠m → G.x k+G.y l=G.x i+G.y j → G.x m+G.y n=G.x i+G.y j →
    G.a i*G.b j+G.a k*G.b l<1

theorem below_three {A B : Poly} (H : Normalized A B) {x y u v z w : Nat}
    (xu : x≠u) (xz : x≠z) (uz : u≠z) (uv : u+v=x+y) (zw : z+w=x+y)
    (pos : 0<A.coeff z*B.coeff w) : A.coeff x*B.coeff y+A.coeff u*B.coeff v<1 := by
  classical
  let cell := fun t : Nat×Nat=>A.coeff t.1*B.coeff t.2
  let T : Finset (Nat×Nat):={(x,y),(u,v),(z,w)}
  have sub : T⊆Finset.antidiagonal (x+y) := by
    intro p hp
    simp only [T,mem_insert,mem_singleton] at hp
    rcases hp with rfl|rfl|rfl <;> apply Finset.mem_antidiagonal.mpr
    · rfl
    · exact uv
    · exact zw
  have lo : ∑ p∈T,cell p≤(A*B).coeff (x+y) := by
    rw [coeff_mul]
    exact sum_le_sum_of_subset_of_nonneg sub (fun p _ _=>mul_nonneg (H.ha p.1) (H.hb p.2))
  have hi : (A*B).coeff (x+y)≤1 := by
    rcases H.bits (x+y) with h|h <;> rw [h]
    norm_num
  simp only [T,sum_insert (show (x,y)∉({(u,v),(z,w)} : Finset (Nat×Nat)) by simp [xu,xz]),
    sum_insert (show (u,v)∉({(z,w)} : Finset (Nat×Nat)) by simp [uz]),
    sum_singleton,cell] at lo
  linarith only [lo,hi,pos]

private theorem distinct_pos {S : Finset Nat} {i k : Nat} (hi : i<S.card) (hk : k<S.card) (h : i≠k) :
    position S i≠position S k := by
  rcases lt_or_gt_of_ne h with u|u
  · exact (position_strict S u hk).ne
  exact (position_strict S u hi).ne.symm

/-- Both extra reads are theorems about the real convolution, including all unseen terms. -/
theorem grid_mass {A B : Poly} (H : Normalized A B) (na : ¬Binary A) (nb : ¬Binary B) :
    Mass (gridOf A B H na nb) := by
  let G:=gridOf A B H na nb
  constructor
  · intro i j k l hi hj hk _ ik both
    have cover := only_from_excluded G hi hj both.2
    have isolated : ∀ a b, a+b=G.x i+G.y j → A.coeff a≠0 → B.coeff b≠0 →
        a=G.x i ∨ a=G.x k := by
      intro a b eq ha hb
      have h:=mem_support_iff.mpr ha
      have f:=mem_support_iff.mpr hb
      have ae : G.x (rankOf _ a)=a := position_rank _ h
      have be : G.y (rankOf _ b)=b := position_rank _ f
      rcases cover _ _ (rankOf_lt _ h) (rankOf_lt _ f) (by rwa [ae,be]) with m|m
      · exact Or.inl (ae.symm.trans (congrArg G.x m))
      exact Or.inr (ae.symm.trans (congrArg G.x m))
    have val:=coeff_two_cells A B _ (G.x i) (G.y j) (G.x k) (G.y l) rfl both.1
      (distinct_pos hi hk ik) isolated
    have occ : (A*B).coeff (G.x i+G.y j)≠0:=nonzero_sum A B H.ha H.hb
      (ne_of_gt (G.aPos hi)) (ne_of_gt (G.bPos hj))
    exact val.symm.trans ((H.bits _).resolve_left occ)
  · intro i j k l m n hi _ hk _ hm hn ik im km eq1 eq2
    exact below_three (x:=G.x i) (y:=G.y j) (u:=G.x k) (v:=G.y l) (z:=G.x m) (w:=G.y n)
      H (distinct_pos hi hk ik) (distinct_pos hi hm im) (distinct_pos hk hm km) eq1 eq2
      (mul_pos (G.aPos hm) (G.bPos hn))

/-- A positive common multiplier can be cancelled across two complete classes. -/
theorem parallel_cancel {x u y z : ℝ} (hu : 0<u)
    (h : x+u*y=1) (k : x+u*z=1) : y=z :=
  mul_left_cancel₀ hu.ne' (add_left_cancel (h.trans k.symm))

end Green28R27
