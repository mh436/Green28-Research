import Shape40

noncomputable section
open Polynomial Green28 Green28R34 Green28R38 Green28R39
namespace Green28R40

/-- Rational affine dependence on a, with a common nonzero denominator. -/
def Affine (a x : ℝ) : Prop := ∃ d w q : ℤ, d≠0 ∧ d*x=(w:ℝ)-a*q

variable {a : ℝ} {A B : Poly} {k m l : ℤ}

theorem affine_of_zero (z : Letter) (r : z.r=0) : Affine a (WeightB a z) :=
  ⟨1,z.w,z.q,by decide,by simp [WeightB,r]⟩

theorem affine_iff (ind : Independent3 a) (z : Letter) :
    Affine a (WeightB a z) ↔ z.r=0 := by
  refine ⟨?_,affine_of_zero z⟩
  rintro ⟨d,w,q,ne,e⟩
  unfold WeightB at e
  have v := ind (d*z.w-w) (q-d*z.q) (d*z.r) (by push_cast; linarith only [e])
  exact (mul_eq_zero.mp v.2).resolve_left ne

/-- No limit on how many rational affine weights may occur.
    At most one distinct value outside the rational affine line is allowed. -/
theorem binary_single_outside (pos : 0<a) (lt : a<1) (rel : a^3+k*a^2+m*a+l=0)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ j, LeftSet a (A.coeff j))
    (one : ∀ i j, ¬Affine a (B.coeff i) → ¬Affine a (B.coeff j) → B.coeff i=B.coeff j) :
    Binary A ∧ Binary B := by
  by_contra bad
  obtain ⟨σ,nonreal⟩ := nonreal_weight ma mb ha hb bits left bad
  have ind := independent_of_nonreal nonreal
  have h := quotient_positive rel nonreal
  obtain ⟨ml,mk,neg,_,_⟩ := band_of_positive pos lt rel h
  let t : Row := ⟨l,m,k,0,0,0,0,0,0⟩
  let x := A.natTrailingDegree
  let y := B.natTrailingDegree
  let P := down A x
  let S := down B y
  have bs : Binary (P*S) := shiftedProduct bits
  have hp : Nonneg P := fun j => by simp only [P,coeff_down]; exact ha _
  have hs : Nonneg S := fun j => by simp only [S,coeff_down]; exact hb _
  have swap : Binary (B*A) := by rwa [mul_comm]
  have h0 : P.coeff 0 ≠ 0 := by
    simpa only [P,x,coeff_down,Nat.zero_add] using coeff_natTrailingDegree_ne_zero.mpr ma.ne_zero
  have g0 : S.coeff 0 ≠ 0 := by
    simpa only [S,y,coeff_down,Nat.zero_add] using coeff_natTrailingDegree_ne_zero.mpr mb.ne_zero
  have r0 := bs 0
  rw [mul_coeff_zero] at r0
  have up : P.coeff 0 ≤ 1 := by simp only [P,coeff_down]; exact coeff_bound A B mb ha hb bits _
  have us : S.coeff 0 ≤ 1 := by simp only [S,coeff_down]; exact coeff_bound B A ma hb ha swap _
  obtain ⟨sp,ss⟩ := one_pair (hp 0) (hs 0) up us (r0.resolve_left (mul_ne_zero h0 g0))
  have use : ∃ i, P.coeff i=a := by
    by_contra no
    have binary : Binary A := by
      intro j
      rcases left j with z|o|e
      · exact .inl z
      · exact .inr o
      have hj : x≤j := by
        by_contra he
        have z : A.coeff j=0 := coeff_eq_zero_of_lt_natTrailingDegree (not_le.mp he)
        exact pos.ne (z.symm.trans e)
      exact (no ⟨j-x,by simpa only [P,coeff_down,Nat.sub_add_cancel hj] using e⟩).elim
    exact bad ⟨binary,binary_cofactor B A ma binary hb ha swap⟩
  obtain ⟨b,la,lb⟩ := extract_book (t:=t) pos lt rel ind sp ss hp hs bs
    (fun j => by simp only [P,coeff_down];exact left _) use
  have rp (i : ℕ) : B.coeff (i+y)=WeightB a (b.L i) := by simpa only [S,coeff_down] using lb i
  have stop := halfStop b rel neg pos lt la lb sp ss hp hs bs
  have same (i j : ℕ) (hi : (b.L i).r≠0) (hj : (b.L j).r≠0) :
      (b.L i).q=(b.L j).q ∧ (b.L i).r=(b.L j).r ∧ (b.L i).w=(b.L j).w := by
    apply coordinate_unique ind
    rw [←rp,←rp]
    exact one _ _ (by rw [rp,affine_iff ind];exact hi) (by rw [rp,affine_iff ind];exact hj)
  have h2 := b.second.2
  have rb : RBits b := by
    intro i
    by_cases z : (b.L i).r=0
    · exact .inl z
    exact .inr (((same i (2*b.p) z (by omega)).2.1).trans h2)
  obtain ⟨⟨q2,_⟩,third⟩ := b.two_quadratics ⟨ml,mk⟩ rb stop
  have eq := (same (2*b.p) (3*b.p) (by omega) (by unfold At at third;omega)).1
  unfold At at third
  omega

end Green28R40
