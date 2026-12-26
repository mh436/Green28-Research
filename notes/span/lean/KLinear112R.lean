import HEnd112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem k_shift (f : Side U V U W) (ht : First q W) (gap : Low d (U-1))
    (st : Low (q+d) (W-X^q)) (lt : t<4*q+d) :
    (U*gain f).coeff t=(W^2*f.b.A).coeff t+(W*gain f).coeff t-read t (4*q) f.b.A := by
  have v := gain_id f
  unfold Side.K at v
  let R := W^2*f.b.A+W*gain f-U*gain f
  have eq : R*U*U=W^4*f.b.A := by
    dsimp only [R]
    linear_combination (W-U)*v
  have z : Low (4*q+d) (R-X^(4*q)*f.b.A) := by
    apply Low.strip _ f.raw.u
    apply Low.strip _ f.raw.u
    rw [sub_mul,sub_mul,eq]
    have z3 : Low (q+q+q) ((W+X^q)*(W^2+X^(2*q))) := by
      rw [sq,two_mul q,pow_add,show q+q+q=q+(q+q) by omega]
      exact (ht.low.plus (lowX q)).prod ((ht.low.prod ht.low).plus ((lowX q).prod (lowX q)))
    have z4 : Low (4*q+d) (W^4-X^(4*q)) := by
      have u0 := st.prod z3
      rw [show (W-X^q)*((W+X^q)*(W^2+X^(2*q)))=W^4-X^(4*q) by
            rw [show 4*q=q+q+(q+q) by omega, two_mul q,pow_add,pow_add];ring] at u0
      exact u0.mono (by omega)
    have x0 : Low d (1-U*U) := by
      rw [show 1-U*U=(U-1)*(-1-U) by ring]
      exact gap.right _
    rw [show W^4*f.b.A-X^(4*q)*f.b.A*U*U=
        (W^4-X^(4*q))*f.b.A+X^(4*q)*(1-U*U)*f.b.A by ring]
    exact (z4.right _).plus (((lowX (4*q)).prod x0).right _)
  have a := z t lt
  dsimp only [R] at a
  rw [coeff_sub,coeff_sub,coeff_add] at a
  unfold G105.read
  omega
end G112Audit
#check G112Audit.k_shift
#print axioms G112Audit.k_shift
