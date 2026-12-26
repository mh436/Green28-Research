import IBudget112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem blank_board (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) : (U^2 * eqpay b.f).coeff (p+2*m)=0 := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨w,_,_,_,_,off⟩ := i_lock b h
  obtain ⟨g,_,xx,yy⟩ := paid_top b h
  obtain ⟨va,zb⟩ := closed_ledger b.f off
  obtain ⟨ua,za⟩ := closed_ledger b.f (i_pins b h).2.1
  have z₁ : (eqpay b.f).coeff (p+m)=0 := by
    refine one_ledger b.f _ (.inr ?_)
    rw [real_full b.f h.hc,yy,real_at _ (show c≤p+m by omega),zb,
      real_at _ (show m≤p+m by omega),Nat.add_sub_cancel,(b.f.b0 hs).2.2,
      real_before _ (show p+m<2*m-c by omega),real_before _ (show p+m<2*m by omega)]
    ring
  have z₂ : (eqpay b.f).coeff (p+(2*m-c))=0 := by
    refine one_ledger b.f _ (.inr ?_)
    rw [real_full b.f h.hc,xx,real_at _ (show c≤p+(2*m-c) by omega),
      show p+(2*m-c)-c=p+2*m-2*c by omega,za,real_at _ (show m≤p+(2*m-c) by omega),
      show p+(2*m-c)-m=p+m-c by omega,zb,real_at _ (show 2*m-c≤p+(2*m-c) by omega),
      Nat.add_sub_cancel,(b.f.b0 hs).2.2,real_at _ (show 2*m≤p+(2*m-c) by omega),
      show p+(2*m-c)-2*m=p-c by omega,(budget_cp b h).2]
    ring
  have low := gap_pay (charge_eq b.f) b.f.raw.u hs.low
  rw [heavy_square h.hc b.f.raw.hu low (by omega),g,
    read_at _ (show c≤p+2*m by omega),show p+2*m-c=p+(2*m-c) by omega,z₂,
    read_at _ (show m≤p+2*m by omega),show p+2*m-m=p+m by omega,z₁,
    read_low low (show p+2*m<2*p+(2*m-c) by omega),
    read_at _ (show 2*c≤p+2*m by omega),ua,
    read_at _ (show c+m≤p+2*m by omega),show p+2*m-(c+m)=p+m-c by omega,va]
  norm_num
end G112Audit
#check G112Audit.blank_board
#print axioms G112Audit.blank_board
