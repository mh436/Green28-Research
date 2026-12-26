import SZero112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

/-- A unit in the middle of a d-spaced triple excludes both neighbours.
The lower neighbour is a shifted coefficient, also when t < d. -/
theorem v_cap (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (lt : d+t<q) :
    b.h.b.A.coeff (d+t)+2*b.h.b.A.coeff t+read t d b.h.b.A ≤ 2 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_s b h
  have ht := h.data.cut.ht
  rcases b.h.lowBit ht (show t<q by omega) with off|⟨one,hit⟩
  · have z1 := low_bit b.h ht lt
    have z2 := small_mark b.h ht (show t<d+q by omega)
    omega
  have hi := low_bank_zero b.h ht lt
    (G112.avoid b.rev wd wq (by omega) hit (by omega))
  have lo : read t d b.h.b.A=0 := by
    rcases le_or_gt d t with a|a
    · rw [read_at _ a]
      exact low_bank_zero b.h ht (by omega)
        (G112.avoid b.rev wq wd (by omega) hit (by omega))
    exact read_lt _ a
  omega

theorem v_start (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) : 0<x := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have ht := h.data.cut.ht
  have ol := h.data.cut.g
  have pay := s_start b h (show y≤y+z by omega) (charge_eq b.h)
  rw [read_lt _ (show y<l by omega),read_lt _ (show y<d by omega)] at pay
  have g1 := s_other b h (show p≤i by omega) (by omega) (by omega)
  rw [read_at _ (le_refl i),Nat.sub_self,b.h.a0,
    read_lt _ (show i<j by omega),read_lt _ (show i<S by omega),read_lt _ ic,
    show 2*p+i=n+y by omega] at g1
  have u1 := b.h.k3 ht ol (show i<n by omega) (by omega)
  have u2 := b.h.k3 ht ol (show i-p<n by omega) (by omega)
  have le := (enough_pay b.h (t:=n+y)).2.1 (by omega)
  have bound := v_cap b h (show d+y<q by omega)
  rw [read_lt _ (show y<d by omega)] at bound
  have dy := low_bit b.h ht (show d+y<q by omega)
  by_contra nt
  have eq : b.h.K.coeff (i-p)=b.h.b.A.coeff y := by
    rw [Side.K,show i-p=y by omega,inner_k h.hc b.h.raw.hu _ (by omega),
      read_lt _ (show y<c by omega),add_zero]
  omega
end G112Audit
#check G112Audit.v_cap
#print axioms G112Audit.v_cap
#check G112Audit.v_start
#print axioms G112Audit.v_start
