import GPull112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem g_empty (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : q+x<j) (mg : q+d<2*c) :
    b.f.money (4*p+2*x)=0 ∧ b.f.F.coeff (4*p+2*x)=0 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := g_band b h jl mg
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  obtain ⟨t,eq,w⟩ := g_place b h jl mg
  have off := shifted_zero b ws w
  rw [show q+S+t=4*p+2*x by omega] at off
  have v := b.f.mass (p+(3*p+2*x))
  rw [real_four b.f h.data.form (by omega) cj (by omega),
    g_void b hs w wd (show q+d+t+j=4*p+2*x by omega) (by omega),
    g_void b hs w wq (show q+t+S=4*p+2*x by omega) (by omega),add_zero,add_zero,
    show p+(3*p+2*x)=4*p+2*x by omega,off] at v
  have le : b.f.B.coeff (3*p+2*x)+real_read (3*p+2*x) c b.f.B≤1 := by
    have al := real_full b.f h.hc (3*p+2*x)
    have r1 := b.f.cost (3*p+2*x)
    linarith only [al,r1.2.1,r1.2.2,real_nonneg b.f (3*p+2*x) m,
      real_nonneg b.f (3*p+2*x) (2*m-c),real_nonneg b.f (3*p+2*x) (2*m)]
  refine ⟨off,(b.f.bf _).resolve_right (fun y => ?_)⟩
  rw [y,Int.cast_one] at v
  linarith only [v,b.f.raw.lt,mul_le_mul_of_nonneg_left le b.f.raw.pos.le]

theorem g_short (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (mg : q+d<2*c) : j≤q+x := by
  by_contra! jl
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := g_band b h jl mg
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨veil,hf⟩ := g_empty b h jl mg
  have hk := bank_zero b.f veil
  have hq : (U*b.f.b.Q).coeff (4*p+2*x)=0 := by
    by_contra u0
    exact zero_ne_one (hf.symm.trans (b.f.hit u0).1)
  have a := g_seed b h jl mg
  have t := g_silence b h jl mg
  have low := lows t.1
  have z := b.f.qrow low (show 4*p+2*x<n+r+1-p+(n+r+1-p) by omega)
  have v := b.f.frow hs low (show 4*p+2*x<n+r+1-p+(n+r+1-p) by omega) (by omega)
  rw [read_at _ (show 3*p≤4*p+2*x by omega),show 4*p+2*x-3*p=p+2*x by omega,a,
    read_low (k:=p) (t.1.right _) (by omega)] at v
  omega

theorem g_window (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (mg : q+d<2*c) : j≤q+x ∧ c+j≤2*q := by
  exact ⟨g_short b h mg,(f_split b h).resolve_right (by omega)⟩
end G112Audit
#check G112Audit.g_empty
#print axioms G112Audit.g_empty
#check G112Audit.g_short
#print axioms G112Audit.g_short
#check G112Audit.g_window
#print axioms G112Audit.g_window
