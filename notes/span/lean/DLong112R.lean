import DPair112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem d_x (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (xc : x<p) : b.f.B.coeff x=1 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have z := (zero_delay b h.data.cut h.data.beta h.alpha).2.2.2
  rw [read_at _ (show 3*p≤n by omega),show n-3*p=x by omega,Side.K,
    inner_k h.hc b.f.raw.hu _ (by omega),read_lt _ (show x<c by omega),add_zero] at z
  exact ((b.f.lowBit hs xc).resolve_left (z.trans_ne one_ne_zero)).2

theorem d_long (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (ec : p+x<c) : 2*q<c+j := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  by_contra! bad
  have zl := d_mid b h (by omega) (by omega)
  have goal := (enough_pay b.f (t:=n+l)).2.1 zl
  have x0 := d_x b h (by omega)
  have v := b.f.frow hs (d_low b h) (show n+l<p+min j m+(p+min j m) by omega) (by omega)
  have e : Low (2*p+min j m) (err p U V) := by
    rw [err,show 2*p+min j m=p+(p+min j m) by omega]
    exact (lowX p).prod (d_low b h)
  rw [read_at _ (show 2*p≤n+l by omega), read_at _ (show 3*p≤n+l by omega),
    show n+l-3*p=x+l by omega,(e.right _) _ (by omega),
    read_low (e.right _) (by omega)] at v
  have zero := low_bank_zero b.f hs (show x+l<p by omega)
    (G112.avoid b vj vc (by omega) x0 (by omega))
  have z : b.f.K.coeff (x+l)=0 := by
    rw [Side.K,inner_k h.hc b.f.raw.hu _ (by omega),zero,read_lt _ (show x+l<c by omega),add_zero]
  rw [eqpay,coeff_sub] at goal
  have := b.f.k3 hs lo (show n+l-2*p<n by omega) (by omega)
  omega
end G112Audit
#check G112Audit.d_x
#print axioms G112Audit.d_x
#check G112Audit.d_long
#print axioms G112Audit.d_long
