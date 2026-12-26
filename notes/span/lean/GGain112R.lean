import GDonor112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem g_bank (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : q+x<j) (mg : q+d<2*c) (t : ℕ) (tq : t≤q) :
    b.f.b.A.coeff t≤b.f.K.coeff t := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := g_band b h jl mg
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  rw [Side.K,inner_k h.hc b.f.raw.hu _ (by omega)]
  have := (small_mark b.f hs (show t<c+p by omega)).1
  omega

theorem g_three (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : q+x<j) (mg : q+d<2*c) : (gain b.f).coeff (3*q)≤2 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := g_band b h jl mg
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have eq := d_pair b h (gain_id b.f) (show q<m by omega) (by omega) (by omega)
  have u : b.f.K.coeff q=0 := by simpa using kernel_zero b wq b.f.raw.b
  have ua := g_bank b h jl mg q le_rfl
  obtain ⟨z,v,w⟩ := g_coin b h jl mg
  rw [Side.K,inner_k h.hc b.f.raw.hu _ (by omega),read_at _ (show c≤q-d by omega),
    show q-d-c=q-c-d by omega,low_bank_one b.f hs (by omega) z] at v

  have hd := g_bank b h jl mg (q-2*d) (by omega)
  have bit := b.f.k3 hs lo (show q-2*d<n by omega) (by omega)
  have l1 : read q (d+l) b.f.b.A≤0 := by
    rcases le_or_gt (d+l) q with t|t
    · rw [read_at _ t] at w ⊢
      exact (g_bank b h jl mg _ (by omega)).trans w.le
    rw [read_lt _ t]
  have l2 := (small_mark b.f hs (show q<2*d+l+p by omega)).2
  have l3 := (small_mark b.f hs (show q<2*d+2*l+p by omega)).2
  have pair : read q (2*d+l) b.f.b.A + read q (2*d+2*l) b.f.b.A≤1 := by
    by_contra! add
    obtain ⟨a,aa,ah⟩ := mark_is b.f hs (show q<2*d+l+p by omega) (by omega)
    obtain ⟨s,ss,sh⟩ := mark_is b.f hs (show q<2*d+2*l+p by omega) (by omega)
    exact G112.avoid b vc vj (by omega) ah (by omega) sh
  rw [read_at _ (show c≤2*q+q by omega),show 2*q+q=3*q by omega,g_two b h jl mg,
    read_at _ (show d≤q by omega),read_lt _ (show q<S by omega),
    read_at _ (show 2*d≤q by omega),read_lt _ (show q<d+S by omega),
    read_at _ le_rfl,Nat.sub_self,b.f.a0] at eq
  omega
end G112Audit
#check G112Audit.g_bank
#print axioms G112Audit.g_bank
#check G112Audit.g_three
#print axioms G112Audit.g_three
