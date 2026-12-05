import IntegerMasks

noncomputable section
open Finset Polynomial Green28
namespace Green28R17

private theorem norm_elimination {P Q R S Z F : ZPoly}
    (low : P*(Q+R)+Z*(Q+S)=F) (high : P*(Q+S)+Z*(R-S)=F) :
    Z*F=(P^2-P*Z-Z^2)*(S-R) := by
  have e : (P-Z)*(S-R)=Z*(Q+S) := by
    calc
      _= (P*(Q+S)+Z*(R-S))-(P*(Q+R)+Z*(Q+S))+Z*(Q+S) := by ring
      _=_ := by rw [low,high];ring
  calc
    _=Z*(P*(Q+S)+Z*(R-S)) := by rw [high]
    _=P*(Z*(Q+S))-Z^2*(S-R) := by ring
    _=P*((P-Z)*(S-R))-Z^2*(S-R) := by rw [e]
    _=_ := by ring

theorem Single.golden_norm {A B : Poly} {t : Nat} (H : Single A B t)
    (card : (weightValues B).card=2) :
    let P:=intMask (units A)
    let R:=intMask (atWeight B (A.coeff t))
    let S:=intMask (atWeight B (1-A.coeff t))
    (X:ZPoly)^t*intMask (A*B).support=(P^2-P*X^t-(X^t)^2)*(S-R) :=
  norm_elimination (H.integer_masks card).1 (H.integer_masks card).2

private theorem eval_intMask (S : Finset Nat) : (intMask S).eval 1=(S.card:ℤ) := by
  simp [intMask,Polynomial.eval_finset_sum]

/-- The number of product terms is an integer multiple of h²−h−1 when the cofactor has two fractional values. -/
theorem Single.golden_support_multiple {A B : Poly} {t : Nat} (H : Single A B t)
    (card : (weightValues B).card=2) :
    ((units A).card:ℤ)^2-(units A).card-1 ∣ ((A*B).support.card:ℤ) := by
  have e:=congrArg (fun p : ZPoly=>p.eval 1) (H.golden_norm card)
  change ((X^t*intMask (A*B).support:ZPoly).eval 1)=_ at e
  simp only [eval_mul,eval_pow,eval_X,one_pow,one_mul,mul_one,eval_sub,eval_intMask] at e
  exact ⟨_,e⟩

end Green28R17
