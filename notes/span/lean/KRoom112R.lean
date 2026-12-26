import KLinear112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem k_room (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) :
    x<r ∧ c<p+x ∧ j<m ∧ S<m ∧ d<p ∧ p+2*m<3*p+2*q ∧
    2*m<p+c+2*q ∧ m<2*q ∧ p+2*m<4*q+d ∧ c<p+2*r := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have ce := (h_zero b h (by omega)).1
  exact ⟨by omega,ce,by omega,by omega,by omega,by omega,by omega,by omega,by omega,by omega⟩

theorem k_stash (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) (lt : t≤p+2*m) : 0≤(W^2*b.f.b.A).coeff t := by
  obtain ⟨xr,ce,jm,sm,dp0,lt1,lt2,lt3,l4,cq1⟩ := k_room b h jq
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have nn (i : ℕ) : 0≤W.coeff i := by have := b.h.raw.hv i;omega
  have sqn (i : ℕ) : 0≤(W^2).coeff i := by
    rw [sq]
    exact nonneg_prod nn (fun k _ => nn k)
  have z : Low (q+q) (W^2) := by
    rw [sq]
    exact ht.low.prod ht.low
  exact mul_nn_early sqn z (fun j bd => h_credits b h lt1 lt2 lt3 (by omega))

theorem k_compare (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) (lt : t≤p+2*m) :
    (W*gain b.f).coeff t≤(U*gain b.f).coeff t+read t (4*q) b.f.b.A := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨xr,ce,jm,sm,dp0,lt1,lt2,lt3,l4,cq1⟩ := k_room b h jq
  have e := k_shift b.f h.data.cut.ht ((heavy_quiet h.hc b.f.raw.hu).mono dc.le)
    (wStart b h.data) (show t<4*q+d by omega)
  have a := k_stash b h jq lt
  omega
end G112Audit
#check G112Audit.k_room
#print axioms G112Audit.k_room
#check G112Audit.k_stash
#print axioms G112Audit.k_stash
#check G112Audit.k_compare
#print axioms G112Audit.k_compare
