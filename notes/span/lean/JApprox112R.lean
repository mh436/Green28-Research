import JDouble112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

set_option maxHeartbeats 570000 in
theorem second_order (eq : Y*U^2=norm U V*A) (u : U.coeff 0=1)
    (gap : Low c (U-1)) (ld : Low k (dev p U V)) (hs : First p V)
    (bound : t<k+k+c) (cp : c≤p) :
    Y.coeff t=(U*A).coeff t+read t (2*p) (U*A)+read t (3*p) (U*A)+
      2*(err p U V*A).coeff t+3*read t p (err p U V*A)+
      (dev p U V*dev p U V*A).coeff t := by
  let D := dev p U V
  have h : (Y-ans p U U V A-D*D*A)*U^2 =
      D*D*(V+2*X^p*U-U*(U-1))*A := by
    rw [sub_mul,sub_mul,eq]
    simp only [ans,err,D,dev,norm,nm,
      show X^(2*p)=(X^p:ZP)^2 by rw [Nat.mul_comm,pow_mul],
      show X^(3*p)=(X^p:ZP)^3 by rw [Nat.mul_comm,pow_mul]]
    norm_num
    ring
  have small : Low c (V+2*X^p*U-U*(U-1)) := by
    rw [mul_comm (2:ZP),mul_comm U (U-1)]
    exact ((hs.low.plus (((lowX p).right 2).right U)).mono cp).minus (gap.right U)
  have z : Low (t+1) (Y-ans p U U V A-D*D*A) := by
    apply Low.strip _ (show (U^2).coeff 0=1 by rw [sq,coeff_mul_zero,u,one_mul])
    rw [h]
    exact ((((ld.prod ld).prod small).mono bound).right A)
  have w := z t (by omega)
  simp only [D,coeff_sub,ans,coeff_add,coeff_C_mul,sub_self,zero_mul,
    coeff_zero,mul_zero,add_zero] at w
  unfold G105.read
  omega
end G112Audit
#check G112Audit.second_order
#print axioms G112Audit.second_order
