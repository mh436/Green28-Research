import ReadBit35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

variable {A B U V : Poly} {p t h k j : ℕ} {δ : ℝ} {φ : Form}

structure Offset (U V : Poly) (p j : ℕ) (δ : ℝ) : Prop where
  pos : 0<j
  small : j<p
  same : ∀ i<j, V.coeff (p+i)=U.coeff i
  first : V.coeff (p+j)-U.coeff j=δ
  changed : δ≠0

theorem offsetStep (H : Normalized A B) (L : Ends A U V p t) (top : Top (A.coeff p) h φ)
    (o : Offset U V p j δ) (hk : k<h) :
    (track B (A.coeff p) h φ (k+1)).coeff ((k+1)*p+j) +
    (track B (A.coeff p) h φ k).coeff (k*p+j) = -(δ*(-1:ℝ)^k) := by
  let T := track B (A.coeff p) h φ
  let W : Poly := V-X^p*U
  have w : Below W (p+j) := by
    intro i lt
    dsimp [W]
    rw [coeff_sub]
    by_cases li : i<p
    · rw [L.early i li,shift_low U p i li,sub_zero]
    rw [show i=p+(i-p) by omega,shift_read,o.same _ (by omega),sub_self]
  have wj : W.coeff (p+j)=δ := by
    dsimp [W]
    rw [coeff_sub,shift_read,o.first]
  have rel : U*(T (k+1)+X^p*T k) = -(W*T k) := by
    have r : U*T (k+1)= -(V*T k) := project H L.toLine top hk
    rw [mul_add,r]
    dsimp only [W]
    ring
  have z := rays H L top hk.le
  have lt : Below (T (k+1)+X^p*T k) (p+j+k*p) := by
    apply below_cancel (below_zero U) (by rw [L.u0]; exact one_ne_zero)
    rw [zero_add,rel]
    intro i hi
    rw [coeff_neg,below_mul w z.low _ hi,neg_zero]
  have row := at_unit L.u0 lt
  rw [rel,coeff_neg,first_mul w z.low,wj,z.start,coeff_add,
    show p+j+k*p=p+(k*p+j) by omega,shift_read] at row
  rw [Nat.succ_mul,show k*p+p+j=p+(k*p+j) by omega]
  exact row.symm

theorem offsetRead (H : Normalized A B) (L : Ends A U V p t)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    (o : Offset U V p j δ) (hk : k≤h) :
    (track B (A.coeff p) h φ k).coeff (k*p+j) = (-1:ℝ)^k*(B.coeff j+k*δ) := by
  induction k with
  | zero =>
    rw [zero_mul,zero_add,pow_zero,Nat.cast_zero,zero_mul,add_zero,one_mul]
    exact (earlyBit H L degree top o.small).1.symm
  | succ k ih =>
    have e := offsetStep H L top o (k:=k) hk
    rw [ih (by omega)] at e
    rw [pow_succ,Nat.cast_succ]
    linarith only [e]

theorem offsetTag (H : Normalized A B) (L : Ends A U V p t)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    (o : Offset U V p j δ) (kp : 0<k) (hk : k≤h) (nz : B.coeff j+k*δ≠0) :
    Tag (A.coeff p) h φ k (B.coeff (k*p+j)) ((-1:ℝ)^k*(B.coeff j+k*δ)) := by
  refine ⟨kp,hk,offsetRead H L degree top o hk,
    mul_ne_zero (pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero)) nz,?_⟩
  intro i ki ih
  have ht := Nat.mul_le_mul_right p (show k+1≤i from ki)
  rw [Nat.succ_mul] at ht
  have := o.small
  exact (rays H L top ih).low _ (by omega)

end Green28R35
