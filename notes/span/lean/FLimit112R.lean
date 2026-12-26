import FPay112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem f_drop (b : Bridge U V U W) (hs : First p V)
    (unit : b.f.B.coeff t=1) (wk : W.coeff k=1)
    (sum : k+t+y=4*p) (lt : k+t<3*p) :
    real_read (3*p) y b.f.B=0 := by
  rcases le_or_gt y (3*p) with u|u
  · rw [real_at _ u]
    apply le_antisymm _ (b.f.raw.hb _)
    apply le_of_not_gt
    intro a0
    have q := open_cell b.f hs.at_s a0
    rw [show p+(3*p-y)=k+t by omega,void_under b hs wk unit lt] at q
    contradiction
  exact real_before _ u

theorem f_limit (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : 2*q<c+j) (mg : q+d<2*c) : b.f.money (4*p)=b.f.a := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := e_band b h jl mg
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  have xx := f_zero b h jl mg
  obtain ⟨t,eq,w⟩ := f_place b h jl mg
  have ee := e_error b h b.f.b.A (show 2*p<2*m-c by omega)
  rw [read_lt _ (show 2*p<m by omega)] at ee
  have inc : 0≤(err p U V*b.f.b.A).coeff (3*p+p) := by
    rw [show 3*p+p=2*p+2*p by omega,ee]
    have a := (small_mark b.f hs (show 2*p<j+p by omega)).1
    have a1 := (small_mark b.f hs (show 2*p<S+p by omega)).1
    omega
  have st := f_three_mass b.f hs ((lo.ext h.alpha).mono (show 3*p+1≤n+1 by omega)) inc h.hc (by omega)
  have u := b.f.mass (p+3*p)
  rw [real_four b.f h.data.form (by omega) cj (by omega),
    f_drop b hs w wd (show q+d+t+j=4*p by omega) (by omega),
    f_drop b hs w wq (show q+t+S=4*p by omega) (by omega),
    st,show p+3*p=4*p by omega] at u
  have e := (b.f.bf (4*p)).resolve_left (fun g => by
    rw [g,Int.cast_zero] at u
    linarith only [u,(b.f.cost (4*p)).1,pow_pos b.f.raw.pos 3])
  rw [e,Int.cast_one] at u
  linarith only [u,b.f.cubic]
end G112Audit
#check G112Audit.f_drop
#print axioms G112Audit.f_drop
#check G112Audit.f_limit
#print axioms G112Audit.f_limit
