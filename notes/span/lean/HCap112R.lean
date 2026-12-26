import HArray112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem h_side (b : Bridge U V U W) (hs : First p V) (vi : V.coeff i=1)
    (vj : V.coeff j=1) (dif : j=i+d) (pos : 0<d) (lim : t+d<k+p)
    (z : read t k b.f.b.A=1) :
    read (t+d) k b.f.b.A=0 ∧ read t (k+d) b.f.b.A=0 := by
  obtain ⟨u,w,a⟩ := mark_is b.f hs (show t<k+p by omega) z
  constructor
  · rcases every_read b.f hs lim with no|⟨_,y,r0,sy⟩
    · exact no
    exact False.elim ((G112.avoid b vj vi (by omega) a (show j+u=i+y by omega)) sy)
  rcases every_read b.f hs (show t<k+d+p by omega) with no|⟨_,y,r0,sy⟩
  · exact no
  exact False.elim ((G112.avoid b vi vj (by omega) a (show i+u=j+y by omega)) sy)

theorem h_cap (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) :
    (U*(b.f.H-b.f.K)).coeff (p+2*m)≤2 ∧
    (q<j → (U*(b.f.H-b.f.K)).coeff (p+2*m)≤1) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  have pos : 0<b.f.B.coeff p := by rw [(b.f.b0 hs).2.2];linarith only [b.f.raw.lt]
  have z := count_reflected b.f h.data.sym pos
  rw [deg,h_table b h] at z
  have le := (small_mark b.f hs (show q+d<j+p by omega)).2
  have lt := (small_mark b.f hs (show q<S+p by omega)).2
  constructor
  · rcases every_read b.f hs (show q<j+p by omega) with no|⟨yes,_⟩
    · omega
    have e := h_side b hs vj vs (show p+S=p+j+d by omega) dp (show q+d<j+p by omega) yes
    rw [←sd] at e
    omega
  intro jq
  rw [read_lt _ jq, read_lt _ (show q<S by omega)] at z
  omega
end G112Audit
#check G112Audit.h_side
#print axioms G112Audit.h_side
#check G112Audit.h_cap
#print axioms G112Audit.h_cap
