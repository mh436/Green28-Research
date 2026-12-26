import FGain112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem f_next (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : 2*q<c+j) (mg : q+d<2*c) :
    read (q+p+x) S b.f.b.A=0 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := e_band b h jl mg
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨k3,k4,part⟩ := e_witness b h jl mg
  have y := b.f.frow hs ((d_low b h).mono (show p+q≤p+min j m by omega)) (show 3*q<p+q+(p+q) by omega) (by omega)
  have low : Low (2*p+min j m) (err p U V) := by
    rw [err,show 2*p+min j m=p+(p+min j m) by omega]
    exact (lowX p).prod (d_low b h)
  have fee := e_error b h b.f.b.A (show q+2*r<2*m-c by omega)
  rw [show 2*p+(q+2*r)=3*q by omega] at fee
  have z := no_unit_at b.f hs ((h.hc.2.2.2 m).mpr (by omega)) (by omega) part
  rw [real_cast b.f hs (by omega)] at z
  norm_cast at z
  have v := (small_mark b.f hs (show q+2*r<j+p by omega)).1
  have w := (small_mark b.f hs (show q+2*r<S+p by omega)).1
  rw [read_at _ (show 2*p≤3*q by omega), read_at _ (show 3*p≤3*q by omega),
    show 3*q-2*p=q+2*r by omega, show 3*q-3*p=3*r by omega,
    k3,k4, read_low (k:=p) (low.right _) (by omega)] at y
  have upper := f_three b h jl mg
  have cap := (enough_pay b.f (t:=3*q)).2.2
  rw [eqpay,coeff_sub] at cap
  have shift := read_change b.f.b.A (j:=q+2*r) (y:=j) (show q+p+x+j=q+2*r+S by omega)
  omega

theorem f_place (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : 2*q<c+j) (mg : q+d<2*c) :
    ∃ t, j+t=q+p ∧ b.f.B.coeff t=1 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := e_band b h jl mg
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have xx := f_zero b h jl mg
  have top : 2≤(gain b.f).coeff (n+q) := by
    have v := e_tally b h jl mg
    have k := (e_coin b h jl mg).2.1
    have v1 := (board_bits b.f hs lo (show q<l+n by omega) (by omega)).1
    have v2 := (board_bits b.f hs lo (show q<d+l+n by omega) (by omega)).1
    have v3 := (board_bits b.f hs lo (show q<d+2*l+n by omega) (by omega)).1
    have u := (small_mark b.f hs (show q-c<d+p by omega)).2
    omega
  have pay := (enough_pay b.f (t:=n+q)).2.1 top
  rw [eqpay,coeff_sub] at pay
  obtain ⟨a,z,_⟩ := e_silence b h jl mg
  have y := b.f.frow hs (lows a) (show n+q<n+r+1-p+(n+r+1-p) by omega) (by omega)
  have fee := e_error b h b.f.b.A (show q+p+x<2*m-c by omega)
  rw [show 2*p+(q+p+x)=n+q by omega,f_next b h jl mg] at fee
  rw [read_at _ (show 2*p≤n+q by omega),read_at _ (show 3*p≤n+q by omega),
    read_at _ (show p≤n+q by omega),show n+q-3*p=q+x by omega,z,
    show n+q-p=n+r by omega,(a.right _) (n+r) (by omega)] at y
  have k := b.f.k3 hs lo (show n+q-2*p<n by omega) (by omega)
  have m0 := (small_mark b.f hs (show q+p+x<m+p by omega)).1
  have ub := (small_mark b.f hs (show q+p+x<j+p by omega)).2
  obtain ⟨t,e,z⟩ := mark_is b.f hs (show q+p+x<j+p by omega) (by omega)
  exact ⟨t,by omega,z⟩
end G112Audit
#check G112Audit.f_next
#print axioms G112Audit.f_next
#check G112Audit.f_place
#print axioms G112Audit.f_place
