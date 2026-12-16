import Middle29

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17 Green28R21 Green28R22 Green28R27
namespace Green28R29

variable {A B : Poly} {p : ℕ} (S : Single A B p)
include S

theorem middle_side (three : (units A).card=3) : SideCount A B p 5 := by
  obtain ⟨w,wp,wd,form,wu,least⟩:=middle_form S three
  have len:=(length_bounds S).2 three.le
  have en:=S.ends
  have hit:=(S.least_unit_contact wu (by omega) least).2
  rw [Nat.add_comm] at hit
  have z (i) (h : i∈({w,A.natDegree} : Finset ℕ)) : 2*i<B.natDegree ∧ Fresh A B p i:=by
    rw [mem_insert,mem_singleton] at h
    rcases h with rfl|rfl
    · exact ⟨by omega,fresh_unit S wu wp⟩
    exact ⟨by omega,fresh_unit S (mem_units.mpr S.ma.coeff_natDegree) (by omega)⟩
  have m (i) (h : i∈({p,p+w} : Finset ℕ)) :
      2*i<B.natDegree ∧ (B.coeff i=A.coeff p ∨ B.coeff i=1-A.coeff p):=by
    rw [mem_insert,mem_singleton] at h
    rcases h with rfl|rfl
    · exact ⟨by omega,Or.inr S.first_weight.2.1⟩
    exact ⟨by omega,Or.inl hit⟩
  rcases middle_bonus S wp wd form wu least with known|⟨j,jw,jd,lt,f⟩
  · refine ⟨{w,A.natDegree},{p+A.natDegree,p,p+w},z,?_,?_⟩
    · intro i hi
      rcases mem_insert.mp hi with rfl|h
      · exact ⟨by omega,Or.inl known⟩
      exact m _ h
    rw [card_insert_of_not_mem (by simp;omega),card_singleton,
      card_insert_of_not_mem (by simp;omega),card_insert_of_not_mem (by simp;omega),card_singleton]
  refine ⟨{j,w,A.natDegree},{p,p+w},?_,m,?_⟩
  · intro i hi
    rcases mem_insert.mp hi with rfl|h
    · exact ⟨by omega,f⟩
    exact z _ h
  rw [card_insert_of_not_mem (by simp;omega),card_insert_of_not_mem (by simp;omega),card_singleton,
      card_insert_of_not_mem (by simp;omega),card_singleton]

theorem three_units (three : (units A).card=3) :
    (weightValues B).card+16≤(A*B).support.card := by
  have t:=joint_bound S (middle_side S three) (middle_side S.reflected (by rwa [unit_reverse,card_map]))
  rw [three] at t
  have :=two_B S
  omega

end Green28R29
