import Finish40
import Palette40

noncomputable section
open Polynomial Green28R34 Green28R38
namespace Green28R40
variable {t : Row}

/-- No cap on the affine alphabet or on integer linear coordinates.
    Even a binary quadratic mask needs two distinct non-affine labels. -/
theorem Book.two_quadratics (b : Book t) (bd : Band t) (rb : RBits b) (stop : HalfStop b) :
    At (b.L (2*b.p)) 1 1 ∧ (At (b.L (3*b.p)) 0 1 ∨ At (b.L (3*b.p)) (-1) 1) := by
  rcases b.binary_rows bd rb stop with ⟨x,y⟩|⟨x,y,_⟩
  · exact ⟨x,.inl y⟩
  · exact ⟨x,.inr y⟩

theorem Pair.bits {b : Book t} (p : Pair b) (sm : Small b) (i : ℕ) : digit (b.L i).q := by
  obtain ⟨⟨q2,r2⟩,⟨q3,r3⟩⟩ := p
  by_cases h : label (b.L i)=(0,0)
  · exact .inl (congrArg Prod.fst h)
  have a : label (b.L b.p)=(1,0) := by rw [b.first];rfl
  have c : label (b.L (2*b.p))=(1,1) := Prod.ext q2 r2
  have d : label (b.L (3*b.p))=(0,1) := Prod.ext q3 r3
  have s := sm b.p (2*b.p) (3*b.p) i (by rw [a];decide) (by rw [c];decide)
    (by rw [d];decide) h (by rw [a,c];decide) (by rw [a,d];decide) (by rw [c,d];decide)
  rw [a,c,d] at s
  simp only [label,Prod.mk.injEq] at s
  unfold digit
  omega

theorem Four.impossible {b : Book t} (p : Four b) (sm : Small b) : False := by
  obtain ⟨⟨q2,r2⟩,⟨q3,r3⟩,r4,q4⟩ := p
  have a : label (b.L b.p)=(1,0) := by rw [b.first];rfl
  have c : label (b.L (2*b.p))=(1,1) := Prod.ext q2 r2
  have d : label (b.L (3*b.p))=(-1,1) := Prod.ext q3 r3
  have h : label (b.L (4*b.p))≠(0,0) := by
    intro z
    have x : (b.L (4*b.p)).q=0 := congrArg Prod.fst z
    omega
  have s := sm b.p (2*b.p) (3*b.p) (4*b.p) (by rw [a];decide) (by rw [c];decide)
    (by rw [d];decide) h (by rw [a,c];decide) (by rw [a,d];decide) (by rw [c,d];decide)
  rw [a,c,d] at s
  simp only [label,Prod.mk.injEq] at s
  omega

theorem Book.wide (b : Book t) (bd : Band t) (stop : HalfStop b) (sm : Small b)
    (bad : ∃ i, ¬digit (b.L i).q) : ∃ i, ¬digit (b.L i).r := by
  by_contra h
  have rb : RBits b := fun i => by
    by_contra ne
    exact h ⟨i,ne⟩
  obtain ⟨i,ne⟩ := bad
  rcases b.binary_rows bd rb stop with p|p
  · exact ne (p.bits sm i)
  · exact p.impossible sm

end Green28R40
