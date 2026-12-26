import FEnd112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem g_band (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : q+x<j) (mg : q+d<2*c) :
    c+d≤q ∧ 3*c≤n ∧ q<j ∧ p+x+r<j ∧ p+x+r<m ∧ r<c ∧
    q-c<p ∧ x<r ∧ q+d<3*p ∧ d<p ∧ c≤p+x ∧ (x=0 ∨ (2*r<c ∧ 3*x<r)) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have u := (d_clip b h (by omega) mg).1

  have w := d_order b h
  have r0 : x=0 ∨ (2*r<c ∧ 3*x<r) := by
    rcases eq_zero_or_pos x with zero|pos
    · exact .inl zero
    have s := f_gap b h pos (by omega) (by omega)
    exact .inr ⟨by omega,by omega⟩
  have n0 : 3*c≤n := by
    rcases eq_zero_or_pos x with zero|pos
    · omega
    have s := f_gap b h pos (by omega) (by omega)
    omega
  exact ⟨u,n0,by omega,by omega,by omega,by omega,by omega,by omega,by omega,by omega,w,r0⟩

theorem g_silence (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : q+x<j) (mg : q+d<2*c) :
    Low (n+r+1) (err p U V) ∧ b.f.K.coeff (q+x)=0 ∧ b.f.money (q+x)=0 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := g_band b h jl mg
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  have z := shifted_zero b wq (d_x b h (by omega))
  refine ⟨?_,bank_zero b.f z,z⟩
  rw [err]
  exact ((lowX p).prod (d_low b h)).mono (by omega)

theorem g_ceiling (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : q+x<j) (mg : q+d<2*c) :
    (eqpay b.f).coeff (n+q) ≤ 2 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := g_band b h jl mg
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨a,z,mz⟩ := g_silence b h jl mg
  have k2 := b.f.k3 hs lo (show q+(p+x)<n by omega) (by omega)
  have step : b.f.K.coeff (q+(p+x))=1 → 1=b.f.money (q+(p+x)) := by
    intro k
    have t := (b.f.pre hs a (show q+(p+x)<n+r+1 by omega)).2
    have k3 := b.f.rd (k:=2*p) hs (a.mono (show q+(p+x)≤n+r+1 by omega)) (by omega) (by omega)
    rw [read_lt _ (show q+(p+x)<3*p by omega)] at t
    have v := b.f.bf (q+(p+x))
    have u := b.f.drift a (show p≤q+(p+x) by omega) (by omega)
    rw [show q+(p+x)-p=q+x by omega,mz,mul_zero,add_zero,
      show b.f.F.coeff (q+(p+x))=1 by omega,Int.cast_one] at u
    exact u
  have rr := row_cap b.f hs a (by omega)
  have y := b.f.frow hs (lows a) (show n+q<n+r+1-p+(n+r+1-p) by omega) (by omega)
  rw [read_at _ (show 2*p≤n+q by omega),read_at _ (show 3*p≤n+q by omega),
    read_at _ (show p≤n+q by omega),show n+q-3*p=q+x by omega,z,
    show n+q-2*p=q+(p+x) by omega,show n+q-p=n+r by omega,(a.right _) (n+r) (by omega),
    show n+q=n+r+p by omega] at y
  rw [show n+r-p=q+(p+x) by omega] at rr
  have lt : b.f.a^2<1 := by nlinarith [b.f.raw.lt,b.f.raw.pos]
  have hh : b.f.K.coeff (q+(p+x))=1 → (err p U V*b.f.b.A).coeff (n+r+p)≤0 :=
    fun hv => rr.2 (by rw [←step hv];exact lt)
  rw [eqpay,coeff_sub,show n+q=n+r+p by omega]
  omega
end G112Audit
#check G112Audit.g_band
#print axioms G112Audit.g_band
#check G112Audit.g_silence
#print axioms G112Audit.g_silence
#check G112Audit.g_ceiling
#print axioms G112Audit.g_ceiling
