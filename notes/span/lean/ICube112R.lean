import IFrame112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

set_option maxHeartbeats 680000 in
theorem cube_seven (four : Four V p i j S) (bit : Bits V)
    (ip : 0<i) (ij : i<j) (js : j<S) (ej : t<j+j)
    (es : t<i+S) (ei : t<2*i+j) (A : ZP) :
    (V^3*A).coeff (3*p+t) =
    A.coeff t+3*read t i A+3*read t j A+3*read t S A+
      3*read t (2*i) A+6*read t (i+j) A+read t (3*i) A := by
  let I : ZP := X^i
  let E : ZP := X^j+X^S
  let R : ZP := 1+I+E
  have vl : V=X^p*R := by
    rw [emit four bit ip ij js]
    simp only [R,I,E,pow_add];ring
  have el : Low j E := (lowX j).plus ((lowX S).mono js.le)
  have il : Low i I := lowX i
  have off : Low (t+1) (R^3-(1+C 3*I+C 3*X^j+C 3*X^S+C 3*X^(2*i)+
      C 6*X^(i+j)+X^(3*i))) := by
    rw [show R^3-(1+C 3*I+C 3*X^j+C 3*X^S+C 3*X^(2*i)+
      C 6*X^(i+j)+X^(3*i))=
      E*E*(3+3*I+E)+I*X^S*6+I*I*E*3 by
        dsimp only [R,I,E]
        simp only [show 3*i=i+i+i by omega,two_mul,pow_add]
        norm_num;ring]
    exact (((el.prod el).right _).mono ej |>.plus (((il.prod (lowX S)).right 6).mono es)).plus
      ((((il.prod il).prod el).right 3).mono (by omega))
  have z := (off.right A) t (by omega)
  rw [vl,mul_pow,←pow_mul,mul_assoc,mul_comm (X^(p*3)),
    show 3*p+t=t+p*3 by omega,coeff_mul_X_pow]
  simpa only [sub_mul,coeff_sub,sub_eq_zero,I,add_mul,coeff_add,one_mul,mul_assoc (C _),
    coeff_C_mul,G105.read] using z

theorem at_cubic (f : Side U V U W) (hs : First p V) (ht : First q W)
    (gap : Low c (U-1)) (lt : t<3*p+c) (le : t<3*q+c) :
    (U*(f.F-f.H)).coeff t=((V^2-W^2)*f.b.A).coeff t+
       (V^3*f.b.A).coeff t-(W^3*f.b.A).coeff t := by
  let Z := U*(f.F-f.H)-(V^2-W^2)*f.b.A-(V^3-W^3)*f.b.A
  have lhs := charge_eq f
  have rhs := gain_id f
  have h : Z*U=(1-U)*(V^3-W^3)*f.b.A := by
    dsimp only [Z]
    unfold eqpay at lhs
    unfold gain at rhs
    unfold Side.K at lhs rhs
    linear_combination lhs - rhs
  have x : Low (3*p) (V^3) := by
    rw [show V^3=V*V*V by ring,show 3*p=p+p+p by omega]
    exact (hs.low.prod hs.low).prod hs.low
  have y0 : Low (3*q) (W^3) := by
    rw [show W^3=W*W*W by ring,show 3*q=q+q+q by omega]
    exact (ht.low.prod ht.low).prod ht.low
  have z : Low (t+1) Z := by
    apply Low.strip _ f.raw.u
    rw [h,mul_sub]
    have m := G105.gap gap
    exact ((((m.prod x).mono (show t+1≤_ by omega)).minus
      ((m.prod y0).mono (by omega))).right _)
  have fin := z t (by omega)
  dsimp only [Z] at fin
  rw [sub_mul (V^3),coeff_sub,coeff_sub,coeff_sub] at fin
  omega
end G112Audit
#check G112Audit.cube_seven
#print axioms G112Audit.cube_seven
#check G112Audit.at_cubic
#print axioms G112Audit.at_cubic
