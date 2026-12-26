import TBoard112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

set_option maxHeartbeats 650000 in
theorem t_column (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (a : ReflectNeed b p q n d i j S c m l r x y z) :
    (U*(b.f.F-b.f.K)).coeff (p+2*m-c)=
      read (q+(d+l)) (i+c) b.f.b.A := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_s b h
  have hs := h.data.cut.hs
  have uc := (h.hc.2.2.2 c).mpr (by omega)
  have lim := a.short
  let A := b.f.b.A+b.f.b.P
  have h0 := h_null b ws uc
  rw [read_at _ (show c≤q+S by omega)] at h0
  have h1 := h_edge b wl uc (show q+S-c+c=q+(d+l)+i by omega)
  have h2 := h_edge b wd uc (show q+S-c+c=q+d+j by omega)
  have h3 := h_edge b wq uc (show q+S-c+c=q+S by omega)
  rw [h_true,show p+2*m-c=2*p+(q+S-c) by omega,
    h_array h.data.form b.f.raw.hv (by omega) h.data.ij (by omega),
    h0,h1,h2,h3,
    read_change A (show q+S-c+(i+c)=q+(d+l)+(i+i) by omega),
    read_lt _ (show q+S-c<i+j by omega),read_lt _ (show q+S-c<i+S by omega),
    read_lt _ (show q+S-c<j+j by omega),read_lt _ (show q+S-c<j+S by omega),
    read_lt _ (show q+S-c<S+S by omega)]
  dsimp only [A]
  rw [h_nat b.f hs lim]
  ring

theorem t_lower (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (a : ReflectNeed b p q n d i j S c m l r x y z) :
    (U*(b.f.F-b.f.K)).coeff (p+m)=0 ∧
    (U*(b.f.F-b.f.K)).coeff (p+c)=0 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_s b h
  have room := a.room
  have cut (w : ℕ) (uw : U.coeff w=1) (pw : p≤w) (wm : w≤m) :
      (U*(b.f.F-b.f.K)).coeff (p+w)=0 := by
    have h0 := t_tag b h.data.cut.hs uw (t:=0) (by simpa using vp) pw
    rw [read_at _ (Nat.zero_le _),Nat.sub_zero] at h0
    rw [h_true,show p+w=2*p+(w-p) by omega,
      h_array h.data.form b.f.raw.hv (by omega) h.data.ij (by omega), h0,
      t_tag b h.data.cut.hs uw vi pw,t_tag b h.data.cut.hs uw vj pw,
      t_tag b h.data.cut.hs uw vs pw,read_lt _ (show w-p<i+i by omega),
      read_lt _ (show w-p<i+j by omega),read_lt _ (show w-p<i+S by omega),
      read_lt _ (show w-p<j+j by omega),read_lt _ (show w-p<j+S by omega),
      read_lt _ (show w-p<S+S by omega)]
    ring
  have cm := h.hc.2.1
  exact ⟨cut m ((h.hc.2.2.2 m).mpr (by omega)) (by omega) (le_refl _),
    cut c ((h.hc.2.2.2 c).mpr (by omega)) (by omega) cm.le⟩

theorem t_square (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (a : ReflectNeed b p q n d i j S c m l r x y z) :
    (U^2*(b.f.F-b.f.K)).coeff (p+2*m)=
    (U*(b.f.F-b.f.K)).coeff (p+2*m)+
    (U*(b.f.F-b.f.K)).coeff (p+2*m-c) := by
  have cm := h.hc.2.1
  have pp := h.data.cut.hs.pos
  have low : Low (2*p) (U*(b.f.F-b.f.K)) := by
    rw [mul_comm U]
    exact (t_bits b.f h.data.cut.hs).right _
  obtain ⟨mid,bot⟩ := t_lower b h a
  rw [sq,mul_assoc,t_shift h.hc b.f.raw.hu _ low (by omega),
    read_at _ (show c≤p+2*m by omega),
    read_at _ (show m≤p+2*m by omega),show p+2*m-m=p+m by omega,
    read_at _ (show 2*m-c≤p+2*m by omega),show p+2*m-(2*m-c)=p+c by omega,mid,bot]
  ring
end G112Audit
#check G112Audit.t_column
#print axioms G112Audit.t_column
#check G112Audit.t_lower
#print axioms G112Audit.t_lower
#check G112Audit.t_square
#print axioms G112Audit.t_square
