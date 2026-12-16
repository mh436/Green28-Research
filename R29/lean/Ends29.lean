import Fresh29

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17 Green28R21 Green28R22 Green28R27
namespace Green28R29

def SideCount (A B : Poly) (p n : ℕ) : Prop :=
  ∃ Z W : Finset ℕ,
    (∀z∈Z, 2*z<B.natDegree ∧ Fresh A B p z) ∧
    (∀i∈W, 2*i<B.natDegree ∧ (B.coeff i=A.coeff p ∨ B.coeff i=1-A.coeff p)) ∧
    n≤Z.card+W.card

theorem join_halves {D : ℕ} {L R : Finset ℕ} {P : ℕ→Prop}
    (lo : ∀i∈L,2*i<D ∧ P i) (hi : ∀i∈R,2*i<D ∧ P (D-i)) :
    ∃ M : Finset ℕ, M.card=L.card+R.card ∧ ∀i∈M,P i := by
  let f := fun i => D-i
  have inj : Set.InjOn f ↑R:=by
    intro i hi' j hj' h
    have :=(hi _ hi').1;have :=(hi _ hj').1;dsimp [f] at h;omega
  have sep : Disjoint L (R.image f):=by
    apply disjoint_left.mpr
    intro i h h'
    obtain ⟨j,hj,e⟩:=mem_image.mp h'
    have :=(lo _ h).1;have :=(hi _ hj).1;dsimp [f] at e;omega
  refine ⟨L ∪ R.image f,by rw [card_union_of_disjoint sep,card_image_iff.mpr inj],?_⟩
  intro i h
  rcases mem_union.mp h with h|h
  · exact (lo _ h).2
  obtain ⟨j,hj,rfl⟩:=mem_image.mp h
  exact (hi j hj).2

variable {A B : Poly} {p : ℕ} (S : Single A B p)
include S

/-- Count fresh sums separately from repeated weights. The two lists need
    not be disjoint from each other, only from their own reflected lists. -/
theorem joint_bound {n : ℕ} (low : SideCount A B p n)
    (high : SideCount A.reverse B.reverse (A.natDegree-p) n) :
    (weightValues B).card+((units A).card+1)*(units B).card+2*n≤(A*B).support.card+2 := by
  classical
  obtain ⟨Z,W,z,w,c⟩:=low
  obtain ⟨T,V,y,v,e⟩:=high
  rw [reverse_degree_eq S.b0] at y
  rw [reverse_degree_eq S.b0,Green28R25.reversed_weight S] at v
  obtain ⟨X,hx,ok⟩:=join_halves (R:=T) z (by
    intro i hi
    obtain ⟨a,b⟩:=y _ hi
    exact ⟨a,fresh_back S (by omega) b⟩)
  obtain ⟨M,hm,vals⟩:=join_halves (R:=V) w (by
    intro i hi
    obtain ⟨a,b⟩:=v _ hi
    rw [coeff_reverse,revAt_le (by omega)] at b
    exact ⟨a,b⟩)
  have sub : M⊆fracs B:=by
    intro i hi
    rw [mem_fracs]
    rcases vals _ hi with eq|eq
    · rw [eq];exact S.fraction
    rw [eq];have :=S.positive;have :=S.below;constructor <;> linarith
  have small : (M.image B.coeff).card ≤ 2:=by
    have sub' : M.image B.coeff ⊆ {A.coeff p,1-A.coeff p}:=by
      intro u hu
      obtain ⟨i,hi,rfl⟩:=mem_image.mp hu
      simpa only [mem_insert,mem_singleton] using vals i hi
    have lim:=card_insert_le (A.coeff p) ({1-A.coeff p} : Finset ℝ)
    rw [card_singleton] at lim
    exact (card_le_card sub').trans lim
  have rk:=repeats B M sub
  have b:=fresh_count S X ok
  rw [split_card B] at b
  rw [Nat.add_mul,one_mul]
  omega

theorem plain_side : SideCount A B p (units A).card := by
  have len:=(length_bounds S).1
  have en:=S.ends
  refine ⟨(units A).erase 0,{p},?_,?_,?_⟩
  · intro i hi
    obtain ⟨pos,iu⟩:=mem_erase.mp hi
    have :=le_natDegree_of_ne_zero (show A.coeff i≠0 from mem_units.mp iu ▸ one_ne_zero)
    exact ⟨by omega,fresh_unit S iu (Nat.pos_of_ne_zero pos)⟩
  · intro i hi
    rw [mem_singleton] at hi
    subst i;exact ⟨by omega,Or.inr S.first_weight.2.1⟩
  rw [card_singleton,card_erase_add_one (mem_units.mpr S.a0)]

theorem four_units (many : 4≤(units A).card) :
    (weightValues B).card+16≤(A*B).support.card := by
  have rev:=plain_side S.reflected
  rw [unit_reverse,card_map] at rev
  have sum:=joint_bound S (plain_side S) rev
  have :=Nat.mul_le_mul (show 5≤(units A).card+1 by omega) (two_B S)
  omega

end Green28R29
