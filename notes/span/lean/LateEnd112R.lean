import LateSlack112R
import LateUnit112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l : ℕ}

theorem late_closed (b : Bridge U V U W) (h : LateCase b p q n d i j S) : False := by
  have di := h.data.di
  have ij := h.data.ij
  have dp := h.data.pos
  have sd := h.data.endpt
  have ne := h.data.at_n
  have ni := h.align
  have max := h.budget
  have st := h.data.cut.st
  have room := h.room
  let l := j-i
  have jl : j=i+l := by dsimp only [l];omega
  obtain ⟨one,z⟩ := unit_j b h jl
  have g := third_money b h (show S<p by omega)
  have cs := lower_cube b h (show S<p by omega) (.inr rfl)
  rw [one] at cs
  have atS := (exact_lag b h (show S<p by omega) (.inr (.inr rfl))).1
  have opp := lag_or_shadow b h h.data.cut.ht.at_s (show p+2*d+l<2*p by omega)
    (show 3*p+S<3*q+p by omega) (by intros;omega)
  obtain ⟨_,_,_,a,y,w⟩ := late_exact_bar b h jl
  have sq := square_s b h jl z
  rw [read_at _ (show 2*q≤3*p+S by omega),show 3*p+S-2*q=p+2*d+l by omega,atS,
    upper_cube b h jl le_rfl,a,y,w] at g
  have r : read (3*p+S) (3*q+d+l) b.f.b.A ≤ 1 := by
    rcases every_read b.f h.data.cut.hs (show 3*p+S<3*q+d+l+p by omega) with e|⟨e,_⟩ <;>
      rw [e] <;> norm_num
  linarith only [opp,g,r,cs,sq]

theorem late_reduction (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (heavy : Heavy U k y) (align : n=2*p+i)
    (alpha : (err p U V).coeff n=1)
    (kp : p<k) : False := by
  have gap : Low (p+1) (U-1) := by
    intro t lt
    have a := heavy.2.2.2 t
    have m := heavy.2.2.1
    have km := heavy.2.1
    have u := b.f.raw.hu t
    rw [coeff_sub,coeff_one]; split <;> omega
  obtain ⟨lim,_,mid,last,extra⟩ := G112.late b h align alpha gap
  obtain ⟨room,seed⟩ := G112.edge b h align alpha gap
  exact late_closed b ⟨h,gap,align,lim,room,seed,mid,last,extra⟩
end G112Audit
#check G112Audit.late_closed
#print axioms G112Audit.late_closed
#check G112Audit.late_reduction
#print axioms G112Audit.late_reduction
