import Bridge105

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}

def dev (s : ℕ) (U V : ZP) := V-X^s*U
def err (s : ℕ) (U V : ZP) := X^s*dev s U V
def read (n k : ℕ) (P : ZP) := (X^k*P).coeff n
theorem read_at (P : ZP) (h : k≤n) : read n k P=P.coeff (n-k) := by
  unfold read
  rw [show n=(n-k)+k by omega, mul_comm,coeff_mul_X_pow,Nat.add_sub_cancel]
theorem read_lt (P : ZP) (h : n<k) : read n k P=0 := by
  unfold read
  rw [mul_comm,coeff_mul_X_pow',if_neg (by omega)]
theorem lowX (s : ℕ) : Low s (X^s : ZP) := by
  intro i hi
  rw [coeff_X_pow,if_neg (by omega)]
theorem lows (h : Low i (err s U V)) : Low (i-s) (dev s U V) := by
  intro k hk
  have e := h (k+s) (by omega)
  rw [err,mul_comm,coeff_mul_X_pow] at e
  exact e
theorem errLow (h : Low s V) (u : U.coeff 0=1) (v : V.coeff s=1) :
    Low (s+s+1) (err s U V) := by
  rw [add_assoc]
  exact (lowX s).prod ((h.minus ((lowX s).right U)).ext (by
    rw [coeff_sub,v, (lowX s).head,coeff_X_pow,if_pos rfl,u,one_mul,sub_self]))

def ans (s : ℕ) (U R W A : ZP) :=
  U*A + X^(2*s)*(U*A)+X^(3*s)*(U*A) +
    C 2*(err s R W*A)+C 3*(X^s*(err s R W*A))+ C 3*((R-U)*A)

set_option maxHeartbeats 700000 in
theorem approx (id : H*U^2=norm R W*A) (u : U.coeff 0=1)
    (d : Low j (dev s R W)) (e : Low k (R-U)) (lw : Low s W)
    (jk : j≤s+k) (dd : n<j+j) (ee : n<k+k) (es : n<k+2*s) :
    Low (n+1) (H-ans s U R W A) := by
  let Xs : ZP := X^s
  let D := dev s U W
  have ld : Low j D := by
    rw [show D=dev s R W+X^s*(R-U) by dsimp [D,dev];ring]
    exact d.plus (((lowX s).prod e).mono jk)
  have h : (H-ans s U R W A)*U^2 =
     (D*D*(U+W+2*Xs*U)+(R-U)*(R-U)*(R+2*U)
     +(R-U)*(W*W)+(R-U)*X^(2*s)*(U^2*(2+3*Xs)))*A := by
    rw [sub_mul,id]
    simp only [ans,err,D,Xs,dev,norm,nm,
      show X^(2*s)=(X^s:ZP)^2 by rw [Nat.mul_comm,pow_mul],
      show X^(3*s)=(X^s:ZP)^3 by rw [Nat.mul_comm,pow_mul]]
    norm_num
    ring
  apply Low.strip _ (show (U^2).coeff 0=1 by rw [sq,coeff_mul_zero,u,one_mul])
  rw [h]
  have pe := (e.prod (lowX (2*s))).mono (show n+1≤_ by omega)
  have pw := (e.prod (lw.prod lw)).mono (show n+1≤_ by omega)
  exact (((((ld.prod ld).mono dd).right _).plus (((e.prod e).mono ee).right _)).plus pw).plus (pe.right _) |>.right _
end G105
