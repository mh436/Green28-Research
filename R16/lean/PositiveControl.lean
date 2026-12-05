import GridControls
import CrossingFamily

noncomputable section
open Polynomial Green28 Green28R13.Examples

namespace Green28R16

private theorem support_set (S : Finset Nat) : (ofSet S).support=S := by
  ext i
  rw [mem_support_iff,ofSet_occupied]

private theorem binary_set (S : Finset Nat) : Binary (ofSet S) := by
  intro i
  rw [ofSet_coeff]
  split_ifs <;> simp

theorem direct_sum_product (S T : Finset Nat) (h : Set.InjOn (fun p : Nat×Nat=>p.1+p.2)
    (S ×ˢ T : Finset (Nat×Nat))) : ofSet S*ofSet T=ofSet ((S ×ˢ T).image (fun p=>p.1+p.2)) := by
  classical
  unfold ofSet
  rw [Finset.sum_image h,Finset.sum_product]
  simp only [Finset.sum_mul,Finset.mul_sum,pow_add]
  rw [Finset.sum_comm]

/-- This actual polynomial has sixteen occupied powers at every scale and after any shift. -/
theorem shifted_binary_example (M t : Nat) (hm : 7≤M) :
    let A := ofSet {0,1,4,6}
    let B := ofSet {0,M,2*M+1,3*M+4}
    let P := (X:Poly)^t*(A*B)
    Binary P ∧ P.support.card=16 ∧ P.natDegree=t+3*M+10 ∧ (0<t → P.coeff 0=0) := by
  classical
  let S : Finset Nat := {0,1,4,6}
  let T : Finset Nat := {0,M,2*M+1,3*M+4}
  let D := (S ×ˢ T).image (fun z=>z.1+z.2)
  have hs : D.card=16 := by simpa only [Nat.zero_add,D,S,T] using four_by_four_control M 0 hm
  have card : (S ×ˢ T).card=16 := by
    have h0 : 0≠M := by omega
    have h1 : 0≠2*M+1 := by omega
    have h2 : 0≠3*M+4 := by omega
    have h3 : M≠2*M+1 := by omega
    have h4 : M≠3*M+4 := by omega
    have h5 : 2*M+1≠3*M+4 := by omega
    simp [Finset.card_product,S,T,h0,h1,h2,h3,h4,h5]
  have eq : ofSet S*ofSet T=ofSet D := direct_sum_product S T (Finset.card_image_iff.mp (hs.trans card.symm))
  change Binary ((X:Poly)^t*(ofSet S*ofSet T)) ∧ _
  rw [eq]
  have bits := Green28R06.shifted_binary (P:=(X:Poly)^t*ofSet D) rfl (binary_set D)
  have points := support_shift (ofSet D) t
  rw [support_set] at points
  have top : t+3*M+10∈((X:Poly)^t*ofSet D).support := by
    rw [points]
    refine Finset.mem_image.mpr ⟨6+(3*M+4),?_,by omega⟩
    exact Finset.mem_image.mpr ⟨(6,3*M+4),Finset.mem_product.mpr ⟨by simp [S],by simp [T]⟩,rfl⟩
  have deg : ((X:Poly)^t*ofSet D).natDegree=t+3*M+10 := by
    apply natDegree_eq_of_le_of_coeff_ne_zero _ (mem_support_iff.mp top)
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro n hn
    by_contra ne
    have mem := mem_support_iff.mpr ne
    rw [points] at mem
    obtain ⟨u,hu,eqt⟩ := Finset.mem_image.mp mem
    obtain ⟨⟨i,j⟩,h,he⟩ := Finset.mem_image.mp hu
    obtain ⟨a,b⟩ := Finset.mem_product.mp h
    simp only [S,T,Finset.mem_insert,Finset.mem_singleton] at a b
    change i+j=u at he
    omega
  refine ⟨bits,?_,deg,?_⟩
  · rw [card_support_shift,support_set,hs]
  · intro ht
    rw [coeff_X_pow_mul',if_neg (by omega)]
end Green28R16
