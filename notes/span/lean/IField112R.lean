import IPivot112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

set_option maxHeartbeats 520000 in
theorem pivot_i (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) :
    p+c≤m ∧ (b.f.F-b.f.H).coeff (p+m-c) = -1 ∧
    (b.f.F-b.f.H).coeff (p+m)=0 ∧ (b.f.F-b.f.H).coeff (p+(2*m-c))=0 := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have eq := board_i b h
  have low := compare_gap b.f hs ht
  rw [min_eq_left (show 2*p≤2*q by omega)] at low
  rw [heavy_square h.hc b.f.raw.hu low (by omega),
    read_at _ (show c≤p+2*m by omega),show p+2*m-c=p+(2*m-c) by omega,
    read_at _ (show m≤p+2*m by omega),show p+2*m-m=p+m by omega,
    read_at _ (show 2*m-c≤p+2*m by omega),show p+2*m-(2*m-c)=p+c by omega,
    read_at _ (show 2*c≤p+2*m by omega),
    read_at _ (show c+m≤p+2*m by omega),show p+2*m-(c+m)=p+m-c by omega] at eq
  have a := delta_pos b.f hs ((h.hc.2.2.2 (2*m)).mpr (by omega))
  have y := delta_pos b.f hs ((h.hc.2.2.2 (2*m-c)).mpr (by omega))
  have z := delta_pos b.f hs ((h.hc.2.2.2 m).mpr (by omega))
  have x := delta_pos b.f hs ((h.hc.2.2.2 c).mpr (by omega))
  have u : ∀ t, -1≤(b.f.F-b.f.H).coeff t := by
    intro t
    rw [coeff_sub]
    have := b.f.bf t
    have := b.f.bh t
    omega
  have := u (p+2*m-2*c)
  have := u (p+m-c)
  refine ⟨?_,by omega,by omega,by omega⟩
  by_contra! sm
  have := low (p+m-c) (by omega)
  omega
end G112Audit
#check G112Audit.pivot_i
#print axioms G112Audit.pivot_i
