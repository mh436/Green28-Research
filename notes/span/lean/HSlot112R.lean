import HBand112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

set_option maxHeartbeats 650000 in
theorem h_slot (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (mg : q+d<2*c) (ls : d+l<c) :
    2*r≥c ∧ b.f.B.coeff (2*r-c)=1 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨ce,jq,jc,xr,xc,lp,lc,le,em,jm,pc,orq⟩ := h_band b h mg
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  have dn := d_mid b h ls le
  have ub := (small_mark b.f hs (show p+x+l<S+p by omega)).2
  have goal := (enough_pay b.f (t:=n+l)).2.1 (d_mid b h ls le)
  have x0 := d_x b h (by omega)
  have v := b.f.frow hs (d_low b h) (show n+l<p+min j m+(p+min j m) by omega) (by omega)
  have e : Low (2*p+min j m) (err p U V) := by
    rw [err,show 2*p+min j m=p+(p+min j m) by omega]
    exact (lowX p).prod (d_low b h)
  have fee := e_error b h b.f.b.A (show p+x+l<2*m-c by omega)
  rw [show 2*p+(p+x+l)=n+l by omega,read_lt _ em,read_at _ (show j≤p+x+l by omega),
    show p+x+l-j=p+x-c by omega,(h_zero b h (by omega)).2] at fee
  rw [read_at _ (show 2*p≤n+l by omega), read_at _ (show 3*p≤n+l by omega),
    show n+l-3*p=x+l by omega, read_low (e.right _) (by omega)] at v
  have zero := low_bank_zero b.f hs lp (G112.avoid b vj vc (by omega) x0 (by omega))
  have z : b.f.K.coeff (x+l)=0 := by
    rw [Side.K,inner_k h.hc b.f.raw.hu _ (by omega),zero,read_lt _ lc,add_zero]
  rw [eqpay,coeff_sub] at goal
  have y := b.f.k3 hs lo (show n+l-2*p<n by omega) (by omega)
  obtain ⟨u,w,t⟩ := mark_is b.f hs (show p+x+l<S+p by omega) (k:=S) (by omega)
  rw [show 2*r-c=u by omega]
  exact ⟨by omega,t⟩

theorem h_disjoint (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (mg : q+d<2*c) :
    (c≤2*r ∧ j≤q ∧ d+l<c ∧ b.f.B.coeff (2*r-c)=1) ∨
    (2*r<c ∧ q<j ∧ 0<x ∧ c+d≤q ∧ j≤p+d ∧ r<d ∧ c≤d+l) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨ce,jq,jc,xr,xc,lp,lc,le,em,jm,pc,orq⟩ := h_band b h mg
  have bracket := h_bracket b h mg
  rcases lt_or_ge (d+l) c with dl|dl
  · have z := h_slot b h mg dl
    exact .inl ⟨z.1,by rcases bracket with a|a <;> omega,dl,z.2⟩
  right
  rcases bracket with a|a
  · omega
  exact ⟨by omega,a.1,a.2.1,a.2.2.1,a.2.2.2.1,a.2.2.2.2.1,dl⟩
end G112Audit
#check G112Audit.h_slot
#print axioms G112Audit.h_slot
#check G112Audit.h_disjoint
#print axioms G112Audit.h_disjoint
