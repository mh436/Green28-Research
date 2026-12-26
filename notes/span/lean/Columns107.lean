import Real106
noncomputable section
open Polynomial Finset G103.Algebra G103.Poly G104
namespace G107
variable {a : ℝ} {U V F G L T E : ZP} {B : RP}

/-- Only the reduced pair is entered into the earlier Gram construction. -/
def reduced (ef : F=N L T*E) (dt : T.natDegree ≤ L.natDegree)
    (pal : reflect L.natDegree L=L) : Split L T F :=
  ⟨1,L,T,E,one_ne_zero,(one_mul _).symm,(one_mul _).symm,ef,by simp,dt,by
    ext i
    rw [coeff_reflect,natDegree_one]
    cases i with
    | zero => rw [revAt_zero]
    | succ n => rw [revAt_eq_self_of_lt (by omega)],pal⟩

theorem totals (s : Split L T F) (hu : Bits U) (hv : Bits V)
    (el : U=G*L) (et : V=G*T) (dt : T.natDegree ≤ L.natDegree)
    (hn : (((N U V).eval 1:ℤ):ℝ) ≠ 0) (p : Exp) (hp : p ∈ exps) :
    ∑ i ∈ range (s.width+1), s.entry i p =
       Split.mass U V F * mon U.support.card V.support.card p := by
  have mult : N U V * s.column p = F * mono U V (G*reflect L.natDegree T) 3 p := by
    rw [el,et]
    calc
      _ = G^3*(N L T*s.column p) := by unfold N;ring
      _ = G^3*(F*mono L T (reflect L.natDegree T) 3 p) := by rw [s.scaled hp];rfl
      _ = _ := by
        have e : G^(3-(p.1+p.2))*G^p.1*G^p.2=G^3 := by
          rw [←pow_add,←pow_add,Nat.add_assoc,Nat.sub_add_cancel (valid_deg hp)]
        rw [←e];simp only [mono,mul_pow];ring
  have h := congrArg (fun P : ZP => P.eval 1) mult
  have w : (G*reflect L.natDegree T).eval 1=V.eval 1 := by rw [et,eval_mul,eval_mul,eval_flip dt]
  dsimp only at h
  rw [eval_mul,eval_mul,mono,eval_mul,eval_mul,eval_pow,eval_pow,eval_pow,w,sum_bits hu,sum_bits hv] at h
  unfold Split.entry
  rw [←Int.cast_sum,sum_coeff (s.bounded hp),Split.mass,div_mul_eq_mul_div,eq_div_iff hn,mul_comm]
  unfold mon
  rw [pow_add,← mul_assoc ((_ : ℝ) ^ (3 - (p.1+p.2))) _ _]
  exact_mod_cast h
end G107
