import SWidth112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem s_minus (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) (eu : 2*m=2*p+2*q+u) : -3≤b.f.K.coeff (3*p+u) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨xx,ky,ul,ux,up,ud,um,gd,tm,gd2,ms,cu⟩ := s_width b h big eu
  have v := s_short b h (show p≤p+u by omega) (by omega) (by omega)
  rw [read_lt _ cu,read_lt _ (show p+u<S by omega),Nat.add_sub_cancel_left,
    show 2*p+(p+u)=3*p+u by omega] at v
  have a := b.f.k3 hs lo (show p+u<n by omega) (by omega)
  have a0 := b.f.k3 hs lo (show u<n by omega) (by omega)
  have a1 := (small_mark b.f hs (show p+u<i+p by omega)).2
  have a2 := (small_mark b.f hs (show p+u<c+p by omega)).1
  rcases b.f.bf (3*p+u) with no|yes
  · have zz := (closed_ledger b.f no).1
    rw [eqpay,coeff_sub] at zz
    omega
  rw [eqpay,coeff_sub] at v
  omega

theorem s_small_gain (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (lt : t<d) :
    (gain b.f).coeff (2*q+t)=b.f.b.A.coeff t := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have w := s_pair b h (gain_id b.f) (show t<m by omega) (by omega) (by omega)
  rw [read_low (k:=c) (gain_low b.f ht) (show 2*q+t<2*q+c by omega),
    read_lt _ lt,read_lt _ (show t<d+l by omega),read_lt _ (show t<S by omega),
    read_lt _ (show t<2*d by omega),read_lt _ (show t<2*d+l by omega),
    read_lt _ (show t<d+S by omega),read_lt _ (show t<2*d+2*l by omega),
    read_lt _ (show t<q by omega)] at w
  omega

theorem s_gain_twice (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (lt : t<d) (tl : t<l) (tc : d+t<c) :
    2*b.f.b.A.coeff t≤(gain b.f).coeff (2*q+(d+t)) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have w := s_pair b h (gain_id b.f) (show d+t<m by omega) (by omega) (by omega)
  rw [read_low (k:=c) (gain_low b.f ht) (show 2*q+(d+t)<2*q+c by omega),
    read_at _ (show d≤d+t by omega), Nat.add_sub_cancel_left,
    read_lt _ (show d+t<d+l by omega),read_lt _ (show d+t<S by omega),
    read_lt _ (show d+t<2*d by omega),read_lt _ (show d+t<2*d+l by omega),
    read_lt _ (show d+t<d+S by omega),read_lt _ (show d+t<2*d+2*l by omega),
    read_lt _ (show d+t<q by omega)] at w
  have := low_nonnegative b.f hs (heavy_quiet h.hc b.f.raw.hu) lo
    (show d+t<c+p by omega) (by omega) (by omega)
  omega
end G112Audit
#check G112Audit.s_minus
#print axioms G112Audit.s_minus
#check G112Audit.s_small_gain
#print axioms G112Audit.s_small_gain
#check G112Audit.s_gain_twice
#print axioms G112Audit.s_gain_twice
