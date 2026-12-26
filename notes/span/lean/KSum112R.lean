import KRoom112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem k_tiny (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (sm : t<n) : (gain b.f).coeff t=read t (2*q) b.f.b.A := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  rcases lt_or_ge t (2*q) with u|u
  · rw [gain_low b.f ht _ u,read_lt _ u]
  have cm := h.hc.2.1
  have k : t-2*q<d := by omega
  have w := d_pair b h (gain_id b.f) (show t-2*q<m by omega) (by omega) (by omega)
  rw [read_low (k:=c) (gain_low b.f ht) (show 2*q+(t-2*q)<2*q+c by omega),
    read_lt _ k,read_lt _ (show t-2*q<d+l by omega),read_lt _ (show t-2*q<S by omega),
    read_lt _ (show t-2*q<2*d by omega),read_lt _ (show t-2*q<2*d+l by omega),
    read_lt _ (show t-2*q<d+S by omega),read_lt _ (show t-2*q<2*d+2*l by omega),
    read_lt _ (show t-2*q<q by omega),Nat.add_sub_of_le u] at w
  rw [read_at _ u]
  omega

theorem k_mirror (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (Y : ZP) (s : ℕ) :
    (W*Y).coeff (p+2*m-s) =
      read (p+2*m-s) q Y + read (p+2*m-s) (q+d) Y +
      read (p+2*m-s) (q+(d+l)) Y + read (p+2*m-s) (q+S) Y := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  rw [emit (h.data.back b) b.h.raw.hv dp (by omega) (by omega),
    show S-c=d+l by omega]
  simp only [add_mul,coeff_add,G105.read]

theorem k_sum (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) :
    (W*gain b.f).coeff (p+2*m)=
      (gain b.f).coeff (2*p+S)+(gain b.f).coeff (2*p+j)+read c (2*r) b.f.b.A := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨xr,ce,jm,sm,dp0,lt1,lt2,lt3,l4,cq1⟩ := k_room b h jq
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
#check G112Audit.k_tiny
#print axioms G112Audit.k_tiny
#check G112Audit.k_mirror
#print axioms G112Audit.k_mirror
#check G112Audit.k_sum
#print axioms G112Audit.k_sum
