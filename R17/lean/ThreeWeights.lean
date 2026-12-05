import IntegerMasks
import InteriorPartners
import DoubleContacts

noncomputable section
open Finset Polynomial Green28
namespace Green28R17

theorem mask_product_count (U S : Finset Nat) (n : Nat) :
    (intMask U*intMask S).coeff n=((fiber U S n).card:ℤ) := by
  classical
  calc
    _=∑ j∈S,(intMask U*X^j).coeff n := by
      rw [show intMask S=∑ j∈S,(X:ZPoly)^j from rfl,Finset.mul_sum,finset_sum_coeff]
    _=∑ j∈S,if j≤n ∧ n-j∈U then (1:ℤ) else 0 := by
      apply sum_congr rfl;intro j _
      by_cases h : j≤n <;> simp [coeff_mul_X_pow',mask_coeff,h]
    _=_ := sum_boole _ _

private def shiftedMark (S : Finset Nat) (t n : Nat) : ℤ :=
  if t≤n ∧ n-t∈S then 1 else 0

private theorem shifted_coeff (S : Finset Nat) (t n : Nat) :
    ((X:ZPoly)^t*intMask S).coeff n=shiftedMark S t n := by
  by_cases h : t≤n <;> simp [coeff_X_pow_mul',shiftedMark,mask_coeff,h]

/-- An actual one-fraction product needs at least three distinct fractional values on the other side. -/
theorem Single.at_least_three_values {A B : Poly} {t : Nat} (H : Single A B t) :
    3≤(weightValues B).card := by
  classical
  by_contra! few
  have two : (weightValues B).card=2 := by have :=H.distinct_count.1;omega
  let U:=units A
  let Q:=units B
  let R:=atWeight B (A.coeff t)
  let S:=atWeight B (1-A.coeff t)
  let K:=(A*B).support
  have eq:=H.integer_masks two
  have low (n:Nat) : ((fiber U Q n).card:ℤ)+(fiber U R n).card+
      (shiftedMark Q t n+shiftedMark S t n)=(if n∈K then 1 else 0) := by
    have e:=congrArg (fun f:ZPoly=>f.coeff n) eq.1
    simpa only [mul_add,coeff_add,mask_product_count,shifted_coeff,mask_coeff] using e
  have high (n:Nat) : ((fiber U Q n).card:ℤ)+(fiber U S n).card+
      (shiftedMark R t n-shiftedMark S t n)=(if n∈K then 1 else 0) := by
    have e:=congrArg (fun f:ZPoly=>f.coeff n) eq.2
    simpa only [mul_add,mul_sub,coeff_add,coeff_sub,mask_product_count,shifted_coeff,mask_coeff] using e
  have max2 (n) : (fiber U S n).card≤2 := by
    have e:=high n;unfold shiftedMark at e;split_ifs at e <;> omega
  have inside (n) (amount : 2≤(fiber U S n).card) : ∃ w∈S,t+w=n := by
    have occupied : t≤n ∧ n-t∈S := by
      by_contra outside
      have e:=high n;unfold shiftedMark at e;rw [if_neg outside] at e;split_ifs at e <;> omega
    exact ⟨_,occupied.2,by omega⟩
  have ne : A.coeff t≠1-A.coeff t := by intro e;apply H.two_values_not_half two;linarith only [e]
  have rows (s) (hs : s∈S) : (fiber U S (t+s)).card=2 := by
    have ns : s∉R := fun hr=>ne ((mem_filter.mp hr).2.symm.trans (mem_filter.mp hs).2)
    have a:=low (t+s);have b:=high (t+s)
    simp only [shiftedMark,Nat.le_add_right,Nat.add_sub_cancel_left,true_and,if_pos hs,if_neg ns] at a b
    split_ifs at a b <;> omega
  have first:=H.first_weight
  have ts : t∈S := mem_filter.mpr ⟨first.1,first.2.1⟩
  have deg:=double_contact_regular U S t max2 inside rows t ts
  obtain ⟨_,_,_,_,_,inactive⟩:=H.inactive_ends
  have empty : (S.filter (fun s=>t∈fiber U S (t+s)))=∅ := by
    apply eq_empty_iff_forall_not_mem.mpr
    intro s hit
    obtain ⟨hs,z⟩:=mem_filter.mp hit
    obtain ⟨_,a,ha,e⟩:=mem_fiber.mp z
    exact (inactive s (mem_filter.mp hs).1).1 (mem_fiber.mpr ⟨first.1,a,ha,e⟩)
  rw [empty,card_empty] at deg
  omega

end Green28R17
