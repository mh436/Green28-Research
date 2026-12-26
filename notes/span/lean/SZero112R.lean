import SMark112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem s_qj (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) : read q j b.f.b.A=0 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_s b h
  rcases every_read b.f h.data.cut.hs (show q<j+p by omega) with v|⟨_,u,fu,un⟩
  · exact v
  have off := kernel_zero b ws un
  rw [show q+S+u=n by omega] at off
  have neg := (zero_delay b h.data.cut h.data.beta h.alpha).2.2.1
  omega

theorem s_qi (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) : read q i b.f.b.A=0 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_s b h
  rcases every_read b.f hs (show q<i+p by omega) with v|⟨_,u,fu,un⟩
  · exact v
  have uc : U.coeff c=1 := (h.hc.2.2.2 c).mpr (by omega)
  rcases every_read b.f hs (show c<i+p by omega) with v|⟨_,a,fa,ua⟩
  · have second := s_marker b h
    rw [v,zero_add] at second
    obtain ⟨a,fa,ua⟩ := mark_is b.f hs (show c<j+p by omega) second
    have z1 := s_mid b h (by omega) (by omega)
    have zz := kernel_zero b ws un
    rw [show q+S+u=n+l by omega] at zz
    rw [gain,coeff_sub] at z1
    have z2 := b.f.bh (n+l)
    omega
  have bad := shifted_zero b wq ua
  have v := b.f.part uc (show c≤q+a by omega)
  rw [bad,show q+a-c=u by omega,un] at v
  norm_num at v
end G112Audit
#check G112Audit.s_qj
#print axioms G112Audit.s_qj
#check G112Audit.s_qi
#print axioms G112Audit.s_qi
