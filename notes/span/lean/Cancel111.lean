import Bound111
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G111
variable {U V W : ZP} {p q n d i j S : ℕ}

theorem emit (a : Four V p i j S) (v : Bits V) (l : 0<i) (m : i<j) (r : j<S) :
    V=X^p+X^(p+i)+X^(p+j)+X^(p+S) := by
  ext t
  have h := a t
  have z := v t
  simp only [coeff_add,coeff_X_pow]
  split_ifs <;> omega

def six (i j d : ℕ) : ZP :=
   X^d+X^(d+2*(j-i))+X^(d+2*j) - (X^i+X^(i+2*(j-i))+X^(i+2*(j-i+d)))

set_option maxHeartbeats 800000 in
theorem cancel (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hi : n=2*p+i) :
    W^2-X^(2*q)-(V^2-X^(2*p))=X^n*six i j d := by
  have o := x.pos
  have di := x.di
  have ij := x.ij
  have sd := x.endpt
  have atn := x.at_n
  rw [emit x.form b.f.raw.hv (by omega) ij (by omega),
      emit (x.back b) b.h.raw.hv o (by omega) (by omega)]
  let l := j-i
  have w : S-i=d+l := by dsimp only [l];omega
  have span : S=d+(i+l) := by omega
  have de : j=i+l := by omega
  unfold six
  rw [w,span,show j-i=l by rfl,de]
  simp only [two_mul,pow_add]
  have eq : (X^p:ZP)*X^p*X^i=X^n := by rw [←pow_add,←pow_add,show p+p+i=n by omega]
  have eq2 : (X^q:ZP)*X^q*X^d=X^n := by rw [←pow_add,←pow_add,show q+q+d=n by omega]
  let L : ZP := X^l
  let I : ZP := X^i
  let D : ZP := X^d
  let P : ZP := X^p
  let Q : ZP := X^q
  have z : (Q + Q*D + Q*(D*L) + Q*(D*(I*L)))^2-Q*Q-
        ((P+P*I+P*(I*L)+P*(D*(I*L)))^2-P*P) =
        Q*Q*D*(2*(1+L+I*L)+D*(1+L+I*L)^2) -
        P*P*I*(2*(1+L+D*L)+I*(1+L+D*L)^2) := by ring
  change P*P*I=X^n at eq
  change Q*Q*D=X^n at eq2
  rw [eq,eq2] at z
  rw [z]
  dsimp only [I,L,D]
  ring
end G111
