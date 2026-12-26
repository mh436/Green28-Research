import TripleZero112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem cube_ledger (f : Side U V U W) (ht : First q W)
    (gap : Low (q+1) (U-1)) (lm : t≤5*q+1) :
    (U*(f.H-f.K)).coeff t=(W^2*f.b.A).coeff t + (W^3*((2-U)*f.b.A)).coeff t := by
  let Z := U*gain f-W^2*f.b.A
  have eq : Z*U=W^3*f.b.A := by
    have z := gain_id f
    unfold Side.K at z
    dsimp only [Z]
    linear_combination z
  have l : Low (3*q) Z := by
    apply Low.strip _ f.raw.u
    rw [eq,show W^3=W*W*W by ring,show 3*q=q+q+q by omega]
    exact ((ht.low.prod ht.low).prod ht.low).right _
  have w := ((gap.prod gap).prod l) t (by omega)
  rw [show (U-1)*(U-1)*Z=Z-(2-U)*(Z*U) by ring,eq,
    show (2-U)*(W^3*f.b.A)=W^3*((2-U)*f.b.A) by ring] at w
  simp only [Z,gain,coeff_sub] at w
  omega

theorem wStart (b : Bridge U V U W) (h : Data U V W p q n d i j S) :
    Low (q+d) (W-X^q) := by
  intro k lt
  rw [coeff_sub,coeff_X_pow]
  have hd := h.di
  have hj := h.ij
  have ep := h.endpt
  have := h.back b k
  have := b.h.raw.hv k
  split <;> omega

theorem first_square (b : Bridge U V U W) (h : Window b p q n d i j S e)
    (heavy : Heavy U k y) :
    -1≤(W^2*b.f.b.A).coeff (p+U.natDegree) := by
  obtain ⟨top,sd,dist,lt,ei,ij,rd,span,_,_,ne,an⟩ := wide_shape b h
  have deg := heavy.2.2.1
  have l := (wStart b h.data).prod (h.data.cut.ht.low.plus (lowX q))
  rw [show (W-X^q)*(W+X^q)=W^2-X^(2*q) by rw [two_mul q,pow_add];ring] at l
  have nn (k : ℕ) : 0≤W.coeff k := by have := b.h.raw.hv k;omega
  have pos (x : ℕ) : 0≤(W^2-X^(2*q)).coeff x := by
    by_cases sm : x<q+d+q
    · rw [l x sm]
    rw [coeff_sub,coeff_X_pow,if_neg (show x≠2*q by omega),sub_zero,sq]
    exact mul_nn_early nn (k:=0) (fun j l => by omega) (fun k _ => nn k)
  have y1 := mul_nn_early (Q:=b.f.b.A) (n:=p+U.natDegree) pos l
    (fun t bound => (coin_low b h (by omega)).1)
  have y2 := severe b h heavy (show p+U.natDegree-2*q<3*p by omega) (by omega)
  rw [sub_mul,coeff_sub,mul_comm (X^(2*q)),coeff_mul_X_pow',if_pos (by omega)] at y1
  omega
end G112Audit
#check G112Audit.cube_ledger
#print axioms G112Audit.cube_ledger
#check G112Audit.wStart
#print axioms G112Audit.wStart
#check G112Audit.first_square
#print axioms G112Audit.first_square
