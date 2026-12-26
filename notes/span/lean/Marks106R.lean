import Span105

/- Read the first marker on the *original* mask without equating a reflected
   factor and the original factor. This uses only coefficient comparison. -/
noncomputable section
open Polynomial Finset G103.Poly G104 G105
namespace G106Audit
variable {U V R W : ZP} {s t k D : ℕ}

theorem low_of_product {P A : ZP} {i j : ℕ}
    (l : Low (i+j) (P*A)) (h : Low j A) (u : A.coeff j=1) : Low i P := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro lt
    have prev : Low n P := fun m hm => ih m hm (hm.trans lt)
    have row := l (n+j) (by omega)
    rwa [prev.leading h,u,mul_one] at row

/-- Passing the first nonzero difference through the same autocorrelation
    determines its sign and position on the two *actual* ends. -/
theorem original_marker (hD : V.natDegree ≤ D) (wD : W.natDegree ≤ D)
    (hv : Bits V) (hw : Bits W)
    (corr : W*reflect D W = V*reflect D V)
    (sv : First s V) (tw : First t W) (tv : First t (reflect D V))
    (st : s < t) (before : ∀ j, j < k → V.coeff (s+j) = W.coeff (t+j))
    (change : V.coeff (s+k) ≠ W.coeff (t+k)) :
    s+t+2*k < D ∧ (reflect D V).coeff (t+k) = W.coeff (t+k) ∧
      V.coeff (s+k) + (reflect D V).coeff (t+k) = 1 := by
  let m := t-s
  let A := X^m * V - W
  let Z := X^m * reflect D W - reflect D V
  have ms : m+s=t := by dsimp only [m];omega
  have eq : A * reflect D V = Z * W := by
    dsimp only [A,Z]
    linear_combination -(X^m)*corr
  have lead (j : ℕ) : A.coeff (t+j)=V.coeff (s+j)-W.coeff (t+j) := by
    rw [show A=X^m*V-W from rfl,coeff_sub,mul_comm,coeff_mul_X_pow',
      if_pos (show m≤t+j by omega),show t+j-m=s+j by omega]
  have low : Low (t+k) A := by
    intro n hn
    by_cases le : t ≤ n
    · obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le le
      rw [lead,before _ (by omega),sub_self]
    have t0 : Low t ((X : ZP)^m * V) := by
      rw [←ms]
      exact (lowX m).prod sv.low
    exact (t0.minus tw.low) n (by omega)
  have tip := lead k
  have nz : A.coeff (t+k) ≠ 0 := tip.trans_ne (sub_ne_zero.mpr change)
  have zl : Low (t+k) Z := by
    apply low_of_product _ tw.low tw.at_s
    rw [←eq]
    exact low.prod tv.low
  have same := congrArg (fun P : ZP => P.coeff (t+k+t)) eq
  dsimp only at same
  rw [low.leading tv.low,zl.leading tw.low,tv.at_s,tw.at_s,mul_one,mul_one] at same
  have rz : Z.coeff (t+k) =
      (reflect D W).coeff (s+k) - (reflect D V).coeff (t+k) := by
    rw [show Z=X^m*reflect D W-reflect D V from rfl,coeff_sub,mul_comm,coeff_mul_X_pow',
      if_pos (show m≤t+k by omega),show t+k-m=s+k by omega]
  have u := hv (s+k)
  have u' := G105.revbits hv D (t+k)
  have w := hw (t+k)
  have w' := G105.revbits hw D (s+k)
  have bit : (reflect D V).coeff (t+k) = W.coeff (t+k) ∧
      V.coeff (s+k) + (reflect D V).coeff (t+k) = 1 := by omega
  refine ⟨?_,bit⟩
  have bound : t+k ≤ m+D := by
    apply le_trans (le_natDegree_of_ne_zero nz)
    apply (natDegree_sub_le _ _).trans
    apply max_le
    · apply natDegree_mul_le.trans
      rw [natDegree_X_pow]
      exact Nat.add_le_add le_rfl hD
    omega
  have right : reflect (m+D) W = X^m * reflect D W := by
    have h := reflect_mul (C (1:ℤ)) W (show (C (1:ℤ)).natDegree ≤ m by simp) wD
    rw [reflect_C,map_one,one_mul,one_mul] at h
    exact h
  have opposite : reflect (m+D) A = -Z := by
    dsimp only [A,Z]
    rw [reflect_sub,right,reflect_mul _ _ (show ((X:ZP)^m).natDegree ≤ m by simp) hD,
      reflect_monomial,revAt_le le_rfl,Nat.sub_self,pow_zero,one_mul,neg_sub]
  have mid := congrArg (fun P : ZP => P.coeff (t+k)) opposite
  dsimp only at mid
  rw [coeff_reflect,revAt_le bound,coeff_neg,←same] at mid
  by_contra! bad
  rcases lt_or_eq_of_le (show m+D-(t+k)≤t+k by omega) with lt|ht
  · rw [low _ lt] at mid
    omega
  rw [ht] at mid
  omega

end G106Audit
