import DFrame112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem d_pair (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x)
    (eq : U^2*Y=W^2*(U*A)+W^3*A) (tm : t<m) (tq : t<q+d) (tt : t<d+l+S) :
    Y.coeff (2*q+t)+ read (2*q+t) c Y =
      A.coeff t+2*read t d A+2*read t (d+l) A+2*read t S A+
      read t (2*d) A+2*read t (2*d+l) A+2*read t (d+S) A+read t (2*d+2*l) A+read t q A := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  let R := 1+X^d+X^(d+l)+(X^S:ZP)
  have h1 : Low d (U-1) := (heavy_quiet h.hc b.f.raw.hu).mono dc.le
  have h2 : Low d (R-1) := by
    rw [show R-1=X^d+X^(d+l)+(X^S:ZP) by dsimp only [R];ring]
    exact ((lowX _).plus ((lowX _).mono (by omega))).plus ((lowX _).mono (by omega))
  have w : W=X^q*R := by
    rw [emit (h.data.back b) b.h.raw.hv dp (by omega) (by omega),
      show S-c=d+l by omega]
    dsimp only [R]
    simp only [pow_add]
    ring
  have gain_low' := gap_pay eq b.f.raw.u h.data.cut.ht.low
  have z := times_u eq b.f.raw.u w h1 h2 tq
  rw [shift_inner h.hc b.f.raw.hu _ gain_low' (by omega)] at z
  exact z.trans (congrArg (· + read t q A) (rho_square S d l (by omega) A tt))


theorem d_low (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) : Low (p+min j m) (dev p U V) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have eq : dev p U V=X^p*(X^j+X^S-X^m-X^(2*m-c)-X^(2*m)) := by
    rw [dev,emit h.data.form b.f.raw.hv (by omega) cj (by omega),heavy_emit h.hc b.f.raw.hu]
    simp only [pow_add]
    ring
  rw [eq]
  have cm := h.hc.2.1
  exact (lowX p).prod ((((((lowX j).mono (min_le_left j m)).plus
    ((lowX _).mono (by omega))).minus ((lowX _).mono (by omega))).minus
    ((lowX _).mono (by omega))).minus ((lowX _).mono (by omega)))

theorem d_mid (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (dc0 : d+l<c) (lp : l<p) :
    2≤(gain b.f).coeff (n+l) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have u := d_pair b h (gain_id b.f) (show d+l<m by omega) (by omega) (by omega)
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
end G112Audit
#check G112Audit.d_pair
#print axioms G112Audit.d_pair
#check G112Audit.d_low
#print axioms G112Audit.d_low
#check G112Audit.d_mid
#print axioms G112Audit.d_mid
