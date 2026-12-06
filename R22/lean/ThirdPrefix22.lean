import SingleResults21
import ZeroTrace21

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21
namespace Green28R22

theorem third_expansion (m P D : ℤ[X]) (k t : ℕ) (mon : m.coeff (k+4)=1) :
    mix m P (-X^t) (k+4)*D=
      P^(k+4)*D+C (-m.coeff (k+3))*X^t*(P^(k+3)*D)+
      C (m.coeff (k+2))*X^(2*t)*(P^(k+2)*D)+C (-m.coeff (k+1))*X^(3*t)*(P^(k+1)*D)+
      X^(4*t)*(mix m P (-X^t) k*D) := by
  simp only [mix,mon,C_1,one_mul,map_neg,show 2*t=t*2 by omega,
    show 3*t=t*3 by omega,show 4*t=t*4 by omega,pow_mul]
  ring

theorem third_row (m P D : ℤ[X]) (k t j : ℕ) (mon : m.coeff (k+4)=1) (lo : j<4*t) :
    (mix m P (-X^t) (k+4)*D).coeff j=(P^(k+4)*D).coeff j+
      (-m.coeff (k+3))*shifted (P^(k+3)*D) t j+
      m.coeff (k+2)*shifted (P^(k+2)*D) (2*t) j+
      (-m.coeff (k+1))*shifted (P^(k+1)*D) (3*t) j := by
  rw [third_expansion m P D k t mon]
  simp only [coeff_add,mul_assoc,coeff_C_mul]
  simp [shifted,coeff_X_pow_mul',not_le_of_gt lo,mul_assoc]

end Green28R22
