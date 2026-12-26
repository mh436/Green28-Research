import IExact112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem i_offset (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) : (b.f.F-b.f.H).coeff (p+2*m-2*c) = -1 := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have eq := ledger b.f
  have bound := congrArg (fun P : ZP => P.coeff (p+2*m)) eq
  dsimp only at bound
  obtain ⟨htg,_,g,k⟩ := i_pins b h
  have room := span_i b h
  rw [coeff_sub,coeff_add,coeff_neg,g,k,cube_pin b h,
    low_bank_one b.f hs (by omega) htg] at bound
  have boundq := bound
  have low := compare_gap b.f hs ht
  rw [min_eq_left (show 2*p≤2*q by omega)] at low
  rw [heavy_square h.hc b.f.raw.hu low (by omega),
    read_at _ (show c≤p+2*m by omega),show p+2*m-c=p+(2*m-c) by omega,
    read_at _ (show m≤p+2*m by omega),show p+2*m-m=p+m by omega,
    read_at _ (show 2*m-c≤p+2*m by omega),show p+2*m-(2*m-c)=p+c by omega,
    read_at _ (show 2*c≤p+2*m by omega),
    read_at _ (show c+m≤p+2*m by omega),show p+2*m-(c+m)=p+m-c by omega] at boundq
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
  omega

theorem i_offset_bound (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) :
    (U^2*(b.f.F-b.f.H)).coeff (p+2*m-c) ≤ -1 := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨_,f,_,v⟩ := pivot_i b h
  have z := i_offset b h
  have low := compare_gap b.f hs ht
  rw [min_eq_left (show 2*p≤2*q by omega)] at low
  rw [heavy_square h.hc b.f.raw.hu low (by omega),
    show p+2*m-c=p+(2*m-c) by omega,v,
    read_at _ (show c≤p+(2*m-c) by omega),show p+(2*m-c)-c=p+2*m-2*c by omega,z,
    read_at _ (show m≤p+(2*m-c) by omega),show p+(2*m-c)-m=p+m-c by omega,f,
    read_low low (show p+(2*m-c)<2*p+(2*m-c) by omega)]
  have := read_delta b.f (p+(2*m-c)) (2*c)
  have := read_delta b.f (p+(2*m-c)) (c+m)
  omega
end G112Audit
#check G112Audit.i_offset
#print axioms G112Audit.i_offset
#check G112Audit.i_offset_bound
#print axioms G112Audit.i_offset_bound
