import KCuts112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem k_budget (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) :
    (gain b.f).coeff (2*p+j)=1 ∧ (gain b.f).coeff (2*p+S)=1 ∧
    read c (2*r) b.f.b.A=0 ∧ read (q+d) j b.f.b.A=1 ∧
    ((read q S b.f.b.A=1 ∧ S≤q) ∨
     (read (p+2*m) (4*q) b.f.b.A=1 ∧ 4*q≤p+2*m)) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨xr,ce,jm,sm,dp0,lt1,lt2,lt3,l4,cq1⟩ := k_room b h jq
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have pos : 0<b.f.B.coeff p := by rw [(b.f.b0 hs).2.2];linarith only [b.f.raw.lt]
  have cap := count_reflected b.f h.data.sym pos
  rw [deg,h_table b h,k_forbid b h jq] at cap
  have a := k_compare b h jq (le_refl (p+2*m))
  rw [k_sum b h jq,gain] at a
  have kj := (k_two b h jq (t:=j) (.inl rfl)).1
  have ks := (k_two b h jq (t:=S) (.inr rfl)).1
  unfold gain at kj ks ⊢
  have w := (small_mark b.f hs (show c<2*r+p by omega)).1
  have z := (small_mark b.f hs (show q+d<j+p by omega)).2
  rcases le_or_gt S q with u|u
  · have t0 := (small_mark b.f hs (show q<S+p by omega)).2
    rw [read_lt _ (show p+2*m<4*q by omega)] at a
    exact ⟨by omega,by omega,by omega,by omega,.inl ⟨by omega,u⟩⟩
  have b0 := (small_mark b.f hs (show p+2*m<4*q+p by omega)).2
  rw [read_lt _ u] at cap
  have v1 : read (p+2*m) (4*q) b.f.b.A=1 := by omega
  have lim : 4*q≤p+2*m := by
    by_contra! bad
    rw [read_lt _ bad] at v1
    omega
  exact ⟨by omega,by omega,by omega,by omega,.inr ⟨v1,lim⟩⟩
end G112Audit
#check G112Audit.k_budget
#print axioms G112Audit.k_budget
