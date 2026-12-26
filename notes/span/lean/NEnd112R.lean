import NTwo112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem n_sigma (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) : read (q+d) j b.f.b.A=1 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have jq := m_short b h
  obtain ⟨cp,ce,jm,sm,dp0,lt1,lt2,lt3,l4,cq1⟩ := n_room b h
  have pos : 0<b.f.B.coeff p := by rw [(b.f.b0 hs).2.2];linarith only [b.f.raw.lt]
  have cap := count_reflected b.f h.data.sym pos
  rw [deg,h_table b h,read_lt _ jq,read_lt _ (show q<S by omega)] at cap
  have a := n_compare b h (le_refl (p+2*m))
  rw [n_sum b h,gain] at a
  have kj := (n_two b h (t:=j) (.inl rfl)).1
  have ks := (n_two b h (t:=S) (.inr rfl)).1
  unfold gain at kj ks
  have w := (small_mark b.f hs (show c<2*r+p by omega)).1
  have z := (small_mark b.f hs (show q+d<j+p by omega)).2
  have b0 := (small_mark b.f hs (show p+2*m<4*q+p by omega)).2
  omega

theorem no_match (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) : False := by
  obtain ⟨cp,clt,jc,cd⟩ := n_gap b h
  exact m_no b h cp clt (n_sigma b h)

theorem no_equal (b : Bridge U V U W) (h : Data U V W p q n d c j S)
    (hc : Heavy U c m) (alpha : (err p U V).coeff n=0) (small : U.natDegree<4*q+5) :
    False := by
  have l := h.ij
  have r := h.cut.st
  have v := (zero_delay b h.cut h.beta alpha).1
  have an := h.at_n
  exact no_match b (l:=j-c) (r:=q-p) (x:=n-3*p)
    ⟨h,hc,alpha,small,by omega,by omega,by omega⟩
end G112Audit
#check G112Audit.n_sigma
#print axioms G112Audit.n_sigma
#check G112Audit.no_match
#print axioms G112Audit.no_match
#check G112Audit.no_equal
#print axioms G112Audit.no_equal
