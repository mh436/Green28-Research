import MEnd112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

set_option maxHeartbeats 600000 in
theorem n_tally (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : q<j) :
    (eqpay b.h).coeff (n+q)+2*(eqpay b.h).coeff (n+q-c)+(eqpay b.h).coeff (n+q-2*c) =
      6+2*read q l b.h.K+b.h.K.coeff (q-d)+
      2*read q (d+l) b.h.K+read q (d+2*l) b.h.K := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  let R := 1+X^d+X^(d+l)+(X^S:ZP)
  have w : W=X^q*R := by
    rw [emit (h.data.back b) b.h.raw.hv dp (by omega) (by omega),show S-c=d+l by omega]
    dsimp only [R]
    simp only [pow_add]
    ring
  have u := congrArg (fun P : ZP => P.coeff (n+q)) (charge_eq b.h)
  dsimp only at u
  have low := gap_pay (charge_eq b.h) b.h.raw.u ht.low
  rw [heavy_square h.hc b.h.raw.hu low (by omega),read_at _ (show c≤n+q by omega),
    read_low low (show n+q<2*q+m by omega),
    read_low low (show n+q<2*q+(2*m-c) by omega),
    read_at _ (show 2*c≤n+q by omega),read_low low (show n+q<2*q+(c+m) by omega),
    coeff_add,long_cube b h] at u
  have e : (W^2*b.h.K).coeff (n+q)=(R^2*b.h.K).coeff (q+d) := by
    refine (congrArg (fun Q : ZP => (Q^2*b.h.K).coeff (n+q)) w).trans ?_
    dsimp only
    rw [mul_pow,←pow_mul,mul_assoc,mul_comm (X^(q*2)),show n+q=q+d+q*2 by omega,
      coeff_mul_X_pow]
  have a := rho_square S d l (by omega) b.h.K (show q+d<d+l+S by omega)
  dsimp only at a
  rw [read_at _ (show d≤q+d by omega),Nat.add_sub_cancel,
    b.h.k2 ht ol (show q<n by omega) (by omega),(b.h.act_hit wq).1,
    b.h.k2 ht ol (show q+d<n by omega) (by omega),(b.h.act_hit wd).1,
    read_change _ (j:=q) (y:=l) (show q+d+l=q+(d+l) by omega),
    read_at _ (show 2*d≤q+d by omega),show q+d-2*d=q-d by omega,
    read_change _ (j:=q) (y:=d+l) (show q+d+(d+l)=q+(2*d+l) by omega),
    read_change _ (j:=q) (y:=d+2*l) (show q+d+(d+2*l)=q+(2*d+2*l) by omega),
    read_lt _ (show q+d<S by omega),read_lt _ (show q+d<d+S by omega)] at a
  change (R^2*b.h.K).coeff (q+d)=_ at a
  rw [←show b.h.K=U*b.h.b.A from rfl,e,a] at u
  omega
end G112Audit
#check G112Audit.n_tally
#print axioms G112Audit.n_tally
