import NPay112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem n_solo (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) : b.h.B.coeff (q+d)=1-b.h.a := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  have zd : b.h.b.A.coeff d=0 := high_fill b.rev ht wq wd (by omega) dp
  have eq := w_account b h d
  rw [bank_bit_zero b.h ht (by omega) zd,real_at _ (le_refl d),Nat.sub_self,
    b.h.raw.b,real_before _ (show d<d+l by omega),real_before _ (show d<S by omega)] at eq
  apply solo_w b.h ht h.hc (by omega)
  linarith only [eq]

theorem n_exact (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) : 2*m<p+c+2*q := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨cp,clt,jc,cd⟩ := n_gap b h
  by_contra! e
  have a := w_account b h q
  rw [show d+l=q by omega,real_at _ (le_refl q),Nat.sub_self,b.h.raw.b,
    (b.h.b0 ht).2.2] at a
  have z := b.h.part ((h.hc.2.2.2 c).mpr (by omega)) (show c≤q+q by omega)
  rw [show q+q-c=q+d by omega,n_solo b h] at z
  have x1 := mul_nonneg b.h.raw.pos.le (real_nonneg b.h q d)
  have x2 := mul_nonneg b.h.raw.pos.le (real_nonneg b.h q S)
  have x3 := mul_pos b.h.raw.pos (sub_pos.mpr b.h.raw.lt)
  linarith only [a,z,x1,x2,x3,(b.h.cost (q+q)).2.2]

theorem n_room (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) :
    c<p ∧ c<p+x ∧ j<m ∧ S<m ∧ d<p ∧ p+2*m<3*p+2*q ∧
    2*m<p+c+2*q ∧ m<2*q ∧ p+2*m<4*q+d ∧ c<p+2*r := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cp,clt,jc,cd⟩ := n_gap b h
  have lim := n_exact b h
  exact ⟨cp,by omega,by omega,by omega,by omega,by omega,lim,by omega,by omega,by omega⟩
end G112Audit
#check G112Audit.n_solo
#print axioms G112Audit.n_solo
#check G112Audit.n_exact
#print axioms G112Audit.n_exact
#check G112Audit.n_room
#print axioms G112Audit.n_room
