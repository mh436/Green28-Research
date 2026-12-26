import ICubes112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem board_bits (f : Side U V U W) (hs : First p V)
    (lo : Low n (err p U V)) (hi : t<k+n) (bd : t<k+3*p) :
    0≤read t k f.K ∧ read t k f.K≤1 := by
  rcases le_or_gt k t with a|a
  · rw [read_at _ a]
    have := f.k3 hs lo (show t-k<n by omega) (by omega)
    omega
  rw [read_lt _ a];omega

theorem board_sums (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) :
    -3≤((W^2-V^2)*b.f.K).coeff (p+2*m) := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_i b h
  have room := span_i b h
  let t := p+2*m-n
  have top : t=p+2*m-n := rfl
  have eq := shift_square b h b.f.K (show n≤p+2*m by omega)
  have k0 := kernel_zero b ws b.f.raw.b
  rw [Nat.add_zero] at k0
  rw [show p+2*m-2*p=q+S by omega,k0,
    show p+2*m-2*q=p+2*d+r+l by omega] at eq
  have m0 := b.f.k3 hs lo (show p+2*d+r+l<n by omega) (by omega)
  have k1 := (board_bits b.f hs lo (show t<d+n by omega) (by omega)).1
  have k2 := (board_bits b.f hs lo (show t<d+2*l+n by omega) (by omega)).1
  have k3 := (board_bits b.f hs lo (show t<d+2*j+n by omega) (by omega)).1
  have k4 := (board_bits b.f hs lo (show t<i+n by omega) (by omega)).2
  have k5 := (board_bits b.f hs lo (show t<i+2*l+n by omega) (by omega)).2
  have k6 := (board_bits b.f hs lo (show t<i+2*(l+d)+n by omega) (by omega)).2
  dsimp only [t] at k1 k2 k3 k4 k5 k6
  omega

theorem ledger (f : Side U V U W) :
    U^2*(f.F-f.H)= -((W^2-V^2)*f.K)+V^3*f.b.A-W^3*f.b.A := by
  have v := charge_eq f
  have w := gain_id f
  unfold eqpay Side.K at v
  unfold gain Side.K at w
  unfold Side.K
  linear_combination v - w

theorem board_i (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) : (U^2*(b.f.F-b.f.H)).coeff (p+2*m) ≤ -2 := by
  rw [ledger,coeff_sub,coeff_add,coeff_neg]
  have v := board_sums b h
  have w := cube_left b h
  have z := cube_right b h
  omega
end G112Audit
#check G112Audit.board_bits
#print axioms G112Audit.board_bits
#check G112Audit.board_sums
#print axioms G112Audit.board_sums
#check G112Audit.ledger
#print axioms G112Audit.ledger
#check G112Audit.board_i
#print axioms G112Audit.board_i
