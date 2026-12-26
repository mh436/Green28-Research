import GCoin112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem g_donor (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : q+x<j) (mg : q+d<2*c) :
    c≤3*r ∧ b.f.B.coeff (3*r-c)=1 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := g_band b h jl mg
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  rcases lz with zero|pc
  · have x0 := (g_coin b h jl mg).1
    rw [show q-c-d=3*r-c by omega] at x0
    exact ⟨by omega,x0⟩
  have u := (enough_pay b.f (t:=3*q-c)).2.1 (g_two b h jl mg).ge
  rw [g_two b h jl mg,eqpay,coeff_sub] at u
  have st : Low (2*p+min j m) (err p U V) := by
    rw [err,show 2*p+min j m=p+(p+min j m) by omega]
    exact (lowX p).prod (d_low b h)
  have w := (b.f.pre hs st (show 3*q-c<2*p+min j m by omega)).2
  rw [read_at _ (show 2*p≤3*q-c by omega)] at w
  have v := b.f.k3 hs lo (show 3*q-c-2*p<n by omega) (by omega)
  have low : 3*p≤3*q-c := by
    by_contra! bad
    rw [read_lt _ bad] at w
    omega
  rw [read_at _ low,show 3*q-c-3*p=3*r-c by omega,show b.f.K.coeff (3*r-c)=(U*b.f.b.A).coeff (3*r-c) from rfl,
    inner_k h.hc b.f.raw.hu _ (show 3*r-c<m by omega),
    read_lt _ (show 3*r-c<c by omega)] at w
  have g := b.f.lowBit hs (show 3*r-c<p by omega)
  exact ⟨by omega, (g.resolve_left (by omega)).2⟩

theorem g_witness (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : q+x<j) (mg : q+d<2*c) :
    b.f.K.coeff (3*r)=1 ∧ b.f.K.coeff (q+2*r)=1 ∧ b.f.money (q+2*r)<1 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := g_band b h jl mg
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  obtain ⟨le,z⟩ := g_donor b h jl mg
  have uc := (h.hc.2.2.2 c).mpr (by omega)
  have hit := b.f.part uc le
  rw [z] at hit
  have f := b.f.cost (3*r)
  have u := b.f.bf (3*r)
  have f3 : b.f.F.coeff (3*r)=1 := u.resolve_left (fun t => by
    rw [t,Int.cast_zero] at f;linarith only [f.2.1,hit])
  have a := (g_silence b h jl mg).1
  have z0 : read (q+2*r) (2*p) b.f.K=0 := by
    rcases le_or_gt (2*p) (q+2*r) with bd|bd
    · rw [read_at _ bd,show q+2*r-2*p=3*r-p by omega,b.f.k2 hs lo (by omega) (by omega)]
      have xx := b.f.drift a (show p≤3*r by omega) (by omega)
      have uu := b.f.cost (3*r-p)
      have yy := b.f.mass (3*r-p)
      rw [((low_lift hs.low).right b.f.B) _ (show 3*r-p<p by omega)] at yy
      apply (b.f.bf _).resolve_right
      intro hh
      rw [hh,Int.cast_one] at yy
      rw [f3,Int.cast_one] at xx
      have xy : b.f.money (3*r-p)=1 := by linarith only [yy]
      rw [xy] at xx
      linarith only [b.f.raw.pos,xx,hit]
    exact read_lt _ bd
  have fs := b.f.push a (show p≤q+2*r by omega) (by omega)
    (by rw [show q+2*r-p=3*r by omega,f3]) hs
  have w := (b.f.pre hs a (show q+2*r<n+r+1 by omega)).2
  rw [read_lt _ (show q+2*r<3*p by omega),z0,fs.1] at w
  exact ⟨by rw [b.f.k2 hs lo (by omega) (by omega),f3],by omega,fs.2⟩
end G112Audit
#check G112Audit.g_donor
#print axioms G112Audit.g_donor
#check G112Audit.g_witness
#print axioms G112Audit.g_witness
