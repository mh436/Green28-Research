import NFloor112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem n_limit (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) : c+d≤q := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have jq := m_short b h
  by_contra! bad
  have v := core_high b h jq
  have z := n_tally b h jq
  have a := n_coupon b h jq bad
  have a0 := n_floor b h bad
  have pay := (enough_pay b.h (t:=n+q)).2.2
  have v1 := (board_bits b.h ht ol (show q<l+n by omega) (by omega)).1
  have v2 := (board_bits b.h ht ol (show q<d+l+n by omega) (by omega)).1
  have v3 := (board_bits b.h ht ol (show q<d+2*l+n by omega) (by omega)).1
  have v4 := b.h.k3 ht ol (show q-d<n by omega) (by omega)
  omega

theorem n_gap (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) : c<p ∧ c<d+l ∧ j≤2*c ∧ c+d≤q := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have jq := m_short b h
  have z := h_end b h
  have cd := n_limit b h
  have cp : c<p := by
    by_contra! pc
    have uc : U.coeff p=1 := (h.hc.2.2.2 p).mpr (by omega)
    exact zero_ne_one ((G109.heavyOnly b.f.raw uc).symm.trans h.data.cut.hs.at_s)
  have clt : c<d+l := by omega
  exact ⟨cp,clt,(m_kill b h cp clt).1,cd⟩
end G112Audit
#check G112Audit.n_limit
#print axioms G112Audit.n_limit
#check G112Audit.n_gap
#print axioms G112Audit.n_gap
