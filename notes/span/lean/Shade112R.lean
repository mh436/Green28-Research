import ReverseLimit112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem shifted_zero (b : Bridge U V U W) (l : W.coeff i=1)
    (one : b.f.B.coeff y=1) :
    b.f.money (i+y)=0 := by
  let D := U.natDegree
  have di : i≤D := (le_natDegree_of_ne_zero (l.trans_ne one_ne_zero)).trans b.h.raw.dv.le
  have bu := revbits b.h.raw.hu D
  have bv := revbits b.h.raw.hv D
  have only (k : ℕ) (dk : k≤D) (u : U.coeff k=1) :
      (act b.f.a (reflect D U) (reflect D W)).coeff (D-k)=1 := by
    rw [realAct,coeff_reflect,coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self dk,u,
      G109.heavyOnly b.h.raw u,Int.cast_one,Int.cast_zero,mul_zero,add_zero]
  have wi : (reflect D W).coeff (D-i)=1 := by
    rw [coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self di,l]
  have pos := actPos b.f.raw.pos bu bv (i:=D-i) (Or.inr (wi.trans_ne one_ne_zero))
  refine le_antisymm (le_of_not_gt ?_) (b.f.cost _).1
  intro hit
  obtain ⟨k,kl,uk,w⟩ := b.f.witness hit
  have dk : k≤D := le_natDegree_of_ne_zero (uk.trans_ne one_ne_zero)
  have ne : i≠k := fun v => zero_ne_one ((G109.heavyOnly b.h.raw uk).symm.trans (v ▸ l))
  exact saturated (actNN b.f.raw.pos bu bv) b.f.raw.hb b.f.flip
    (show D-k+y=D-i+(i+y-k) by omega) (by omega) (only k dk uk) one pos w

theorem bank_zero (f : Side U V U W) (e : f.money k=0) :
    f.K.coeff k=0 := by
  unfold Side.money at e
  rw [f.b.b] at e
  have eq : liftR U*cofac f.a 0 1 f.b.A f.b.P f.b.Q=
    cofac f.a 0 1 (U*f.b.A) (U*f.b.P) (U*f.b.Q) := by
      simp only [cofac,liftR,Polynomial.map_mul];ring
  rw [eq] at e
  simp only [cofac,coeff_add,coeff_C_mul,lift_coeff,Int.cast_zero,Int.cast_one] at e
  have v := f.ind ((U*f.b.A).coeff k+(U*f.b.Q).coeff k) (- (U*f.b.P).coeff k)
    ((U*f.b.Q).coeff k) (by push_cast; linarith only [e])
  unfold Side.K
  omega

theorem kernel_zero (b : Bridge U V U W) (l : W.coeff i=1)
    (one : b.f.B.coeff y=1) :
    b.f.K.coeff (i+y)=0 := bank_zero b.f (shifted_zero b l one)
end G112Audit
#check G112Audit.shifted_zero
#print axioms G112Audit.shifted_zero
#check G112Audit.bank_zero
#print axioms G112Audit.bank_zero
#check G112Audit.kernel_zero
#print axioms G112Audit.kernel_zero
