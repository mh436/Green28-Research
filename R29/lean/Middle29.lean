import Ends29

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17 Green28R21 Green28R22 Green28R27
namespace Green28R29

variable {A B : Poly} {p : ℕ} (S : Single A B p)
include S

theorem middle_form (three : (units A).card=3) :
    ∃ w, 0<w ∧ w<A.natDegree ∧ (units A).erase 0={w,A.natDegree} ∧
      w∈units A ∧ ∀i∈units A,i≠0 → w≤i := by
  have en:=S.ends
  have u0:=mem_units.mpr S.a0
  have ud:=mem_units.mpr S.ma.coeff_natDegree
  have d : A.natDegree∈(units A).erase 0:=mem_erase.mpr ⟨by omega,ud⟩
  have c:=card_erase_add_one u0
  have k:=card_erase_add_one d
  obtain ⟨w,hw⟩:=card_eq_one.mp (show (((units A).erase 0).erase A.natDegree).card=1 by omega)
  obtain ⟨ne,w0⟩:=mem_erase.mp (show w∈((units A).erase 0).erase A.natDegree by simp [hw])
  obtain ⟨nz,wu⟩:=mem_erase.mp w0
  have le:=le_natDegree_of_ne_zero (show A.coeff w≠0 from mem_units.mp wu ▸ one_ne_zero)
  have eq : (units A).erase 0={w,A.natDegree}:=by
    have e:=insert_erase d
    rw [hw] at e
    rw [←e];ext i;simp only [mem_insert,mem_singleton];exact or_comm
  refine ⟨w,by omega,by omega,eq,wu,?_⟩
  intro i hi iz
  have h:=mem_erase.mpr ⟨iz,hi⟩
  rw [eq,mem_insert,mem_singleton] at h;omega

theorem middle_row {w : ℕ} (wp : 0<w) (wd : w<A.natDegree)
    (form : (units A).erase 0={w,A.natDegree}) :
    B.coeff (p+A.natDegree)+B.coeff (p+(A.natDegree-w))=A.coeff p := by
  have du:=mem_units.mpr S.ma.coeff_natDegree
  have zero:=(fresh_unit S du (by omega)).1
  have hit:=nonzero_sum A B S.ha S.hb (i:=A.natDegree) (j:=p)
    (S.ma.coeff_natDegree ▸ one_ne_zero) (mem_fracs.mp S.first_weight.1).1
  rw [Nat.add_comm] at hit
  have row:=triangular_row S (p+A.natDegree)
  rw [form,sum_insert (by simp;omega),sum_singleton,(S.bits _).resolve_left hit] at row
  simp only [slot,if_pos (show p≤p+A.natDegree by omega),if_pos (show w≤p+A.natDegree by omega),
    if_pos (show A.natDegree≤p+A.natDegree by omega),show p+A.natDegree-w=p+(A.natDegree-w) by omega,
    show p+A.natDegree-p=A.natDegree by omega,show p+A.natDegree-A.natDegree=p by omega,
    zero,S.first_weight.2.1] at row
  linarith

/-- At the row p+d, either the rightmost unit reproduces u or a new
    product position is available. In the centred case use the row 2p. -/
theorem middle_bonus {w : ℕ} (wp : 0<w) (wd : w<A.natDegree)
    (form : (units A).erase 0={w,A.natDegree}) (wu : w∈units A)
    (least : ∀i∈units A,i≠0 → w≤i) :
    B.coeff (p+A.natDegree)=A.coeff p ∨
    ∃ z, z≠w ∧ z≠A.natDegree ∧ z<2*A.natDegree ∧ Fresh A B p z := by
  have en:=S.ends
  have row:=middle_row S wp wd form
  have u0:=S.positive;have u1:=S.below
  by_cases same : A.natDegree-w=w
  · have copy:=(S.least_unit_contact wu (by omega) least).2
    rw [same,Nat.add_comm p w,copy] at row
    have near:=(near_double S wu (by omega) least (by omega)).1
    have jf : 2*p∈fracs B:=by
      rw [mem_fracs,near]
      have pos:=mul_pos u0 (sub_pos.mpr u1)
      constructor <;> nlinarith [sq_nonneg (A.coeff p)]
    exact Or.inr ⟨p+A.natDegree,by omega,by omega,by omega,by linarith,
      A.natDegree,mem_units.mpr S.ma.coeff_natDegree,2*p,jf,by omega⟩
  by_cases zero : B.coeff (p+(A.natDegree-w))=0
  · exact Or.inl (by linarith)
  have hole : B.coeff (A.natDegree-w)=0:=by
    by_contra nz
    have :=unit_pair_unique A B S.ha S.hb S.bits A.natDegree 0 w (A.natDegree-w)
      S.ma.coeff_natDegree S.b0 (mem_units.mp wu ▸ one_ne_zero) nz (by omega)
    omega
  have jf : p+(A.natDegree-w)∈fracs B:=by
    rw [mem_fracs]
    exact ⟨zero,by linarith [S.hb (p+A.natDegree)]⟩
  exact Or.inr ⟨A.natDegree-w,same,by omega,by omega,hole,0,mem_units.mpr S.a0,
    p+(A.natDegree-w),jf,by omega⟩

end Green28R29
