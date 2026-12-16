import Tags35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

variable {A B U V : Poly} {p t h k : ℕ} {a : ℝ} {φ : Form}

/-- Indices are 1 through h, without the two endpoint units. -/
def levels (h : ℕ) := Icc 1 h

theorem levels_card (h : ℕ) : (levels h).card=h := by simp [levels,Nat.card_Icc]

theorem twoLists {α : Type} [DecidableEq α] {S : Finset α}
    (f g : ℕ → α) (I J : Finset ℕ)
    (left : ∀ i∈I, f i∈S) (right : ∀ i∈J, g i∈S)
    (fi : ∀ i∈I, ∀ j∈I, f i=f j → i=j)
    (gi : ∀ i∈J, ∀ j∈J, g i=g j → i=j)
    (dis : ∀ i∈I, ∀ j∈J, f i≠g j) : I.card+J.card ≤ S.card := by
  have di : Disjoint (I.image f) (J.image g) := by
    apply disjoint_left.mpr
    intro x hx hy
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
    obtain ⟨j,hj,e⟩ := mem_image.mp hy
    exact dis i hi j hj e.symm
  have sub : I.image f ∪ J.image g ⊆ S := union_subset
    (image_subset_iff.mpr left) (image_subset_iff.mpr right)
  have eq := card_le_card sub
  rw [card_union_of_disjoint di,
    card_image_of_injOn (show Set.InjOn f ↑I from fun i hi j hj e => fi i hi j hj e),
    card_image_of_injOn (show Set.InjOn g ↑J from fun i hi j hj e => gi i hi j hj e)] at eq
  exact eq

theorem moreValues (H : Normalized A B) (top : Top a h φ)
    (f g : ℕ → ℕ) (c : ℕ → ℝ) (J : Finset ℕ)
    (ltag : ∀ i∈levels h, Tag a h φ i (B.coeff (f i)) ((-1:ℝ)^i))
    (rtag : ∀ i∈J, Tag a h φ i (B.coeff (g i)) (c i))
    (diff : ∀ i∈J, (-1:ℝ)^i ≠ c i) :
    h+J.card ≤ (strictValues B).card := by
  have total := twoLists (fun i => B.coeff (f i)) (fun j => B.coeff (g j))
    (levels h) J (fun _ hi => (ltag _ hi).value H top) (fun _ hj => (rtag _ hj).value H top)
    (fun _ hi _ hj e => ((ltag _ hi).equal (ltag _ hj) e).1)
    (fun _ hi _ hj e => ((rtag _ hi).equal (rtag _ hj) e).1)
    (by
      intro i hi j hj e
      obtain ⟨rfl,eq⟩ := (ltag _ hi).equal (rtag _ hj) e
      exact diff i hj eq)
  rwa [levels_card] at total

def gain (h : ℕ) (v : ℝ) : Finset ℕ := (levels h).filter fun k => v^k≠1

theorem columnCount (H : Normalized A B) (L : Ends A U V p t)
    (top : Top (A.coeff p) h φ) :
    h + (gain h V.leadingCoeff).card ≤ (strictValues B).card := by
  apply moreValues H top (fun i=>i*p) (fun i=>B.natDegree-i*t) (fun i=>(-V.leadingCoeff)^i)
  · intro i hi
    exact leftTag H L top (mem_Icc.mp hi).1 (mem_Icc.mp hi).2
  · intro i hi
    have e := mem_Icc.mp (mem_filter.mp hi).1
    exact rightTag H L top e.1 e.2
  intro i hi e
  apply (mem_filter.mp hi).2
  rw [←neg_one_mul V.leadingCoeff,mul_pow] at e
  exact mul_left_cancel₀ (pow_ne_zero i (neg_ne_zero.mpr one_ne_zero)) (by rw [←e,mul_one])

theorem positionCount (H : Normalized A B) (L : Ends A U V p t)
    (top : Top (A.coeff p) h φ) (sep : h*(p+t)<B.natDegree) :
    2*h ≤ (strictPositions B).card := by
  rw [mul_add] at sep
  have l (k) (hk : k∈levels h) := leftTag H L top (k:=k) (mem_Icc.mp hk).1 (mem_Icc.mp hk).2
  have r (k) (hk : k∈levels h) := rightTag H L top (k:=k) (mem_Icc.mp hk).1 (mem_Icc.mp hk).2
  have total := twoLists (fun i=>i*p) (fun i=>B.natDegree-i*t) (levels h) (levels h)
    (fun _ hi => (l _ hi).member H top) (fun _ hj => (r _ hj).member H top)
    (fun _ hi _ hj e => ((l _ hi).equal (l _ hj) (congrArg B.coeff e)).1)
    (fun _ hi _ hj e => ((r _ hi).equal (r _ hj) (congrArg B.coeff e)).1)
    (by
      intro i hi j hj
      have a1 := Nat.mul_le_mul_right p (mem_Icc.mp hi).2
      have a2 := Nat.mul_le_mul_right t (mem_Icc.mp hj).2
      change i*p ≠ B.natDegree-j*t
      omega)
  rw [levels_card,←two_mul] at total
  exact total

end Green28R35
