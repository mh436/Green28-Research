import Fork106

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}
variable {l b e : ℕ}

theorem bitsNN (b : Bits U) (i : ℕ) : 0≤U.coeff i := by rcases b i with x|x <;> omega
theorem mix (a : ∀ i, 0≤U.coeff i) (b : ∀ i, 0≤V.coeff i) (i : ℕ) : 0≤(U*V).coeff i := by
  rw [coeff_mul]
  exact sum_nonneg (fun x _ => mul_nonneg (a x.1) (b x.2))

theorem crop (l : Low i U) (z : ∀ j, 0≤U.coeff j) (k : ∀ j : ℕ, i+j≤n → 0≤A.coeff j) :
    0≤(U*A).coeff n := by
  rw [coeff_mul]
  apply sum_nonneg
  rintro ⟨a,b⟩ h
  have f : a+b=n := mem_antidiagonal.mp h
  change 0≤U.coeff a*A.coeff b
  by_cases t : a<i
  · rw [l a t,zero_mul]
  exact mul_nonneg (z a) (k b (by omega))

namespace Side
variable (d : Side U V R W)
theorem late (hu : Low (3*s+1) (U-1)) (hr : Low (3*s+1) (R-1)) (hw : Low s W) :
    d.H.coeff (5*s) = d.K.coeff (5*s) +
      3*((R-1)*d.b.A).coeff (5*s)-3*((U-1)*d.b.A).coeff (5*s)+
      ((W^2+W^3)*d.b.A).coeff (5*s) := by
  let m := d.K+C 3*((R-1)*d.b.A)-C 3*((U-1)*d.b.A)+(W^2+W^3)*d.b.A
  have e : (d.H-m)*U^2 =
    (((R-U)*(R-U))*(R+2*U)+(W*W)*((R-1)-(U-1)*(U+1))-
      (W*W)*(U-1)*((U+1)*W))*d.b.A := by
    rw [sub_mul,d.swap']
    simp only [m,Side.K,norm,nm];norm_num;ring
  have y : Low (3*s+1) (R-U) := by rw [show R-U=R-1-(U-1) by ring];exact hr.minus hu
  have low : Low (5*s+1) (d.H-m) := by
    apply Low.strip _ (show (U^2).coeff 0=1 by rw [sq,coeff_mul_zero,d.raw.u,one_mul])
    rw [e]
    have b := hw.prod hw
    have j := (y.prod y).mono (by omega : 5*s+1≤3*s+1+(3*s+1))
    have i := (b.prod (hr.minus (hu.right (U+1)))).mono (by omega : 5*s+1≤s+s+(3*s+1))
    have k := (b.prod hu).mono (by omega : 5*s+1≤s+s+(3*s+1))
    exact (((j.right _).plus i).minus (k.right _)).right _
  have k := low (5*s) (by omega)
  rw [coeff_sub,sub_eq_zero] at k
  simpa only [m,coeff_add,coeff_sub,coeff_C_mul] using k

theorem earlyA (hu : Low i (U-1)) (e : j<i) : d.b.A.coeff j=d.K.coeff j := by
  have w := (hu.right d.b.A) j e
  rw [sub_mul,one_mul,coeff_sub,sub_eq_zero] at w
  exact w.symm

include d in
theorem late_mask (hs : First s V) (h : Low (4*s+1) (V-X^s)) (early : Low s (U-1)) :
    Low (3*s+1) (U-1) := by
  intro j
  induction j using Nat.strong_induction_on with
  | h j ih =>
    intro l
    by_cases z : j=0
    · rw [z,coeff_sub,d.raw.u,coeff_one_zero,sub_self]
    have f := h (s+j) (by omega)
    rw [coeff_sub,coeff_X_pow,if_neg (by omega),sub_zero] at f
    rw [coeff_sub,coeff_one,if_neg z,sub_zero]
    by_contra k
    have w : Low (s+j) (dev s U V) := by
      rw [show dev s U V=(V-X^s)-X^s*(U-1) by unfold dev;ring]
      exact (h.mono (by omega)).minus ((lowX s).prod (fun i li => ih _ li (by omega)))
    have t := d.lost hs w (by omega)
      (by rw [devat,f,(d.raw.hu _).resolve_left k];omega)
    exact k (by have e := early j (by omega);rwa [coeff_sub,coeff_one,if_neg z,sub_zero] at e)
end Side
end G105
