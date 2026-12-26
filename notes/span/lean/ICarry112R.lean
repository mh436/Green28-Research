import IGates112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

set_option maxHeartbeats 600000 in
theorem offset_square (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) (one : b.f.B.coeff (l-r-c)=1) :
    ((W^2-V^2)*b.f.K).coeff (p+2*m-c) +
    (W^3*b.f.b.A).coeff (p+2*m-c) ≤ 3 := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨w,lg,pc,sr,hc,_⟩ := i_lock b h
  have v := (offset_cubes b h one).2
  have a := pin_rebate b hs lo wq (show 2*d+l-c<p by omega)
    (show q+(2*d+l-c)=p+2*d+r+l-c by omega) (by omega) (by omega)
  have z : read (l-c) d b.f.b.A + b.f.K.coeff (q+l-c) ≤ 1 := by
    rcases le_or_gt d (l-c) with t|t
    · rw [read_at _ t]
      exact pin_rebate b hs lo wd (by omega) (by omega) (by omega) (by omega)
    rw [read_lt _ t]
    have := b.f.k3 hs lo (show q+l-c<n by omega) (by omega)
    omega
  have paid := open_cell b.f vp (show 0<b.f.B.coeff (l-r-c) by rw [one];norm_num)
  rw [←b.f.k2 hs lo (by omega) (by omega)] at paid
  have u := shift_square b h b.f.K (show n≤p+2*m-c by omega)
  let t := p+2*m-c-n
  have top : t=p+2*m-c-n := rfl
  rw [show p+2*m-c-2*q=p+2*d+r+l-c by omega,show p+2*m-c-2*p=q+S-c by omega,
    read_at _ (show d≤p+2*m-c-n by omega),show p+2*m-c-n-d=q+l-c by omega,
    read_at _ (show i≤p+2*m-c-n by omega),show p+2*m-c-n-i=p+(l-r-c) by omega,paid] at u
  have z0 := b.f.k3 hs lo (show q+S-c<n by omega) (by omega)
  have z1 := (board_bits b.f hs lo (show t<d+2*l+n by omega) (by omega)).2
  have z2 := (board_bits b.f hs lo (show t<d+2*j+n by omega) (by omega)).2
  have z3 := (board_bits b.f hs lo (show t<i+2*l+n by omega) (by omega)).1
  have z4 := (board_bits b.f hs lo (show t<i+2*(l+d)+n by omega) (by omega)).1
  dsimp only [t] at z1 z2 z3 z4
  omega

theorem short_carry (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) : b.f.B.coeff (l-r-c)=0 := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have := span_i b h
  refine (b.f.below h.data.cut.hs (show l-r-c<p by omega)).1.resolve_right ?_
  intro one
  have v := (offset_cubes b h one).1
  have a := offset_square b h one
  have z := i_offset_bound b h
  rw [ledger,coeff_sub,coeff_add,coeff_neg] at z
  omega
end G112Audit
#check G112Audit.offset_square
#print axioms G112Audit.offset_square
#check G112Audit.short_carry
#print axioms G112Audit.short_carry
