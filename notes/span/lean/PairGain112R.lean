import Limit112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem doubles (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    {A : ZP} (nr : ∀ k, k≤t → 0≤A.coeff k) (one : A.coeff t=1) :
    2 ≤ ((W^2-X^(2*q))*A).coeff (n+t) := by
  have jn := h.at_n
  have dp := h.pos
  have hd := h.di
  have hj := h.ij
  have ep := h.endpt
  have low : Low (q+d) (W-X^q) := by
    intro k lt
    rw [coeff_sub,coeff_X_pow]
    have := h.back b k
    have := b.h.raw.hv k
    split <;> omega
  have l := low.prod (h.cut.ht.low.plus (lowX q))
  rw [show (W-X^q)*(W+X^q)=W^2-X^(2*q) by
    rw [two_mul q,pow_add];ring, show q+d+q=n by omega] at l
  have top : 2≤(W^2-X^(2*q)).coeff n := by
    rw [coeff_sub,coeff_X_pow,if_neg (show n≠2*q by omega),sub_zero]
    exact two_ways b h
  rw [coeff_mul]
  have nn (k : ℕ) : 0≤W.coeff k := by have := b.h.raw.hv k;omega
  have z := single_le_sum (f:=fun a : ℕ×ℕ => (W^2-X^(2*q)).coeff a.1*A.coeff a.2)
    (s:=antidiagonal (n+t))
    (fun a hit => by
      obtain ⟨x,y⟩ := a
      have eq : x+y=n+t := mem_antidiagonal.mp hit
      by_cases sm : x<n
      · simp [l x sm]
      have hw : 0≤(W^2-X^(2*q)).coeff x := by
        rw [coeff_sub,coeff_X_pow,if_neg (show x≠2*q by omega),sub_zero,sq]
        exact mul_nn_early nn (k:=0) (fun j l => by omega) (fun k _ => nn k)
      exact mul_nonneg hw (nr y (by omega)))
    (mem_antidiagonal.mpr rfl : (n,t)∈antidiagonal (n+t))
  simpa only [one,mul_one] using le_trans (show 2≤(W^2-X^(2*q)).coeff n*A.coeff t by
    rw [one,mul_one]; exact top) z

theorem light_clear (f : Side U W U V) (hs : First q W)
    (hit : W.coeff (q+d)=1) (l : Low (d+1) (U-1)) :
    ((U-1)*f.b.A).coeff (q+d)=0 := by
  apply l.mul_zero
  intro k kl kn nz
  rw [coeff_sub,coeff_one,if_neg (show k≠0 by omega),sub_zero] at nz
  rcases f.lowBit hs (show q+d-k<q by omega) with zero|⟨_,one⟩
  · exact zero
  exact False.elim (nz (f.noFull ((f.act_hit hit).2.trans_lt
    (by linarith [f.raw.pos])) one kn))
end G112Audit
#check G112Audit.doubles
#print axioms G112Audit.doubles
#check G112Audit.light_clear
#print axioms G112Audit.light_clear
