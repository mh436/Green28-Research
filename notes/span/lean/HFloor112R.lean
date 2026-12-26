import HTriple112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem h_two (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (mg : q+d<2*c) (yj : j=p+x+y) :
    2≤(eqpay b.f).coeff (n+y) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨ce,jq,jc,xr,xc,lp,lc,le,em,jm,pc,orq⟩ := h_band b h mg
  obtain ⟨yp,yr,yl,dy,dyc,dm,dy2,dy3,ay,yq⟩ := h_width b h mg yj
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
theorem h_budget (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (mg : q+d<2*c) (yj : j=p+x+y) :
    b.f.b.A.coeff (d+y)=0 ∧ b.f.b.A.coeff y=0 ∧
      read (2*d+y) (d+l) b.f.b.A=0 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨ce,jq,jc,xr,xc,lp,lc,le,em,jm,pc,orq⟩ := h_band b h mg
  obtain ⟨yp,yr,yl,dy,dyc,dm,dy2,dy3,ay,yq⟩ := h_width b h mg yj
  have a := h_cube b h mg yj
  have v := h_flip b.f ht (heavy_quiet h.hc b.f.raw.hu) (show p+2*m<3*q+2*c by omega)
  have z := h_square b h mg
  have f := h_cap b h
  have t := h_prop b h mg (show 2*d+y+2*q≤p+2*m by omega)
  have f1 := (low_bit b.f hs dy).1
  have f2 := (low_bit b.f hs (show y<p by omega)).1
  have f3 := (small_mark b.f hs (show y<d+p by omega)).1
  have f4 := (small_mark b.f hs (show 2*d+y<d+l+p by omega)).1
  have h0 : (U*(b.f.H-b.f.K)).coeff (p+2*m)+read (2*d+y) c b.f.b.A≤2 := by
    rcases h_disjoint b h mg with u|u
    · rw [read_lt _ (yq u.1)];omega
    have := (small_mark b.f hs (show 2*d+y<c+p by omega)).2
    have lt := f.2 u.2.1
    omega
  omega
end G112Audit
#check G112Audit.h_two
#print axioms G112Audit.h_two
#check G112Audit.h_budget
#print axioms G112Audit.h_budget
