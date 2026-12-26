import ZFloor112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem z_drive (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) (mg : d+l≤c) (yj : j=p+x+y) :
    x=0 ∧ d≤y ∧ c<2*r ∧ y+d<l ∧ 2*d+y<c := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨xr,ce,jm,sm,dp0,lt1,lt2,lt3,l4,cq1⟩ := k_room b h jq
  obtain ⟨yp,yr,yl,dy,dyc,dm,dy2,dy3,ay,yq⟩ := z_width b h jq mg yj
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have u := h_end b h
  have a := z_two b h jq mg yj
  have z := (enough_pay b.f (t:=n+y)).2.2
  have s := z_middle b h jq mg yj
  obtain ⟨k1,k2,w⟩ := z_budget b h jq mg yj
  have yd : d≤y := by
    by_contra! no
    rw [read_lt _ no] at s
    omega
  have sq : S≤q := by rcases (k_budget b h jq).2.2.2.2 with a|a <;> omega
  have c0 : c≤2*r := by omega
  have lt : c<2*r := by
    by_contra! eq
    rw [show d+l=2*d+y by omega,read_at _ (le_refl (2*d+y)),
      Nat.sub_self,b.f.a0] at w
    omega
  have e : x=0 := by
    by_contra! x0
    have := f_gap b h (by omega) (by omega) (by omega)
    omega
  exact ⟨e,yd,lt,by omega,yq sq⟩
end G112Audit
#check G112Audit.z_drive
#print axioms G112Audit.z_drive
