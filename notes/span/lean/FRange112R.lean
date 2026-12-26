import FSeed112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem f_gap (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (xx : 0<x) (inner : 2*d<c+x) (sm : d<p) :
    j≤p+d := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  by_contra! outside
  have a := (enough_pay b.f (t:=3*p+d)).2.1 (f_from_seed b h xx inner)
  rw [eqpay,coeff_sub] at a
  have low : Low (2*p+min j m) (err p U V) := by
    rw [err,show 2*p+min j m=p+(p+min j m) by omega]
    exact (lowX p).prod (d_low b h)
  have u := (b.f.pre hs low (show 3*p+d<2*p+min j m by omega)).2
  rw [read_at _ (show 2*p≤3*p+d by omega),read_at _ (show 3*p≤3*p+d by omega),
    Nat.add_sub_cancel_left, show b.f.K.coeff d=(U*b.f.b.A).coeff d from rfl,
    inner_k h.hc b.f.raw.hu _ (by omega),read_lt _ dc,
    high_fill b hs vj (by rwa [show p+j+d=p+S by omega]) sm dp] at u
  have w := b.f.k3 hs lo (show 3*p+d-2*p<n by omega) (by omega)
  have g := f_from_seed b h xx inner
  omega

theorem f_zero (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : 2*q<c+j) (mg : q+d<2*c) :
    x=0 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := e_band b h jl mg
  have y := (e_room b h jl mg).1
  by_contra! non
  have := f_gap b h (by omega) (by omega) dp0
  omega
end G112Audit
#check G112Audit.f_gap
#print axioms G112Audit.f_gap
#check G112Audit.f_zero
#print axioms G112Audit.f_zero
