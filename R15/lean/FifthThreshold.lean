import ZeroWindow
import Final

noncomputable section
open Polynomial Green28 Green28R03 Green28R14
namespace Green28R15

/-- The touching blocks meet every input condition at k=5. The coefficient
    of the product at their shared endpoint is two. -/
theorem touching_five :
    let V := endpointBlock 5
    let F := V+X^5*V
    Binary V ∧ V.natDegree=5 ∧ V.coeff 0=1 ∧ Fair V ∧
    cut V (·≤5)=V ∧ down V 0=V ∧ Fair (cut V (·≤5)) ∧ Fair (down V 0) ∧
    F.coeff 5=2 ∧ ¬Binary F ∧ ¬Fair F := by
  let V := endpointBlock 5
  let F := V+X^5*V
  obtain ⟨(bits : Binary V),degree,unit⟩ := endpoint_data (by decide : 0<5)
  change V.natDegree=5 at degree
  have fv : Fair V := endpoint_fair (by decide : 0<5)
  have cutV : cut V (·≤5)=V := by
    ext i
    by_cases h : i≤5
    · simp [h]
    · simp [h,coeff_eq_zero_of_natDegree_lt (show V.natDegree<i by omega)]
  have downV : down V 0=V := by ext i; simp
  have at5 : F.coeff 5=2 := by norm_num [F,V,endpointBlock,coeff_X_pow_mul',coeff_X_pow,coeff_one]
  have bad : ¬Binary F := by
    intro h
    rcases h 5 with z | u <;> linarith
  refine ⟨bits,degree,unit,fv,cutV,downV,by rwa [cutV],by rwa [downV],at5,bad,?_⟩
  have prod : F=V*V := by change V+X^5*V=(1+X^5)*V; rw [add_mul,one_mul]
  have mv : V.Monic := (bits _).resolve_left (by rw [degree]; norm_num [V,endpointBlock,coeff_X_pow,coeff_one])
  have nn : Nonneg V := by intro i; rcases bits i with h|h <;> simp [h]
  have pos : Nonneg F := by
    intro i
    rw [prod,coeff_mul]
    exact Finset.sum_nonneg (fun uv _ => mul_nonneg (nn uv.1) (nn uv.2))
  have oneNN : Nonneg (1:Poly) := by intro i; by_cases h : i=0 <;> simp [coeff_one,h]
  intro fair
  exact bad (fair F 1 (by rw [prod]; exact mv.mul mv) monic_one pos oneNN (mul_one F)).1

/-- An explicit minimum-gap family member has a zero at the start of the high window. -/
theorem first_positive_example :
    let V := endpointBlock 7
    let F := V+X^8*V
    cut V (·≤6)=1 ∧ down V 1=(X:Poly)^6 ∧ (down V 1).coeff 0=0 ∧
    (∀ i, F.coeff i≠0 ↔ i=0 ∨ i=7 ∨ i=8 ∨ i=15) ∧ Fair F := by
  let V := endpointBlock 7
  let F := V+X^8*V
  have lo : cut V (·≤6)=1 := by
    ext i
    by_cases h : i≤6
    · simp [V,endpointBlock,h,coeff_X_pow,show i≠7 by omega]
    · simp [h,coeff_one,show i≠0 by omega]
  have hi : down V 1=(X:Poly)^6 := by
    ext i
    have up : i+1=7 ↔ i=6 := by omega
    simp [V,endpointBlock,coeff_one,coeff_X_pow,up]
  have poly : F=1+X^7+X^8+X^15 := by
    simp only [F,V,endpointBlock,mul_add,mul_one,← pow_add]
    ring
  obtain ⟨bits,degree,unit⟩ := endpoint_data (by decide : 0<7)
  have info := separated_data V V 7 7 8 (by decide) degree degree bits bits unit unit
  refine ⟨lo,hi,by rw [hi]; norm_num [coeff_X_pow],?_,
    Green28R06.fair_through_twenty_one F info.1 (by have deg := info.2.2.1; change F.natDegree=8+7 at deg; omega)⟩
  intro i
  change F.coeff i≠0 ↔ _
  rw [poly]
  simp only [coeff_add,coeff_one,coeff_X_pow]
  by_cases h0 : i=0 <;> by_cases h7 : i=7 <;> by_cases h8 : i=8 <;> by_cases h15 : i=15 <;>
    norm_num [h0,h7,h8,h15]

end Green28R15
