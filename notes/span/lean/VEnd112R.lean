import VHole112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem v_gain (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) (bad : q≤c+y) :
    2≤(gain b.h).coeff (n+q-i) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have ht := h.data.cut.ht
  have ol := h.data.cut.g
  obtain ⟨one,off⟩ := v_forced b h big bad
  have v := s_other b h (show p≤q-y by omega) (by omega) (by omega)
  rw [read_lt _ (show q-y<j by omega),read_lt _ (show q-y<S by omega),
    read_change _ (j:=q+p+x) (y:=i+i) (show q-y+(i+i)=q+p+x+i by omega),one,
    read_change _ (j:=q+p+x) (y:=i+c) (show q-y+(i+c)=q+p+x+c by omega),off,
    show 2*p+(q-y)=n+q-i by omega] at v
  have z1 := b.h.k3 ht ol (show q-y<n by omega) (by omega)
  have z2 := b.h.k3 ht ol (show q-y-p<n by omega) (by omega)
  omega

theorem v_long (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) : 0<x ∧ c+y<q := by
  have xp := v_start b h big
  refine ⟨xp,?_⟩
  by_contra! bad
  have small := v_last b h big bad xp
  have large := v_gain b h big bad
  have comp := (enough_pay b.h (t:=n+q-i)).2.1 large
  omega
end G112Audit
#check G112Audit.v_gain
#print axioms G112Audit.v_gain
#check G112Audit.v_long
#print axioms G112Audit.v_long
