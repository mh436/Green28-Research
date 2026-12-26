import VStart112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem v_void (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) :
    b.h.b.A.coeff (q+d-c)=0 ∧ b.h.b.A.coeff (q-c)=0 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have v (k : ℕ) (wk : W.coeff k=1) (ck : c<k) (lt : k<q+c) :
      b.h.b.A.coeff (k-c)=0 := by
    apply low_bank_zero b.h ht (by omega)
    intro t
    have y := b.h.part ((h.hc.2.2.2 c).mpr (by omega)) ck.le
    rw [t] at y
    linarith only [y,(b.h.act_hit wk).2,b.h.raw.pos]
  exact ⟨v _ wd (by omega) (by omega),v _ wq cq (by omega)⟩

/-- Common square reading for q-c, q-i and r-x. -/
theorem v_row (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (tc : d+t<c) (tl : t<l) :
    (eqpay b.h).coeff (n+t)=b.h.b.A.coeff (d+t)+
      2*b.h.b.A.coeff t+read t d b.h.b.A := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have row := s_pair b h (charge_eq b.h) (show d+t<m by omega) (by omega) (by omega)
  rw [read_low (k:=c) (gap_pay (charge_eq b.h) b.h.raw.u h.data.cut.ht.low)
      (show 2*q+(d+t)<2*q+c by omega),
    read_at _ (show d≤d+t by omega),Nat.add_sub_cancel_left,
    read_lt _ (show d+t<d+l by omega),read_lt _ (show d+t<S by omega),
    read_change _ (show d+t+d=t+2*d by omega),
    read_lt _ (show d+t<2*d+l by omega),read_lt _ (show d+t<d+S by omega),
    read_lt _ (show d+t<2*d+2*l by omega),read_lt _ (show d+t<q by omega),
    show 2*q+(d+t)=n+t by omega] at row
  omega

theorem v_coupon (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) (bad : q≤c+y) :
    (eqpay b.h).coeff (n+q-c)=0 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  obtain ⟨nil1,nil2⟩ := v_void b h
  have u := v_row b h (show d+(q-c)<c by omega) (by omega)
  rw [show d+(q-c)=q+d-c by omega,nil1,nil2,
    read_lt _ (show q-c<d by omega),show n+(q-c)=n+q-c by omega] at u
  omega
end G112Audit
#check G112Audit.v_void
#print axioms G112Audit.v_void
#check G112Audit.v_row
#print axioms G112Audit.v_row
#check G112Audit.v_coupon
#print axioms G112Audit.v_coupon
