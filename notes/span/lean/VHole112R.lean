import VUpper112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem v_hole (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) : b.h.b.A.coeff (q-i)=0 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_s b h
  have ht := h.data.cut.ht
  have ol := h.data.cut.g
  have cv := (v_void b h).2
  have a := s_other b h (show p≤q by omega) (by omega) (by omega)
  rw [read_at _ (show i≤q by omega),read_lt _ (show q<j by omega),
    read_lt _ (show q<S by omega),read_at _ cq.le,cv,
    b.h.k2 ht ol (show q<n by omega) (by omega),(b.h.act_hit wq).1] at a
  have pos := b.h.k3 ht ol (show q-p<n by omega) (by omega)
  have pay := v_row b h (show d+(r-x)<c by omega) (by omega)
  rw [show n+(r-x)=2*p+q by omega] at pay
  have cap := v_cap b h (show d+(r-x)<q by omega)
  have more := (enough_pay b.h (t:=2*p+q)).2.1
  have bit := low_bit b.h ht (show q-i<q by omega)
  omega

theorem v_last (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) (bad : q≤c+y) (xp : 0<x) :
    (eqpay b.h).coeff (n+q-i)≤1 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have f := v_row b h (show d+(q-i)<c by omega) (by omega)
  rw [v_hole b h big,read_lt _ (show q-i<d by omega),
    show n+(q-i)=n+q-i by omega] at f
  have v := low_bit b.h h.data.cut.ht (show d+(q-i)<q by omega)
  omega
end G112Audit
#check G112Audit.v_hole
#print axioms G112Audit.v_hole
#check G112Audit.v_last
#print axioms G112Audit.v_last
