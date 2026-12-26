import SCube112R
import SSquare112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem s_cube (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (high : 2*d+y+l<3*p) (hm : 2*d+y+l<p+m) :
    3*(b.f.b.A.coeff (d+y)+2*b.f.b.A.coeff y+read y l b.f.b.A) ≤
      (W^3*b.f.b.A).coeff (p+2*m) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have nn (k : ℕ) (le : k≤2*d+y+l) : 0≤b.f.b.A.coeff k := by
    exact h_asset b.f hs lo ((s_low b h).mono (by omega)) h.hc (by omega)
      (by omega) (by omega) (by omega)
  rw [show W^3=(X^q*(1+(X^d+X^(d+l)+X^S)):ZP)^3 by rw [s_shape b h],
    mul_pow,←pow_mul,mul_assoc,mul_comm (X^(q*3)),
    show p+2*m=2*d+y+l+q*3 by omega,coeff_mul_X_pow]
  exact s_cube_lower d l S y _ nn

theorem s_square (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (et : p+2*m=2*q+t)
    (bd : t<3*p+min (2*d) (d+l)) :
    b.f.K.coeff t+2*b.f.K.coeff (t-d) ≤ (W^2*b.f.K).coeff (p+2*m) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have nn (k : ℕ) (le : 2*d+k≤t ∨ d+l+k≤t) : 0≤b.f.K.coeff k := by
    have := b.f.k3 hs lo (show k<n by omega) (by omega)
    omega
  have z0 := s_square_base d l S t b.f.K (by omega) nn
  rw [read_at _ (show d≤t by omega)] at z0
  rw [show W^2=(X^q*(1+(X^d+X^(d+l)+X^S)):ZP)^2 by rw [s_shape b h],
    mul_pow,←pow_mul,mul_assoc,mul_comm (X^(q*2)),
    show p+2*m=t+q*2 by omega,coeff_mul_X_pow]
  exact z0

theorem s_bill (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (et : p+2*m=2*q+t)
    (bd : t<3*p+min (2*d) (d+l)) (high : t<q+3*p) (hm : t<p+m+q) :
    b.f.K.coeff t+2*b.f.K.coeff (t-d)+
      3*(b.f.b.A.coeff (d+y)+2*b.f.b.A.coeff y+read y l b.f.b.A) ≤
      (U^2*(b.f.H-b.f.K)).coeff (p+2*m) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have z0 := s_cube b h (by omega) (by omega)
  have z1 := s_square b h et bd
  change _ ≤ (U^2*gain b.f).coeff (p+2*m)
  rw [gain_id,coeff_add]
  omega

theorem s_near (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (early : m<p+q) :
    3≤(U^2*(b.f.H-b.f.K)).coeff (p+2*m) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  let k := p+2*m-2*q
  have et : p+2*m=2*q+k := by dsimp only [k];omega
  have z0 := s_bill b h et (by omega) (by omega) (by omega)
  have z1 := s_light b h
  have y1 := (low_bit b.f hs (show d+y<p by omega)).1
  have y2 := (low_bit b.f hs (show y<p by omega)).1
  have z2 := b.f.k3 hs lo (show k<n by omega) (by omega)
  have z3 := b.f.k3 hs lo (show k-d<n by omega) (by omega)
  omega
end G112Audit
#check G112Audit.s_cube
#print axioms G112Audit.s_cube
#check G112Audit.s_square
#print axioms G112Audit.s_square
#check G112Audit.s_bill
#print axioms G112Audit.s_bill
#check G112Audit.s_near
#print axioms G112Audit.s_near
