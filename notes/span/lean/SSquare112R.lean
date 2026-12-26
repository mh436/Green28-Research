import SZero112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem s_square_base (d l S t : ℕ) (A : ZP)
    (endp : d+l<S)
    (nn : ∀ j, 2*d+j≤t ∨ d+l+j≤t → 0≤A.coeff j) :
    A.coeff t+2*read t d A ≤ ((1+(X^d+X^(d+l)+X^S))^2*A).coeff t := by
  let Z := X^d+X^(d+l)+(X^S:ZP)
  let P := X^(d+l)+(X^S:ZP)
  have pos (k : ℕ) : 0≤Z.coeff k := by
    dsimp only [Z]
    simp only [coeff_add,coeff_X_pow]
    split_ifs <;> omega
  have pos1 (k : ℕ) : 0≤P.coeff k := by
    dsimp only [P]
    simp only [coeff_add,coeff_X_pow]
    split_ifs <;> omega
  have pos2 (k : ℕ) : 0≤(Z^2).coeff k := by
    rw [sq]
    exact nonneg_prod pos (fun _ _ => pos _)
  have lo : Low (d+l) P := (lowX (d+l)).plus ((lowX S).mono endp.le)
  have lz : Low d Z := by
    rw [show Z=X^d+P by dsimp only [P,Z];ring]
    exact (lowX d).plus (lo.mono (by omega))
  have z2 : Low (2*d) (Z^2) := by rw [two_mul,sq];exact lz.prod lz
  have nn1 := mul_nn_early pos1 lo (n:=t) (Q:=A) (fun j j0 => nn j (.inr j0))
  have nn2 := mul_nn_early pos2 z2 (n:=t) (Q:=A) (fun j j0 => nn j (.inl j0))
  change _ ≤ ((1+Z)^2*A).coeff t
  rw [show (1+Z)^2=1+C (2:ℤ)*X^d+C (2:ℤ)*P+Z^2 by dsimp only [P,Z];norm_num;ring]
  simp only [add_mul,one_mul,coeff_add,mul_assoc (C _),coeff_C_mul,G105.read]
  omega

theorem s_shape (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) : W=X^q*(1+(X^d+X^(d+l)+X^S)) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  rw [emit (h.data.back b) b.h.raw.hv dp (by omega) (by omega),show S-i=d+l by omega]
  simp only [pow_add]
  ring
end G112Audit
#check G112Audit.s_square_base
#print axioms G112Audit.s_square_base
#check G112Audit.s_shape
#print axioms G112Audit.s_shape
