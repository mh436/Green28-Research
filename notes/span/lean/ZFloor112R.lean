import ZTriple112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem z_two (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) (mg : d+l≤c) (yj : j=p+x+y) :
    2≤(eqpay b.f).coeff (n+y) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨xr,ce,jm,sm,dp0,lt1,lt2,lt3,l4,cq1⟩ := k_room b h jq
  obtain ⟨yp,yr,yl,dy,dyc,dm,dy2,dy3,ay,yq⟩ := z_width b h jq mg yj
  have z := b.f.frow hs (d_low b h) (show n+y<p+min j m+(p+min j m) by omega) (by omega)
  have low : Low (2*p+j) (err p U V) := by
    rw [err,show 2*p+j=p+(p+j) by omega]
    exact (lowX p).prod ((d_low b h).mono (by omega))
  have e := e_error b h b.f.b.A (show j<2*m-c by omega)
  rw [read_at _ (le_refl j),Nat.sub_self,b.f.a0,read_lt _ (show j<S by omega),
    read_lt _ jm,show 2*p+j=n+y by omega] at e
  rw [read_low (k:=p) (low.right _) (show n+y<2*p+j+p by omega)] at z
  have k1 := (board_bits b.f hs lo (show n+y<2*p+n by omega) (by omega)).1
  have k2 := (board_bits b.f hs lo (show n+y<3*p+n by omega) (by omega)).1
  rw [eqpay,coeff_sub]
  omega

set_option maxHeartbeats 500000 in
theorem z_budget (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) (mg : d+l≤c) (yj : j=p+x+y) :
    b.f.b.A.coeff (d+y)=0 ∧ b.f.b.A.coeff y=0 ∧
      read (2*d+y) (d+l) b.f.b.A=0 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨xr,ce,jm,sm,dp0,lt1,lt2,lt3,l4,cq1⟩ := k_room b h jq
  obtain ⟨yp,yr,yl,dy,dyc,dm,dy2,dy3,ay,yq⟩ := z_width b h jq mg yj
  have a := z_cube b h jq mg yj
  have v := h_flip b.f ht (heavy_quiet h.hc b.f.raw.hu) (show p+2*m<3*q+2*c by omega)
  have z := k_stash b h jq (le_refl _)
  have f := h_cap b h
  have t := h_credits b h lt1 lt2 lt3 (show 2*d+y+2*q≤p+2*m by omega)
  have f1 := (low_bit b.f hs dy).1
  have f2 := (low_bit b.f hs (show y<p by omega)).1
  have f3 := (small_mark b.f hs (show y<d+p by omega)).1
  have f4 := (small_mark b.f hs (show 2*d+y<d+l+p by omega)).1
  have h0 : (U*(b.f.H-b.f.K)).coeff (p+2*m)+read (2*d+y) c b.f.b.A≤2 := by
    rcases le_or_gt S q with u|u
    · rw [read_lt _ (yq u)];omega
    have pos : 0<b.f.B.coeff p := by rw [(b.f.b0 hs).2.2];linarith only [b.f.raw.lt]
    have cap := count_reflected b.f h.data.sym pos
    rw [deg,h_table b h,k_forbid b h jq,read_lt _ u] at cap
    have := (small_mark b.f hs (show 2*d+y<c+p by omega)).2
    have u0 := (small_mark b.f hs (show q+d<j+p by omega)).2
    omega
  omega
end G112Audit
#check G112Audit.z_two
#print axioms G112Audit.z_two
#check G112Audit.z_budget
#print axioms G112Audit.z_budget
