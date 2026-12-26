import IMiddle112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

set_option maxHeartbeats 500000 in
theorem sharp_sums (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) :
    -2≤((W^2-V^2)*b.f.K).coeff (p+2*m) := by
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
  have extra := mid_debit b h
  rw [read_at _ (show d≤p+2*m-n by omega),show p+2*m-n-d=q+l by omega] at eq
  omega

theorem cube_pin (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) :
    (V^3*b.f.b.A).coeff (p+2*m)=b.f.b.A.coeff (l-r-i) := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hlen := span_i b h
  have eq := cube_seven h.data.form b.f.raw.hv (by omega) ij (by omega)
    (show r+S<j+j by omega) (by omega) (by omega) b.f.b.A
  obtain ⟨a1,a2,a3,a4,a5⟩ := mask_void b h
  rw [show 3*p+(r+S)=p+2*m by omega,a1,
    read_at _ (show i≤r+S by omega),show r+S-i=r+d+l by omega,a2,
    read_at _ (show j≤r+S by omega),show r+S-j=r+d by omega,a3,
    read_at _ (show S≤r+S by omega),Nat.add_sub_cancel,a4,a5,
    read_lt _ (show r+S<i+j by omega)] at eq
  obtain ⟨_,a,_⟩ := i_lock b h
  rw [read_at _ (show 3*i≤r+S by omega),show r+S-3*i=l-r-i by omega] at eq
  omega
end G112Audit
#check G112Audit.sharp_sums
#print axioms G112Audit.sharp_sums
#check G112Audit.cube_pin
#print axioms G112Audit.cube_pin
