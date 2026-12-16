import Rays35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

structure Tag (a : ℝ) (h : ℕ) (φ : Form) (k : ℕ) (x c : ℝ) : Prop where
  pos : 0 < k
  small : k ≤ h
  read : label a h φ k x=c
  nonzero : c≠0
  blank : ∀ j, k<j → j≤h → label a h φ j x=0

variable {A B U V : Poly} {p t h k j : ℕ} {a x y c d : ℝ} {φ : Form}

theorem Tag.equal (u : Tag a h φ k x c) (w : Tag a h φ j y d) (e : x=y) :
    k=j ∧ c=d := by
  subst y
  have eq : k=j := by
    rcases lt_trichotomy k j with l|l|l
    · exact (w.nonzero (w.read.symm.trans (u.blank _ l w.small))).elim
    · exact l
    exact (u.nonzero (u.read.symm.trans (w.blank _ l u.small))).elim
  subst j
  exact ⟨rfl,u.read.symm.trans w.read⟩

theorem Tag.member (H : Normalized A B) (top : Top a h φ) {i : ℕ}
    (u : Tag a h φ k (B.coeff i) c) : i∈strictPositions B := by
  rw [strict_eq H.ma H.hb H.ha (by rw [mul_comm];exact H.bits),mem_fracs]
  constructor
  · intro g
    apply u.nonzero
    rw [←u.read,g,labelZero]
  intro g
  apply u.nonzero
  rw [←u.read,g,labelUnit top u.pos u.small]

theorem Tag.value (H : Normalized A B) (top : Top a h φ) {i : ℕ}
    (u : Tag a h φ k (B.coeff i) c) : B.coeff i∈strictValues B :=
  mem_image.mpr ⟨i,u.member H top,rfl⟩

theorem leftTag (H : Normalized A B) (L : Ends A U V p t)
    (top : Top (A.coeff p) h φ) (pos : 0<k) (hk : k≤h) :
    Tag (A.coeff p) h φ k (B.coeff (k*p)) ((-1:ℝ)^k) := by
  refine ⟨pos,hk,(rays H L top hk).start,pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero),?_⟩
  intro j lt le
  exact (rays H L top le).low _ (Nat.mul_lt_mul_of_pos_right lt L.pos)

theorem rightTag (H : Normalized A B) (L : Ends A U V p t)
    (top : Top (A.coeff p) h φ) (pos : 0<k) (hk : k≤h) :
    Tag (A.coeff p) h φ k (B.coeff (B.natDegree-k*t)) ((-V.leadingCoeff)^k) := by
  have h1 := rays H L top hk
  have e := h1.endEq
  refine ⟨pos,hk,?_,pow_ne_zero _ (neg_ne_zero.mpr (leadingCoeff_ne_zero.mpr L.nz)),?_⟩
  · rw [←readTrack,show B.natDegree-k*t=(track B (A.coeff p) h φ k).natDegree by omega]
    exact h1.high
  intro j lt le
  have h2 := (rays H L top le).endEq
  have g := Nat.mul_lt_mul_of_pos_right lt L.later
  rw [←readTrack,coeff_eq_zero_of_natDegree_lt (by omega)]

end Green28R35
