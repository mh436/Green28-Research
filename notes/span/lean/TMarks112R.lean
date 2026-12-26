import TFrame112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem t_cross (b : Bridge U V U W) (hs : First p V)
    (uc : U.coeff c=1) (wk : W.coeff k=1)
    (lim : c<i+p) (good : read c i b.f.b.A=1) :
    read k i (b.f.b.A+b.f.b.P)=0 := by
  rcases le_or_gt i k with le|lt
  · obtain ⟨j,eq,uni⟩ := mark_is b.f hs lim good
    have z0 := shifted_zero b wk uni
    have t0 := b.f.part uc (show c≤k+j by omega)
    rw [z0,show k+j-c=k-i by omega] at t0
    rw [read_at _ le]
    exact (t_off b.f (le_antisymm t0 (b.f.raw.hb _))).1
  exact read_lt _ lt

theorem t_row (b : Bridge U V U W) (hs : First p V)
    (uc : U.coeff c=1) (wk : W.coeff k=1)
    (lim : c<i+p) (good : read c i b.f.b.A=1)
    (eq : t+i=k+y) : read t y (b.f.b.A+b.f.b.P)=0 := by
  rw [read_change _ eq,t_cross b hs uc wk lim good]

theorem t_choose (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (a : ReflectNeed b p q n d i j S c m l r x y z) :
    read c i b.f.b.A=1 ∨ read c j b.f.b.A=1 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hi := small_mark b.f h.data.cut.hs (show c<i+p by omega)
  have hj := small_mark b.f h.data.cut.hs (show c<j+p by omega)
  have eq := a.inside
  omega

theorem t_late (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (a : ReflectNeed b p q n d i j S c m l r x y z) (late : p+i≤m) :
    read c i b.f.b.A=1 ∧ b.f.B.coeff z=1 ∧ q<j := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have jq : q<j := by omega
  have zi := a.inside
  rw [read_lt _ (show c<j by omega),add_zero] at zi
  obtain ⟨u,eq,one⟩ := mark_is b.f h.data.cut.hs (show c<i+p by omega) zi
  rw [show u=z by omega] at one
  exact ⟨zi,one,jq⟩

theorem t_tag (b : Bridge U V U W) (hs : First p V) (good : U.coeff m=1)
    (hit : V.coeff (p+t)=1) (mt : p≤m) :
    read (m-p) t (b.f.b.A+b.f.b.P)=0 := by
  rcases le_or_gt t (m-p) with le|lt
  · have z0 := f_ban b.f good hit b.f.raw.b (show m+0=p+t+(m-p-t) by omega)
    rw [read_at _ le]
    exact (t_off b.f z0).1
  exact read_lt _ lt
end G112Audit
#check G112Audit.t_cross
#print axioms G112Audit.t_cross
#check G112Audit.t_row
#print axioms G112Audit.t_row
#check G112Audit.t_choose
#print axioms G112Audit.t_choose
#check G112Audit.t_late
#print axioms G112Audit.t_late
#check G112Audit.t_tag
#print axioms G112Audit.t_tag
