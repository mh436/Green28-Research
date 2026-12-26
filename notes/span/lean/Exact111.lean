import Bound111
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G111
variable {U V W Y A : ZP} {p q n s : ℕ}

def delta (s : ℕ) (U V A : ZP) : ZP :=
  (V^2-X^(2*s))*A - C 2*(X^(2*s)*((U-1)*A))

set_option maxHeartbeats 850000 in
theorem exactSquare (id : Y*U^2=norm U V*A) (zero : U.coeff 0=1)
    (f : Low n (err s U V)) (base : Low s V)
    (gap : Low (p+1) (U-1)) (wide : Low (n-2*s) (U-1))
    (le : p≤s) (sn : 2*s<n) :
    Y.coeff (n+p)=(U*A).coeff (n+p)+read (n+p) (2*s) (U*A)+read (n+p) (3*s) (U*A)
       +3*read (n+p) s (err s U V*A)+(delta s U V A).coeff (n+p) := by
  let D := dev s U V
  let T := V-X^s
  have ld : Low (n-s) D := lows f
  have lt : Low (n-s) T := by
    rw [show T=D+X^s*(U-1) by dsimp [T,D,dev];ring]
    exact ld.plus (((lowX s).prod wide).mono (by omega))
  have dif : Low (n+p+1) (Y-ans s U U V A-T*T*A) := by
    apply Low.strip _ (show (U^2).coeff 0=1 by rw [sq,coeff_mul_zero,zero,one_mul])
    have z : (Y-ans s U U V A-T*T*A)*U^2 =
      (-(X^s*(U-1)*(D+T)*U) + D*D*(V+C 2*X^s*U)-T*T*(U-1)*U)*A := by
      rw [sub_mul,sub_mul,id]
      simp only [T,D,ans,dev,err,norm,nm,
          show X^(2*s)=(X^s:ZP)^2 by rw [Nat.mul_comm,pow_mul],
          show X^(3*s)=(X^s:ZP)^3 by rw [Nat.mul_comm,pow_mul]]
      norm_num
      ring
    rw [z]
    have a : Low (n+p+1) (X^s*(U-1)*(D+T)*U) :=
      ((((lowX s).prod gap).prod (ld.plus lt)).right U).mono (by omega)
    have neg : Low (n+p+1) (-(X^s*(U-1)*(D+T)*U)) := by
      intro k l
      rw [coeff_neg,a _ l,neg_zero]
    have lw := base.plus ((((lowX s).left (C (2:ℤ))).right U))
    exact ((neg.plus (((ld.prod ld).prod lw).mono (by omega))).minus
       ((((lt.prod lt).prod gap).right U).mono (by omega))).right _
  have eq : ans s U U V A+T*T*A =
      U*A+X^(2*s)*(U*A)+X^(3*s)*(U*A)+C 3*(X^s*(err s U V*A))+delta s U V A := by
    simp only [ans,delta,err,dev,T,show X^(2*s)=(X^s:ZP)^2 by rw [Nat.mul_comm,pow_mul]]
    norm_num
    ring
  have h := dif (n+p) (by omega)
  rw [sub_sub,eq,coeff_sub,sub_eq_zero] at h
  simpa only [coeff_add,coeff_C_mul] using h
end G111
