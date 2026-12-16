import Ternary29

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17 Green28R21 Green28R22 Green28R27
namespace Green28R29

variable {A B : Poly} {p : ℕ} (S : Single A B p)
include S

theorem starts (two : (units A).card=2) (k : ℕ)
    (early : (k-1)*p < 2*A.natDegree) :
    2*(units B).card+(fracs B).card+k ≤ (A*B).support.card := by
  let D:=(fracs B).image (A.natDegree+·)
  let I:=Ico 1 (k+1)
  let T:=I.image (·*p)
  have en:=S.ends
  have inT (j) (hj : j∈T) : j∈fracs B ∧ slot B A.natDegree j=0:=by
    obtain ⟨i,hi,rfl⟩:=mem_image.mp hj
    obtain ⟨one,lt⟩:=mem_Ico.mp hi
    have low:=(Nat.mul_le_mul_right p (show i-1≤k-1 by omega)).trans_lt early
    obtain ⟨a,_,_,_,f⟩:=two_columns S two i low
    exact ⟨f one,a⟩
  have dis : Disjoint D T:=by
    apply disjoint_left.mpr
    intro j hj h'
    obtain ⟨i,hi,rfl⟩:=mem_image.mp hj
    have z:=(inT _ h').2
    simp only [slot,if_pos (show A.natDegree≤A.natDegree+i by omega),
       show A.natDegree+i-A.natDegree=i by omega] at z
    exact (mem_fracs.mp hi).1 z
  have data (j) (hj : j∈D∪T) : j∈(A*B).support ∧ j∉unitsums A B:=by
    rcases mem_union.mp hj with d|t
    · obtain ⟨i,hi,rfl⟩:=mem_image.mp d
      exact off_unit S (mem_units.mpr S.ma.coeff_natDegree) hi
    simpa only [zero_add] using off_unit S (mem_units.mpr S.a0) (inT _ t).1
  obtain ⟨sub,c⟩:=counted_size S
  have low : 2*(units B).card≤(unitsums A B).card:=by
    rw [counted,two] at c
    have u:=card_union_le (unitsums A B) (B.support.image (p+·))
    have :=card_image_le (s:=B.support) (f:=(p+·))
    omega
  have full : unitsums A B ∪ (D∪T) ⊆ (A*B).support:=by
    intro i hi
    rcases mem_union.mp hi with a|b
    · exact sub (mem_union_left _ a)
    exact (data _ b).1
  have dj : Disjoint (unitsums A B) (D∪T):=disjoint_left.mpr (fun _ a b=>(data _ b).2 a)
  have ct : T.card=k:=by
    have inj : Function.Injective (·*p) :=fun _ _ eq=>Nat.eq_of_mul_eq_mul_right en.1 eq
    dsimp [T,I]
    rw [card_image_of_injective _ inj,Nat.card_Ico];omega
  have cd : D.card=(fracs B).card:=card_image_of_injective _ (fun _ _ eq=>Nat.add_left_cancel eq)
  have bound:=card_le_card full
  rw [card_union_of_disjoint dj,card_union_of_disjoint dis,ct,cd] at bound
  omega

theorem avoid_multiple (two : (units A).card=2) (k : ℕ)
    (early : (k-1)*p < 2*A.natDegree) : k*p≠A.natDegree := by
  intro e
  have h:=(two_columns S two k early).1
  simp [e,slot,S.b0] at h

theorem ternary_small (two : (units A).card=2) : A.coeff p<1/2 := by
  apply (two_positions S ?_).2.2
  intro i hi h
  have a:=mem_erase.mpr ⟨h,hi⟩
  rw [ternary_units S two,mem_singleton] at a
  exact a.ge

end Green28R29
