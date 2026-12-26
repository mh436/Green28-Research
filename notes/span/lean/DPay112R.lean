import DLong112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem core_high (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : q<j) :
    (gain b.h).coeff (n+q) ≤ 4 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have calc1 := b.h.hrow hs (d_low b h) (same U (n+q+m+j+1)) (by omega)
    (show n+q<p+min j m+(p+min j m) by omega) (by omega) (by omega)
  rw [sub_self,zero_mul,coeff_zero] at calc1
  have e := core_limit b h.data h.alpha h.short
  rw [gain,coeff_sub]
  omega

theorem d_long_void (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) :
    b.h.b.A.coeff (q+d-c)=0 ∧ b.h.b.A.coeff (q-c)=0 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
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

theorem long_coupon (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : q<j) (margin : q+d<2*c) :
    (eqpay b.h).coeff (n+q-c) = read (q-c) d b.h.b.A := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨z,v⟩ := d_long_void b h
  have a := d_pair b h (charge_eq b.h) (show q+d-c<m by omega) (by omega) (by omega)
  rw [read_low (k:=c) (gap_pay (charge_eq b.h) b.h.raw.u ht.low)
      (show 2*q+(q+d-c)<2*q+c by omega),
    z,read_at _ (show d≤q+d-c by omega),show q+d-c-d=q-c by omega,v,
    read_lt _ (show q+d-c<d+l by omega),read_lt _ (show q+d-c<S by omega),
    read_change _ (y:=d) (j:=q-c) (show q+d-c+d=q-c+2*d by omega),
    read_lt _ (show q+d-c<2*d+l by omega),read_lt _ (show q+d-c<d+S by omega),
    read_lt _ (show q+d-c<2*d+2*l by omega),read_lt _ (show q+d-c<q by omega),
    show 2*q+(q+d-c)=n+q-c by omega] at a
  omega
end G112Audit
#check G112Audit.core_high
#print axioms G112Audit.core_high
#check G112Audit.d_long_void
#print axioms G112Audit.d_long_void
#check G112Audit.long_coupon
#print axioms G112Audit.long_coupon
