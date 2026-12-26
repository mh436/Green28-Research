import ETally112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem e_coin (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : 2*q<c+j) (mg : q+d<2*c) :
    b.f.B.coeff (q-c-d)=1 ∧ b.f.K.coeff (q-d)=1 ∧ read q (d+l) b.f.K=0 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := e_band b h jl mg
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have e := e_tally b h jl mg
  have pay := (enough_pay b.f (t:=n+q)).2.1
  have top := e_ceiling b h jl mg
  have v1 := (board_bits b.f hs lo (show q<l+n by omega) (by omega)).1
  have v2 := (board_bits b.f hs lo (show q<d+l+n by omega) (by omega)).1
  have v3 := (board_bits b.f hs lo (show q<d+2*l+n by omega) (by omega)).1
  have v4 := b.f.k3 hs lo (show q-d<n by omega) (by omega)
  have u := (small_mark b.f hs (show q-c<d+p by omega)).2
  obtain ⟨a,j0,g⟩ := mark_is b.f hs (show q-c<d+p by omega) (by omega)
  have off := positiveB b.f ((h.hc.2.2.2 c).mpr (by omega)) (show 0<b.f.B.coeff a by rw [g];norm_num)
  rw [show a+c=q-d by omega,← b.f.k2 hs lo (by omega) (by omega)] at off
  exact ⟨by rwa [show q-c-d=a by omega],off,by omega⟩

theorem e_two (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : 2*q<c+j) (mg : q+d<2*c) :
    (gain b.f).coeff (3*q-c)=2 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := e_band b h jl mg
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  obtain ⟨u,k,_⟩ := e_coin b h jl mg
  have v := d_pair b h (gain_id b.f) (show q-c<m by omega) (by omega) (by omega)
  have v0 : b.f.b.A.coeff (q-c)=0 := by
    apply low_bank_zero b.f hs (by omega)
    intro z
    have rem := shifted_zero b wq b.f.raw.b
    rw [add_zero] at rem
    have p0 := b.f.part ((h.hc.2.2.2 c).mpr (by omega)) cq.le
    rw [z,rem] at p0
    norm_num at p0
  have off : read (q-c) (2*d) b.f.b.A=0 := by
    rcases le_or_gt (2*d) (q-c) with z|z
    · rw [read_at _ z]
      exact low_bank_zero b.f hs (by omega) (G112.avoid b vj vs (by omega) u (by omega))
    exact read_lt _ z
  rw [read_low (k:=c) (gain_low b.f ht) (show 2*q+(q-c)<2*q+c by omega),
    v0,read_at _ (show d≤q-c by omega),low_bank_one b.f hs (by omega) u,
    read_lt _ (show q-c<d+l by omega),read_lt _ (show q-c<S by omega),off,
    read_lt _ (show q-c<2*d+l by omega),read_lt _ (show q-c<d+S by omega),
    read_lt _ (show q-c<2*d+2*l by omega),read_lt _ (show q-c<q by omega),
    show 2*q+(q-c)=3*q-c by omega] at v
  omega
end G112Audit
#check G112Audit.e_coin
#print axioms G112Audit.e_coin
#check G112Audit.e_two
#print axioms G112Audit.e_two
