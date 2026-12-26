import LateBase112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
theorem upper_cube (b : Bridge U V U W) (h : LateCase b p q n d i j S)
    {l : ℕ} (jl : j=i+l) (ts : t≤S) :
    (W^3*b.f.b.A).coeff (3*p+t)=read (3*p+t) (3*q) b.f.b.A+
      3*read (3*p+t) (3*q+d) b.f.b.A+3*read (3*p+t) (3*q+2*d) b.f.b.A+
        read (3*p+t) (3*q+3*d) b.f.b.A+3*read (3*p+t) (3*q+d+l) b.f.b.A := by
  have sd := h.data.endpt
  have nd := h.data.at_n
  have ni := h.align
  have pq := h.data.cut.st
  have dp := h.data.pos
  have di := h.data.di
  have ij := h.data.ij
  let T : ZP := X^q
  let P : ZP := X^(q+d)
  let J : ZP := X^(q+d+l)
  let E : ZP := J+X^(q+S)
  let Q : ZP := C (6:ℤ)*T*P+C (3:ℤ)*P*P+C (3:ℤ)*(T+P)*E+E*E
  have lt : Low q T := lowX q
  have lp : Low (q+d) P := lowX _
  have le : Low (q+d+l) E := (lowX _).plus ((lowX _).mono (by omega))
  have lq : Low (2*q+d) Q :=
    (((((lt.left (C (6:ℤ))).prod lp).mono (by omega)).plus
        (((lp.left (C (3:ℤ))).prod lp).mono (by omega))).plus
      ((((lt.plus (lp.mono (by omega))).left (C (3:ℤ))).prod le).mono (by omega))).plus
       ((le.prod le).mono (by omega))
  have w : W=T+P+E := by
    rw [emit (h.data.back b) b.h.raw.hv dp (by omega) (by omega),
        show q+(S-i)=q+d+l by omega,add_assoc (X^q+X^(q+d))]
  have z : Low (3*p+t+1) (W^3-
      (X^(3*q)+C (3:ℤ)*X^(3*q+d)+C (3:ℤ)*X^(3*q+2*d)+X^(3*q+3*d)+
        C (3:ℤ)*X^(3*q+d+l))) := by
    rw [w,show (T+P+E)^3 -
        (X^(3*q)+C (3:ℤ)*X^(3*q+d)+C (3:ℤ)*X^(3*q+2*d)+X^(3*q+3*d)+
        C (3:ℤ)*X^(3*q+d+l)) = Q*E+C (3:ℤ)*T*T*X^(q+S) by
        dsimp only [Q,E,J,T,P]
        simp only [show 3*q=q+q+q by omega,show 3*d=d+d+d by omega,two_mul,pow_add]
        norm_num
        ring]
    exact ((lq.prod le).mono (by omega)).plus
      (((((lt.left (C (3:ℤ))).prod lt).prod (lowX (q+S)))).mono (by omega))
  have v := (z.right b.f.b.A) (3*p+t) (by omega)
  simpa only [sub_mul,coeff_sub,sub_eq_zero,G105.read,add_mul,coeff_add,
    mul_assoc (C _),coeff_C_mul] using v
end G112Audit
#check G112Audit.upper_cube
#print axioms G112Audit.upper_cube
