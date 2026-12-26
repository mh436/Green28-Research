import LateZero112R
import LateRows112R
import LateDebt112R
import LateCredit112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l : ℕ}

theorem square_j (b : Bridge U V U W) (h : LateCase b p q n d i j S)
    (jl : j=i+l) :
    (six i j d*lag b.f).coeff (p+j-i)≤
      (lag b.f).coeff (p+l-d)-(lag b.f).coeff (p+l-i) := by
  have ij := h.data.ij
  have dp := h.data.pos
  have sd := h.data.endpt
  have ne := h.data.at_n
  have ni := h.align
  have max := h.budget
  have room := h.room
  have fi : V.coeff (p+i)=1 := (h.data.form _).mpr (by omega)
  have fj : V.coeff (p+j)=1 := (h.data.form _).mpr (by omega)
  have n2 : read (p+j-i) (d+2*l) (lag b.f)=0 := by
    rcases lag_to_coin b h (show p+j-i<d+2*l+p by omega) with z|⟨_,t,v,k⟩
    · exact z
    exact (G112.avoid b fj fi (by omega) h.mid.2 (k:=t) (by omega) k).elim
  have n3 : read (p+j-i) (d+2*j) (lag b.f)=0 := by
    rcases lag_to_coin b h (show p+j-i<d+2*j+p by omega) with z|⟨_,t,v,k⟩
    · exact z
    exact (G112.avoid b fj fi (by omega) h.stop.2 (k:=t) (by omega) k).elim
  have k := lag_to_coin b h (show p+j-i<i+2*l+p by omega)
  have z := lag_to_coin b h (show p+j-i<i+2*(l+d)+p by omega)
  rw [six_eval _ l (by omega),n2,n3,read_at _ (show d≤p+j-i by omega),
    read_at _ (show i≤p+j-i by omega),show p+j-i=p+l by omega]
  rw [show p+j-i=p+l by omega] at k z
  omega

theorem firm_j (b : Bridge U V U W) (h : LateCase b p q n d i j S)
    (jl : j=i+l) :
    i<l ∧ (lag b.f).coeff (p+d+l)=1 := by
  have di := h.data.di
  have ij := h.data.ij
  have dp := h.data.pos
  have sd := h.data.endpt
  have ne := h.data.at_n
  have ni := h.align
  have max := h.budget
  have st := h.data.cut.st
  have room := h.room
  have g := third_money b h (show j<p by omega)
  have cs := lower_cube b h (show j<p by omega) (.inl rfl)
  have cap := every_read b.f h.data.cut.hs (show j<2*i+p by omega)
  have nn : 0≤read j (2*i) b.f.b.A := by
    rcases cap with a|⟨a,_⟩ <;> rw [a] <;> norm_num
  clear cap
  have atj := (exact_lag b h (show j<p by omega) (.inr (.inl rfl))).1
  have left := range_lag b.f h.data.cut.hs h.data.cut.f (by omega) h.gap
    (show p+d+l<2*p by omega)
  have right := range_lag b.f h.data.cut.hs h.data.cut.f (by omega) h.gap
    (show p+l-i<2*p by omega)
  have wk : W.coeff (q+d)=1 := (h.data.back b _).mpr (by omega)
  have opp := lag_or_shadow b h wk (show p+l-d<2*p by omega)
    (show 3*p+j<3*q+3*d+p by omega) (by intros;omega)
  obtain ⟨a,z,r,_⟩ := late_exact_bar b h jl
  have sq := square_j b h jl
  rw [read_at _ (show 2*q≤3*p+j by omega),show 3*p+j-2*q=p+d+l by omega,atj,
    upper_cube b h jl (by omega),a,z,r,read_lt _ (show 3*p+j<3*q+d+l by omega)] at g
  have left' : (lag b.f).coeff (p+d+l)=1 := by
    linarith only [g,cs,nn,left.2.1,right.1,sq,opp]
  refine ⟨lt_of_not_ge ?_,left'⟩
  intro ge
  have cc := right.2.2.2.2 (by omega)
  linarith only [g,cs,nn,left.2.1,cc,sq,opp]
end G112Audit
#check G112Audit.square_j
#print axioms G112Audit.square_j
#check G112Audit.firm_j
#print axioms G112Audit.firm_j
