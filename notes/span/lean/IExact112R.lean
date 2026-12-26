import IPin112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

set_option maxHeartbeats 620000 in
theorem i_pins (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) : b.f.B.coeff (l-r-i)=1 ∧
    b.f.F.coeff (p+2*m-2*c)=0 ∧
    ((W^2-V^2)*b.f.K).coeff (p+2*m) = -2 ∧
    (W^3*b.f.b.A).coeff (p+2*m)=6 := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have bound := board_i b h
  have eq := bound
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
  have e := ledger b.f
  have e' := congrArg (fun P : ZP => P.coeff (p+2*m)) e
  dsimp only at e'
  rw [coeff_sub,coeff_add,coeff_neg,cube_pin b h] at e'
  have t := sharp_sums b h
  have j0 := cube_right b h
  have sl : (U^2*(b.f.F-b.f.H)).coeff (p+2*m) ≥ -3 := by
    rw [heavy_square h.hc b.f.raw.hu low (by omega),
      read_at _ (show c≤p+2*m by omega),show p+2*m-c=p+(2*m-c) by omega,
      read_at _ (show m≤p+2*m by omega),show p+2*m-m=p+m by omega,
      read_at _ (show 2*m-c≤p+2*m by omega),show p+2*m-(2*m-c)=p+c by omega,
      read_at _ (show 2*c≤p+2*m by omega),
      read_at _ (show c+m≤p+2*m by omega),show p+2*m-(c+m)=p+m-c by omega]
    omega
  have room := span_i b h
  obtain ⟨_,_,_,_,_⟩ := i_lock b h
  have str : 1≤b.f.b.A.coeff (l-r-i) := by omega
  obtain ⟨one,hit⟩ := (b.f.lowBit hs (show l-r-i<p by omega)).resolve_left (by omega)
  refine ⟨hit,?_,by omega,by omega⟩
  have neg : (b.f.F-b.f.H).coeff (p+2*m-2*c) = -1 := by
    have nn : (U^2*(b.f.F-b.f.H)).coeff (p+2*m) ≤ -3 := by omega
    rw [heavy_square h.hc b.f.raw.hu low (by omega),
      read_at _ (show c≤p+2*m by omega),show p+2*m-c=p+(2*m-c) by omega,
      read_at _ (show m≤p+2*m by omega),show p+2*m-m=p+m by omega,
      read_at _ (show 2*m-c≤p+2*m by omega),show p+2*m-(2*m-c)=p+c by omega,
      read_at _ (show 2*c≤p+2*m by omega),
      read_at _ (show c+m≤p+2*m by omega),show p+2*m-(c+m)=p+m-c by omega] at nn
    omega
  rw [coeff_sub] at neg
  have := b.f.bf (p+2*m-2*c)
  have := b.f.bh (p+2*m-2*c)
  omega
end G112Audit
#check G112Audit.i_pins
#print axioms G112Audit.i_pins
