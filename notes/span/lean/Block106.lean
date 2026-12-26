import Neg106
import Jet106

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}
variable {l b e : ℕ}

theorem mod_at (k b : ℕ) (A : ZP) (i : ℕ) :
    (modl k b*A).coeff i = A.coeff i+read i k A-read i b A := by
  rw [modl,sub_mul,add_mul,one_mul,coeff_sub,coeff_add];rfl
namespace Side
variable (d : Side U V R W)
theorem bitStep (hs : First s V) (ij : i<s) (k : ℕ) :
    read i k d.b.A=0 ∨ read i k d.b.A=1 := by
  rcases le_or_gt k i with e|e
  · rw [read_at _ e]
    have := d.lowBit hs (show i-k<s by omega)
    omega
  exact .inl (read_lt _ e)
theorem ban (hs : First s V) (ij : i<s) (u : U.coeff k=1) (c : U.coeff i=1) (ki : k<i) :
    read i k d.b.A=0 := by
  rw [read_at _ ki.le]
  rcases d.lowBit hs (show i-k<s by omega) with z|⟨_,y⟩
  · exact z
  exact False.elim (saturated d.raw.am d.raw.hb d.raw.bin (show k+(i-k)=i+0 by omega)
    ki.ne (d.unit u) y (by rw [d.unit c];norm_num) (by rw [d.raw.b];norm_num))

theorem level (hs : First s V) (ij : i<s) (u : U.coeff k=1) (kp : 0<k) (b : ℕ) :
    -1≤(modl k b*d.b.A).coeff i ∧ (modl k b*d.b.A).coeff i≤1 := by
  have c := d.lowBit hs ij
  have z := d.bitStep hs ij b
  have r := d.bitStep hs ij k
  rw [mod_at]
  rcases le_or_gt k i with l|l
  · have h := d.belowPair hs kp u l ij
    have y := (d.below hs ij).2
    have w := (d.below hs (show i-k<s by omega)).2
    rw [read_at _ l] at r ⊢
    rw [←y,←w] at h
    norm_cast at h
    omega
  rw [read_lt _ l];omega
end Side
end G105
