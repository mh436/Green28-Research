import LanePush112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem flag_self (f : Side U V U W) (n : ℕ) : flag f.b.A n n :=
  ⟨le_rfl, by rw [Nat.sub_self,f.a0]⟩

theorem nonconstant (b : Bridge U V U W) (h : Window b p q n d i j S e) : p<e := by
  have st := h.data.cut.st
  have iq := h.iq
  have ei := h.ei
  have pe := h.pe
  by_contra! bad
  have eq : e=p := by omega
  have off {t : ℕ} (et : e≤t) (tq : t≤q)
      (l : flag b.h.b.A t i ∨ flag b.h.b.A t j) :
      flag b.h.b.A (t+(i-e)) j := by
    obtain ⟨_,_,z,w⟩ := lane_push b h et tq l
    change (U*b.h.b.A).coeff (t-p)=0 at z
    rw [quiet _ h.gap (by omega)] at z
    rcases w with ⟨_,nz⟩|z
    · rw [show t+(i-e)-i=t-p by omega,z] at nz
      omega
    exact z
  have first := off (t:=i) (by omega) (by omega) (.inl (flag_self b.h i))
  have ij := h.data.ij
  have upper := first.1
  have last := off (t:=j) (by omega) (by omega) (.inr (flag_self b.h j))
  have zero := (lane_push b h ei.le (by omega) (.inl (flag_self b.h i))).2.2.1
  change (U*b.h.b.A).coeff (i-p)=0 at zero
  rw [quiet _ h.gap (by omega)] at zero
  have one := last.2
  rw [show j+(i-e)-j=i-p by omega,zero] at one
  omega

theorem first_cannot (b : Bridge U V U W) (h : Window b p q n d i j S e)
    (it : i≤t) (sum : t+i=e+q) :
    ¬(flag b.h.b.A t i ∨ flag b.h.b.A t j) := by
  have l := h.ei
  intro w
  have z := (lane_push b h (show e≤t by omega) (by omega) w).2.2.2
  exact (lane_push b h (by omega) (by omega) z).1.ne (by omega)

theorem stride (b : Bridge U V U W) (h : Window b p q n d i j S e)
    (it : i≤t) (tq : t≤q) (z : flag b.h.b.A t i ∨ flag b.h.b.A t j)
    (k : ℕ) : t + k*(i-e) ≠ q := by
  induction k generalizing t with
  | zero =>
    simp only [zero_mul,add_zero]
    exact (lane_push b h (h.ei.le.trans it) tq z).1.ne
  | succ k ih =>
    intro done
    rw [Nat.succ_mul] at done
    have w := (lane_push b h (h.ei.le.trans it) tq z).2.2.2
    exact ih (by omega) (by omega) w (by omega)
end G112Audit
#check G112Audit.flag_self
#print axioms G112Audit.flag_self
#check G112Audit.nonconstant
#print axioms G112Audit.nonconstant
#check G112Audit.first_cannot
#print axioms G112Audit.first_cannot
#check G112Audit.stride
#print axioms G112Audit.stride
