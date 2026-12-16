import Matching36
import Linear36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {A B g U V S P : Poly} {h p t d i j r k : ℕ} {φ : Form}

/-- The first deviation outside p on the low side. -/
theorem atEarly (s : Split A B U V p t h d φ g P S)
    (H : Normalized A B) (L : Ends A U V p t)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    (ip : 0<i) (li : i<p) (pre : ∀ x, 0<x → x<i → P.coeff x=0) :
    B.coeff i=S.coeff i+h*P.coeff i := by
  rw [(earlyBit H L degree top li).1,s.zeroRow,firstRead s.s0 (oneGap s.p0 pre) ip]

theorem earlyS (s : Split A B U V p t h d φ g P S)
    (H : Normalized A B) (L : Ends A U V p t)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    (gap : Below (P-1) p) (lt : r<p) :
    B.coeff r=S.coeff r ∧ (S.coeff r=0 ∨ S.coeff r=1) := by
  obtain ⟨e,b⟩ := earlyBit H L degree top lt
  rw [s.zeroRow,lowRead S gap lt] at e
  exact ⟨e,e ▸ b⟩

theorem atLate (s : Split A B U V p t h d φ g P S)
    (H : Normalized A B) (L : Ends A U V p t)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    (hp : 0<h) (gap : Below (P-1) p) (rp : 0<r) (lt : r<p)
    (mid : ∀ i, p<i → i<p+r → P.coeff i=0) :
    B.coeff (p+r) = S.coeff (p+r)+(B.coeff p-S.coeff p)*S.coeff r+h*P.coeff (p+r) := by
  have pos := L.pos
  have one := s.oneRow hp r
  rw [lowRead S gap lt] at one
  have leading := s.oneRow hp 0
  rw [Nat.add_zero,lowRead S gap pos,s.s0] at leading
  have a := pairRead s.s0 gap pos rp lt mid h
  rcases (earlyS s H L degree top gap lt).2 with z|z
  · have b := bitAt H L.toLine degree top (j:=p+r) (by
      intro k kp kh
      rcases (show 1≤k from kp).eq_or_lt with e|l
      · rw [←e,one,z,neg_zero]
      exact laterBlank H L top (by omega) l kh)
    rw [b.1,s.zeroRow,a,z]
    ring
  have diff := differenceAt H L degree top (i:=p+r) (j:=p) (by
    intro k kp kh
    rcases (show 1≤k from kp).eq_or_lt with e|l
    · rw [←e,one,leading,z]
    rw [laterBlank H L top (by omega : p+r<2*p) l kh,laterBlank H L top (by omega : p<2*p) l kh])
  rw [s.zeroRow,a,firstRead s.s0 gap pos,z] at diff
  rw [z]
  linarith only [diff]

/-- An integer in the open interval (-1,1) vanishes. -/
theorem middleInt {x : ℝ} (lo : -1<x) (hi : x<1) (int : ∃ z : ℤ, x=(z:ℝ)) : x=0 := by
  obtain ⟨z,rfl⟩ := int
  have l : (-1:ℤ)<z := by exact_mod_cast lo
  have u : z<(1:ℤ) := by exact_mod_cast hi
  rw [show z=0 by omega,Int.cast_zero]

theorem lateEqual (s : Split A B U V p t h d φ g P S)
    (H : Normalized A B) (L : Ends A U V p t)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    (hp : 0<h) (gap : Below (P-1) p) (rp : 0<r) (lt : r<p)
    (mid : ∀ i, p<i → i<p+r → P.coeff i=0) (one : S.coeff r=1) :
    S.coeff p-S.coeff (p+r)=h*P.coeff (p+r) := by
  have eq := atLate s H L degree top hp gap rp lt mid
  rw [one,mul_one] at eq
  have e := (mem_filter.mp ((leftTag H L top (k:=1) (by decide) hp).member H top)).2
  rw [one_mul] at e
  have sr := s.integer H L degree top
  obtain ⟨x,hx⟩ := sr (p+r)
  obtain ⟨y,hy⟩ := sr p
  obtain ⟨z,hz⟩ := s.intPart H L (i:=p+r) (by omega)
  have di : B.coeff (p+r)-B.coeff p=0 := by
    apply middleInt
    · linarith only [H.hb (p+r),e.2]
    · linarith only [H.ub (p+r),e.1]
    refine ⟨x-y+(h:ℤ)*z,?_⟩
    rw [eq,hx,hy,hz]
    push_cast
    ring
  linarith only [eq,di]

end Green28R36
