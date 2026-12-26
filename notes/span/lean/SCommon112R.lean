import SFrame112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem s_pair (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (eq : U^2*Y=W^2*(U*A)+W^3*A) (tm : t<m) (tq : t<q+d) (tt : t<d+l+S) :
    Y.coeff (2*q+t)+ read (2*q+t) c Y =
      A.coeff t+2*read t d A+2*read t (d+l) A+2*read t S A+
      read t (2*d) A+2*read t (2*d+l) A+2*read t (d+S) A+read t (2*d+2*l) A+read t q A := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  let R := 1+X^d+X^(d+l)+(X^S:ZP)
  have h1 : Low d (U-1) := (heavy_quiet h.hc b.f.raw.hu).mono (by omega)
  have h2 : Low d (R-1) := by
    rw [show R-1=X^d+X^(d+l)+(X^S:ZP) by dsimp only [R];ring]
    exact ((lowX _).plus ((lowX _).mono (by omega))).plus ((lowX _).mono (by omega))
  have w : W=X^q*R := by
    rw [emit (h.data.back b) b.h.raw.hv dp (by omega) (by omega),
      show S-i=d+l by omega]
    dsimp only [R]
    simp only [pow_add]
    ring
  have gain_low' := gap_pay eq b.f.raw.u h.data.cut.ht.low
  have z := times_u eq b.f.raw.u w h1 h2 tq
  rw [shift_inner h.hc b.f.raw.hu _ gain_low' (by omega)] at z
  exact z.trans (congrArg (· + read t q A) (rho_square S d l (by omega) A tt))


theorem s_mid (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (dc0 : d+l<c) (lp0 : l<p) :
    2≤(gain b.f).coeff (n+l) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have u := s_pair b h (gain_id b.f) (show d+l<m by omega) (by omega) (by omega)
  rw [read_low (k:=c) (gain_low b.f ht) (show 2*q+(d+l)<2*q+c by omega),
    read_at _ (le_refl (d+l)),Nat.sub_self,b.f.a0,read_lt _ (show d+l<S by omega),
    read_lt _ (show d+l<2*d+l by omega),read_lt _ (show d+l<d+S by omega),
    read_lt _ (show d+l<2*d+2*l by omega),read_lt _ (show d+l<q by omega),
    show 2*q+(d+l)=n+l by omega] at u
  have := low_nonnegative b.f hs (heavy_quiet h.hc b.f.raw.hu) lo
    (show d+l<c+p by omega) (by omega) (by omega)
  have := (small_mark b.f hs (show d+l<d+p by omega)).1
  have := (small_mark b.f hs (show d+l<2*d+p by omega)).1
  omega

theorem s_x (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (xc : x<p) : b.f.B.coeff x=1 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have z := (zero_delay b h.data.cut h.data.beta h.alpha).2.2.2
  rw [read_at _ (show 3*p≤n by omega),show n-3*p=x by omega,Side.K,
    inner_k h.hc b.f.raw.hu _ (by omega),read_lt _ (show x<c by omega),add_zero] at z
  exact ((b.f.lowBit hs xc).resolve_left (z.trans_ne one_ne_zero)).2


theorem s_low (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) : Low (p+i) (dev p U V) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hy := h.hc.2.1
  have eq : dev p U V=X^p*(X^i+X^j+X^S-X^c-X^m-X^(2*m-c)-X^(2*m)) := by
    rw [dev,emit h.data.form b.f.raw.hv (by omega) (by omega) (by omega),heavy_emit h.hc b.f.raw.hu]
    simp only [pow_add]
    ring
  rw [eq]
  exact (lowX p).prod (((((((lowX i).plus ((lowX _).mono (by omega))).plus
    ((lowX _).mono (by omega))).minus ((lowX _).mono (by omega))).minus
    ((lowX _).mono (by omega))).minus ((lowX _).mono (by omega))).minus
    ((lowX _).mono (by omega)))
end G112Audit
#check G112Audit.s_pair
#print axioms G112Audit.s_pair
#check G112Audit.s_mid
#print axioms G112Audit.s_mid
#check G112Audit.s_x
#print axioms G112Audit.s_x
#check G112Audit.s_low
#print axioms G112Audit.s_low
