import ZReverse112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem z_switch (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) (mg : d+l≤c) (yj : j=p+x+y) (ls : t=y ∨ t=y+d) :
    b.h.b.A.coeff t=0 ∧ b.h.b.A.coeff (t+d)=1 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨yp,yr,yl,dy,dyc,dm,dy2,dy3,ay,yq⟩ := z_width b h jq mg yj
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  obtain ⟨x0,yd,cr,dl,cd⟩ := z_drive b h jq mg yj
  have f := z_take b h jq mg yj ls
  have g := z_give b h jq mg yj ls
  have ca := low_bit b.h ht (show t<q by omega)
  have cz := low_bit b.h ht (show t+d<q by omega)
  have v := (small_mark b.h ht (show t<d+q by omega)).2
  have pay := (enough_pay b.h (t:=n+t)).2.1 (by omega)
  have z : b.h.b.A.coeff t=0 := by
    by_contra! nz
    have r0 : read t 0 b.h.b.A=1 := by
      rw [read_at _ (Nat.zero_le t),Nat.sub_zero];omega
    have w := h_side b.rev ht wq wd rfl dp (show t+d<0+q by omega) r0
    rw [read_at _ (Nat.zero_le (t+d)),Nat.sub_zero,zero_add] at w
    change b.h.b.A.coeff (t+d)=0 ∧ read t d b.h.b.A=0 at w
    rw [Nat.add_comm d t,w.1,w.2] at f
    omega
  rw [Nat.add_comm d t] at f
  omega

theorem z_end (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) : c<d+l := by
  by_contra! mg
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have yj : j=p+x+(j-(p+x)) := by omega
  have a := (z_switch b h jq mg yj (.inl rfl)).2
  have u := (z_switch b h jq mg yj (.inr rfl)).1
  exact one_ne_zero (a.symm.trans u)
end G112Audit
#check G112Audit.z_switch
#print axioms G112Audit.z_switch
#check G112Audit.z_end
#print axioms G112Audit.z_end
