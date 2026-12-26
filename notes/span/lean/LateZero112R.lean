import LateSlots112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l : ℕ}

theorem late_low_bar (b : Bridge U V U W) (h : LateCase b p q n d i j S)
    (jl : j=i+l) (mass : b.f.B.coeff t=1) :
    t≠p+d+l-q ∧ t+(q-p)≠l ∧ t+(q-p)+d≠l := by
  have di := h.data.di
  have ij := h.data.ij
  have dp := h.data.pos
  have sd := h.data.endpt
  have ne := h.data.at_n
  have ni := h.align
  have max := h.budget
  have st := h.data.cut.st
  have room := h.room
  have fi : V.coeff (p+i)=1 := (h.data.form _).mpr (by omega)
  have fj : V.coeff (p+j)=1 := (h.data.form _).mpr (by omega)
  have wk : W.coeff (q+(S-i))=1 := (h.data.back b _).mpr (by omega)
  refine ⟨fun eq => G112.avoid b fj fi (by omega) h.low (by omega) mass,?_,?_⟩
  · intro eq
    have z := void_under b h.data.cut.hs wk b.f.raw.b (by omega)
    rw [show q+(S-i)+0=p+i+t by omega,
        open_cell b.f fi (show 0<b.f.B.coeff t by rw [mass];norm_num)] at z
    omega
  intro eq
  have pay := unit_payment b.f h.data.cut.hs h.data.cut.f (by omega) h.gap
    (show p+t<2*p by omega) h.data.cut.hs.at_s mass
  have pos : 0 < b.f.B.coeff (p+t) := by rw [pay.2];exact sub_pos.mpr b.f.raw.lt
  have z := void_under b h.data.cut.hs wk h.seed.2 (by omega)
  rw [show q+(S-i)+(p-(i+d))=p+(p+t) by omega,open_cell b.f h.data.cut.hs.at_s pos] at z
  omega

theorem late_exact_bar (b : Bridge U V U W) (h : LateCase b p q n d i j S)
    (jl : j=i+l) :
    read (3*p+j) (3*q) b.f.b.A=0 ∧ read (3*p+j) (3*q+d) b.f.b.A=0 ∧
    read (3*p+j) (3*q+2*d) b.f.b.A=0 ∧
    read (3*p+S) (3*q+d) b.f.b.A=0 ∧ read (3*p+S) (3*q+2*d) b.f.b.A=0 ∧
    read (3*p+S) (3*q+3*d) b.f.b.A=0 := by
  have di := h.data.di
  have ij := h.data.ij
  have dp := h.data.pos
  have sd := h.data.endpt
  have ne := h.data.at_n
  have ni := h.align
  have max := h.budget
  have st := h.data.cut.st
  have room := h.room
  have zero (a z : ℕ) (lt : a<z+p)
      (l1 : ∀ t, a=z+t → t=p+d+l-q ∨ t+(q-p)=l ∨ t+(q-p)+d=l) :
      read a z b.f.b.A=0 := by
    rcases every_read b.f h.data.cut.hs lt with x|⟨_,t,c,u⟩
    · exact x
    have e := late_low_bar b h jl u
    have r := l1 t c
    omega
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> apply zero <;> first | omega | intros;omega
end G112Audit
#check G112Audit.late_low_bar
#print axioms G112Audit.late_low_bar
#check G112Audit.late_exact_bar
#print axioms G112Audit.late_exact_bar
