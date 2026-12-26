import LateJ112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l : ℕ}

theorem unit_j (b : Bridge U V U W) (h : LateCase b p q n d i j S)
    (jl : j=i+l) :
    read S (2*i) b.f.b.A=1 ∧ (lag b.f).coeff (p+(S-2*i))=1 := by
  have di := h.data.di
  have ij := h.data.ij
  have dp := h.data.pos
  have sd := h.data.endpt
  have ne := h.data.at_n
  have ni := h.align
  have max := h.budget
  have st := h.data.cut.st
  have room := h.room
  have fs : V.coeff (p+S)=1 := (h.data.form _).mpr (by omega)
  have fi : V.coeff (p+i)=1 := (h.data.form _).mpr (by omega)
  have fj : V.coeff (p+j)=1 := (h.data.form _).mpr (by omega)
  have wk : W.coeff (q+d)=1 := (h.data.back b _).mpr (by omega)
  obtain ⟨il,a⟩ := firm_j b h jl
  have nb : b.f.B.coeff (p+d+l)≠1 := by
    intro hit
    have w := void_under b h.data.cut.hs wk hit (by omega)
    have pos := unit_payment b.f h.data.cut.hs h.data.cut.f (by omega)
      h.gap (show p+(p+d-q)<2*p by omega) h.data.cut.hs.at_s h.low
    have g := open_cell b.f fj (show 0<b.f.B.coeff (p+(p+d-q)) by
      rw [pos.2];exact sub_pos.mpr b.f.raw.lt)
    rw [show q+d+(p+d+l)=p+j+(p+(p+d-q)) by omega,g] at w
    omega
  obtain ⟨v,y,vi,by1,eq⟩ := collect_lag b.f h.data.cut.hs h.data.cut.f
    (by omega) h.gap (by omega) a nb
  have nf : v≠p := by
    intro eqp
    exact G112.avoid b fs fi (by omega) b.f.raw.b (k:=y) (by omega) by1
  have v1 := (h.data.form v).mp vi
  have yy : y=S-2*i := by omega
  rw [read_at _ (by omega),←yy]
  have coin : b.f.b.A.coeff y=1 := by
    rcases b.f.lowBit h.data.cut.hs (show y<p by omega) with z|z
    · have zero := (b.f.b0 h.data.cut.hs).1 y (by omega)
      rw [coeff_sub,lift_coeff,z,Int.cast_zero,by1] at zero
      norm_num at zero
    exact z.1
  exact ⟨coin,(unit_payment b.f h.data.cut.hs h.data.cut.f (by omega) h.gap
    (by omega) h.data.cut.hs.at_s by1).1⟩
end G112Audit
#check G112Audit.unit_j
#print axioms G112Audit.unit_j
