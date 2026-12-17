import Palette40
import LastGap40

noncomputable section
open Polynomial Green28 Green28R29 Green28R34 Green28R38 Green28R39
namespace Green28R40

structure Input (a : ℝ) (A B : Poly) where
  t : Row
  b : Book t
  pos : 0<a
  lt : a<1
  rel : Cubic t a
  ind : Independent3 a
  nonreal : ∀ x : ℝ, 0 < x^2+((t.k:ℝ)+a)*x+((t.m:ℝ)+t.k*a+a^2)
  neg : t.l<0
  low : 0≤t.m
  bound : 1≤t.m+t.k
  left : ∀ i, A.coeff (i+A.natTrailingDegree)=WeightA a (b.L i)
  right : ∀ i, B.coeff (i+B.natTrailingDegree)=WeightB a (b.L i)
  stop : HalfStop b
  small : Small b
  out : ∃ i, ¬digit (b.L i).q
  count : (strictValues B).card=3
  degree : (minpoly ℤ a).natDegree=3

variable {a : ℝ} {A B : Poly}

theorem prepare (pos : 0<a) (lt : a<1)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ j, LeftSet a (A.coeff j))
    (few : (strictValues B).card≤3) (bad : ¬ (Binary A ∧ Binary B)) : Nonempty (Input a A B) := by
  obtain ⟨count,deg,k,m,l,rel⟩ := cubic_of_three ma mb ha hb bits left few bad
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
  have lp (i : ℕ) : A.coeff (i+x)=WeightA a (b.L i) := by simpa only [P,coeff_down] using la i
  have rp (i : ℕ) : B.coeff (i+y)=WeightB a (b.L i) := by simpa only [S,coeff_down] using lb i
  have small := small_of_three ind b few rp hb (coeff_bound B A ma hb ha swap)
  have stop := halfStop b rel neg pos lt la lb sp ss hp hs bs
  refine ⟨⟨t,b,pos,lt,rel,ind,h,neg,ml,mk,lp,rp,stop,small,?_,count,deg⟩⟩
  by_contra no
  apply bad
  apply binary_cubic pos lt rel ma mb ha hb bits left
  intro j
  by_cases hy : y≤j
  · have f : digit (b.L (j-y)).q := by
      by_contra e
      exact no ⟨_,e⟩
    refine ⟨(b.L (j-y)).w,_,(b.L (j-y)).r,f,?_⟩
    simpa only [Nat.sub_add_cancel hy] using rp (j-y)
  have z : B.coeff j=0 := coeff_eq_zero_of_lt_natTrailingDegree (not_le.mp hy)
  exact ⟨0,0,0,.inl rfl,by simp [z]⟩

end Green28R40
