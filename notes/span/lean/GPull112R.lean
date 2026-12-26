import GPlace112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem g_seed (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : q+x<j) (mg : q+d<2*c) : b.f.K.coeff (p+2*x)=1 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := g_band b h jl mg
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have u := d_x b h (by omega)
  have t := d_pair b h (gain_id b.f) (show d+x<m by omega) (by omega) (by omega)
  rw [read_low (k:=c) (gain_low b.f ht) (show 2*q+(d+x)<2*q+c by omega),
    read_at _ (show d≤d+x by omega),Nat.add_sub_cancel_left,low_bank_one b.f hs (by omega) u,
    show 2*q+(d+x)=n+x by omega] at t
  have z := low_nonnegative b.f hs (heavy_quiet h.hc b.f.raw.hu) lo
    (show d+x<c+p by omega) (by omega) (by omega)
  have z0 := (small_mark b.f hs (show d+x<d+l+p by omega)).1
  have z1 := (small_mark b.f hs (show d+x<S+p by omega)).1
  have z2 := (small_mark b.f hs (show d+x<2*d+p by omega)).1
  have z3 := (small_mark b.f hs (show d+x<2*d+l+p by omega)).1
  have z4 := (small_mark b.f hs (show d+x<d+S+p by omega)).1
  have z5 := (small_mark b.f hs (show d+x<2*d+2*l+p by omega)).1
  have z6 := (small_mark b.f hs (show d+x<q+p by omega)).1
  have gg : 2≤(gain b.f).coeff (n+x) := by omega
  have pay := (enough_pay b.f (t:=n+x)).2.1 gg
  rw [eqpay,coeff_sub] at pay
  have w := (b.f.pre hs (g_silence b h jl mg).1 (show n+x<n+r+1 by omega)).2
  rw [read_at _ (show 2*p≤n+x by omega),show n+x-2*p=p+2*x by omega] at w
  have m1 := (board_bits b.f hs lo (show n+x<3*p+n by omega) (by omega)).2
  have m2 := b.f.k3 hs lo (show p+2*x<n by omega) (by omega)
  omega

theorem g_void (b : Bridge U V U W) (hs : First p V)
    (unit : b.f.B.coeff t=1) (wk : W.coeff k=1)
    (sum : k+t+y=4*p+2*x) (lt : k+t<3*p) :
    real_read (3*p+2*x) y b.f.B=0 := by
  rcases le_or_gt y (3*p+2*x) with u|u
  · rw [real_at _ u]
    apply le_antisymm _ (b.f.raw.hb _)
    apply le_of_not_gt
    intro a0
    have q0 := open_cell b.f hs.at_s a0
    rw [show p+(3*p+2*x-y)=k+t by omega,void_under b hs wk unit lt] at q0
    contradiction
  exact real_before _ u
end G112Audit
#check G112Audit.g_seed
#print axioms G112Audit.g_seed
#check G112Audit.g_void
#print axioms G112Audit.g_void
