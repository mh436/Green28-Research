import SLength112R
import SBill112R
import VEnd112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem s_width (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) (eu : 2*m=2*p+2*q+u) :
    0<x ∧ c+y<q ∧ u<l ∧ u<d+x ∧ u<p ∧ u<2*d ∧ u≤2*r+4 ∧
    q+(d+l)<i+c+p ∧ p+m<2*q+c ∧ u<d+l ∧ 3*p+u<p+m+q ∧ p+u<j := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  obtain ⟨xx,ky⟩ := v_long b h big
  have lc := s_length b h big
  exact ⟨xx,ky,by omega,by omega,by omega,by omega,by omega,by omega,by omega,
    by omega,by omega,by omega⟩

theorem s_z (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) : b.f.B.coeff z=1 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have t0 := s_marker b h
  rw [read_lt _ (show c<j by omega),add_zero,
    read_at _ ic.le,show c-i=z by omega] at t0
  exact ((b.f.lowBit h.data.cut.hs (show z<p by omega)).resolve_left
    (t0.trans_ne one_ne_zero)).2

theorem s_five (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) (no : b.f.b.A.coeff y=0) : p+5≤c := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have xx := (v_long b h big).1
  have ux := low_bank_one b.f hs (show x<p by omega) (s_x b h (by omega))
  have uz := low_bank_one b.f hs (show z<p by omega) (s_z b h big)
  have uxz := low_bank_one b.f hs (show x+z<p by omega) (s_tag b h big)
  have ne1 : x≠y := fun eq => by rw [eq,no] at ux;omega
  have ne2 : z≠y := fun eq => by rw [eq,no] at uz;omega
  have ne3 : x+z≠y := fun eq => by rw [eq,no] at uxz;omega
  omega
end G112Audit
#check G112Audit.s_width
#print axioms G112Audit.s_width
#check G112Audit.s_z
#print axioms G112Audit.s_z
#check G112Audit.s_five
#print axioms G112Audit.s_five
