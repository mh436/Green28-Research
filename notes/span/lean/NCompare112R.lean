import NExact112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem n_stash (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (lt : t≤p+2*m) : 0≤(W^2*b.f.b.A).coeff t := by
  obtain ⟨cp,ce,jm,sm,dp0,lt1,lt2,lt3,l4,cq1⟩ := n_room b h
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

theorem n_compare (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (lt : t≤p+2*m) :
    (W*gain b.f).coeff t≤(U*gain b.f).coeff t+read t (4*q) b.f.b.A := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cp,ce,jm,sm,dp0,lt1,lt2,lt3,l4,cq1⟩ := n_room b h
  have e := k_shift b.f h.data.cut.ht ((heavy_quiet h.hc b.f.raw.hu).mono dc.le)
    (wStart b h.data) (show t<4*q+d by omega)
  have a := n_stash b h lt
  omega

theorem n_sum (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) :
    (W*gain b.f).coeff (p+2*m)=
      (gain b.f).coeff (2*p+S)+(gain b.f).coeff (2*p+j)+read c (2*r) b.f.b.A := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cp,ce,jm,sm,dp0,lt1,lt2,lt3,l4,cq1⟩ := n_room b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have v := k_mirror b h (gain b.f) 0
  rw [Nat.sub_zero,
    read_at _ (show q≤p+2*m by omega),show p+2*m-q=2*p+S by omega,
    read_at _ (show q+d≤p+2*m by omega),show p+2*m-(q+d)=2*p+j by omega,
    read_at _ (show q+(d+l)≤p+2*m by omega),show p+2*m-(q+(d+l))=2*p+c by omega,
    k_tiny b h (show 2*p+c<n by omega),
    read_change _ (show 2*p+c+2*r=c+2*q by omega),
    read_low (k:=q+S) (gain_low b.f ht) (show p+2*m<2*q+(q+S) by omega),add_zero] at v
  exact v
end G112Audit
#check G112Audit.n_stash
#print axioms G112Audit.n_stash
#check G112Audit.n_compare
#print axioms G112Audit.n_compare
#check G112Audit.n_sum
#print axioms G112Audit.n_sum
