import ILength112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem off_from_shift (b : Bridge U V U W) (hs : First p V)
    (w : W.coeff k=1) (v : V.coeff i=1) (eq : i+t=k)
    (early : k<3*p) : b.f.b.A.coeff t=0 := by
  have y := void_under b hs w b.f.raw.b (by omega)
  rw [Nat.add_zero] at y
  have z : b.f.B.coeff t=0 := by
    by_contra no
    have pay := open_cell b.f v (lt_of_le_of_ne (b.f.raw.hb t) (Ne.symm no))
    rw [eq,y] at pay
    omega
  have a := b.f.b.entry t
  rw [z] at a
  have r0 := b.f.ind (b.f.b.A.coeff t+b.f.b.Q.coeff t) (-b.f.b.P.coeff t)
    (b.f.b.Q.coeff t) (by push_cast;norm_num at a;linarith only [a])
  omega

theorem mask_void (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) :
    b.f.b.A.coeff (r+S)=0 ∧ b.f.b.A.coeff (r+d+l)=0 ∧
    b.f.b.A.coeff (r+d)=0 ∧ b.f.b.A.coeff r=0 ∧
    read (r+S) (2*i) b.f.b.A=0 := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have := (ice_limits b h).2.2.1
  refine ⟨off_from_shift b hs ws vp (by omega) (by omega),
    off_from_shift b hs wl vp (by omega) (by omega),
    off_from_shift b hs wd vp (by omega) (by omega),
    off_from_shift b hs wq vp (by omega) (by omega),?_⟩
  rcases le_or_gt (2*i) (r+S) with a|a
  · rw [read_at _ a]
    exact off_from_shift b hs wl vi (by omega) (by omega)
  exact read_lt _ a
end G112Audit
#check G112Audit.off_from_shift
#print axioms G112Audit.off_from_shift
#check G112Audit.mask_void
#print axioms G112Audit.mask_void
