import ThinEnds

noncomputable section
open Polynomial Green28 Green28R03

namespace Green28R04

private structure UnitPair (A B : Poly) : Prop where
  ma : A.Monic
  mb : B.Monic
  ha : Nonneg A
  hb : Nonneg B
  bf : Binary (A*B)
  a0 : A.coeff 0=1
  b0 : B.coeff 0=1

private theorem UnitPair.flip {A B : Poly} (f : UnitPair A B) : UnitPair A.reverse B.reverse := by
  refine ⟨monic_reflect_unit _ _ le_rfl f.a0,monic_reflect_unit _ _ le_rfl f.b0,
    fun i => (coeff_reverse A i).symm ▸ f.ha _,fun i => (coeff_reverse B i).symm ▸ f.hb _,?_,?_,?_⟩
  · rw [← reverse_mul_of_domain]
    exact (bit_reflect _ _).2 f.bf
  · simpa only [coeff_zero_reverse] using f.ma.leadingCoeff
  · simpa only [coeff_zero_reverse] using f.mb.leadingCoeff

private theorem UnitPair.small {A B : Poly} (f : UnitPair A B) (small : B.natDegree≤2) :
    Binary B :=
  small_factor_binary B A f.mb f.ma f.hb f.ha (by rw [mul_comm]; exact f.bf)
    (by simp [mul_coeff_zero,f.a0,f.b0]) small

private theorem UnitPair.kill {A B : Poly} (f : UnitPair A B) (i j : ℕ) (ip : 0<i)
    (sum : i+j=B.natDegree) (bj : B.coeff j≠0) : A.coeff i=0 := by
  by_contra ai
  have e := unit_pair_unique A B f.ha f.hb f.bf 0 B.natDegree i j f.a0 f.mb.coeff_natDegree
    ai bj (by omega)
  omega

private theorem UnitPair.first {A B : Poly} (f : UnitPair A B) (a1 : A.coeff 1=0) :
    Bit (B.coeff 1) := by
  have one := coeff_single_pair A B 0 1 (by
    intro u v sum au _
    by_cases e : u=1
    · exact False.elim (au (e ▸ a1))
    · omega)
  simpa only [one,f.a0,one_mul] using f.bf (0+1)

/-- The sole shape left by the unrestricted one-sided width-two recurrence. -/
def FractionalSecond (B : Poly) : Prop :=
  B.coeff 1=0 ∧ 0<B.coeff 2 ∧ B.coeff 2<1 ∧
    ∀ j, B.coeff j≠0 → j=0 ∨ j=2 ∨ j=B.natDegree

private theorem left_two {A B : Poly} (f : UnitPair A B)
    (band : ∀ j, B.coeff j≠0 → j≤2 ∨ j=B.natDegree) :
    Binary B ∨ FractionalSecond B := by
  by_cases small : B.natDegree≤2
  · exact Or.inl (f.small small)
  by_cases betaZero : B.coeff 2=0
  · left
    apply thin_ends_binary A B f.ma f.mb f.ha f.hb f.bf f.a0 f.b0 1 0 (by decide)
    intro j bj
    have loc := band j bj
    have two : j≠2 := fun e => bj (e ▸ betaZero)
    omega
  have boundsA := coeff_bound A B f.mb f.ha f.hb f.bf
  have boundsB := coeff_bound B A f.ma f.hb f.ha (by rw [mul_comm]; exact f.bf)
  have positive := lt_of_le_of_ne (f.hb 2) (Ne.symm betaZero)
  by_cases betaOne : B.coeff 2=1
  · left
    intro j
    by_cases bj : B.coeff j=0
    · exact Or.inl bj
    have loc := band j bj
    by_cases top : j=B.natDegree
    · exact Or.inr (top ▸ f.mb.coeff_natDegree)
    have where_j : j=0 ∨ j=1 ∨ j=2 := by omega
    rcases where_j with rfl | rfl | rfl
    · exact Or.inr f.b0
    · apply f.first
      by_contra a1
      have e := unit_pair_unique A B f.ha f.hb f.bf 0 2 1 1 f.a0 betaOne a1 bj (by decide)
      omega
    · exact Or.inr betaOne
  have frac := lt_of_le_of_ne (boundsB 2) betaOne
  have alphaZero : B.coeff 1=0 := by
    by_contra alpha
    have adjacent (i : ℕ) (before : i+1<B.natDegree) : A.coeff i≠0 ∨ A.coeff (i+1)≠0 := by
      induction i with
      | zero => exact Or.inl (f.a0 ▸ one_ne_zero)
      | succ i ih =>
        by_cases mid : A.coeff (i+1)=0
        · right
          intro next
          have earlier := (ih (by omega)).resolve_right (fun ne => ne mid)
          have single := coeff_single_pair A B i 2 (by
            intro u v sum au bv
            have loc := band v bv
            by_cases e₀ : v=0
            · exact False.elim (au ((show u=i+2 by omega) ▸ next))
            by_cases e₁ : v=1
            · exact False.elim (au ((show u=i+1 by omega) ▸ mid))
            omega)
          have pos := mul_pos (lt_of_le_of_ne (f.ha i) earlier.symm) positive
          have lt : A.coeff i*B.coeff 2<1 := calc
            _ ≤ 1*B.coeff 2 := mul_le_mul_of_nonneg_right (boundsA i) (f.hb 2)
            _ < 1 := by simpa only [one_mul] using frac
          rcases f.bf (i+2) with h|h <;> rw [single] at h <;> linarith
        · exact Or.inl mid
    have stop := adjacent (B.natDegree-2) (by omega)
    have first := f.kill (B.natDegree-2) 2 (by omega) (by omega) betaZero
    have next := f.kill (B.natDegree-2+1) 1 (by omega) (by omega) alpha
    exact stop.elim (fun ne => ne first) (fun ne => ne next)
  right
  refine ⟨alphaZero,positive,frac,?_⟩
  intro j bj
  have loc := band j bj
  have one : j≠1 := fun e => bj (e ▸ alphaZero)
  omega

private theorem middle_two {A B : Poly} (f : UnitPair A B)
    (band : ∀ j, B.coeff j≠0 → j≤1 ∨ B.natDegree≤j+1) : Binary B := by
  by_cases small : B.natDegree≤2
  · exact f.small small
  by_cases alpha : B.coeff 1=0
  · apply thin_ends_binary A B f.ma f.mb f.ha f.hb f.bf f.a0 f.b0 0 1 (by decide)
    intro j bj
    have loc := band j bj
    have one : j≠1 := fun e => bj (e ▸ alpha)
    omega
  by_cases gamma : B.coeff (B.natDegree-1)=0
  · apply thin_ends_binary A B f.ma f.mb f.ha f.hb f.bf f.a0 f.b0 1 0 (by decide)
    intro j bj
    have loc := band j bj
    have prev : j≠B.natDegree-1 := fun e => bj (e ▸ gamma)
    omega
  have first := f.first (f.kill 1 (B.natDegree-1) (by decide) (by omega) gamma)
  have last : Bit (B.coeff (B.natDegree-1)) := by
    have dr : B.reverse.natDegree=B.natDegree := degree_reflect_unit _ _ le_rfl f.b0
    have jp : B.natDegree-1≤B.natDegree := by omega
    have ref : B.reverse.coeff (B.natDegree-1)≠0 := by
      rw [coeff_reverse,revAt_le jp,show B.natDegree-(B.natDegree-1)=1 by omega]
      exact alpha
    have one := f.flip.first (f.flip.kill 1 (B.natDegree-1) (by decide) (by omega) ref)
    rwa [coeff_reverse,revAt_le (by omega : 1≤B.natDegree)] at one
  intro j
  by_cases bj : B.coeff j=0
  · exact Or.inl bj
  have loc := band j bj
  have le := le_natDegree_of_ne_zero bj
  have where_j : j=0 ∨ j=1 ∨ j=B.natDegree-1 ∨ j=B.natDegree := by omega
  rcases where_j with e|e|e|e
  · exact Or.inr (e ▸ f.b0)
  · exact e ▸ first
  · exact e ▸ last
  · exact Or.inr (e ▸ f.mb.coeff_natDegree)

/-- Without any product geometry, a nonbinary factor of total end width at most
two would be a fractional second monomial between units, in one orientation. -/
theorem thin_two_dichotomy (A B : Poly) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bf : Binary (A*B)) (a0 : A.coeff 0=1)
    (b0 : B.coeff 0=1) (q z : ℕ) (width : q+z≤2)
    (band : ∀ j, B.coeff j≠0 → j≤q ∨ B.natDegree≤j+z) :
    Binary B ∨ FractionalSecond B ∨ FractionalSecond B.reverse := by
  let f : UnitPair A B := ⟨ma,mb,ha,hb,bf,a0,b0⟩
  by_cases thin : q+z≤1
  · exact Or.inl (thin_ends_binary A B ma mb ha hb bf a0 b0 q z thin band)
  by_cases left : z=0
  · rcases left_two f (fun j bj => by have loc := band j bj; have le := le_natDegree_of_ne_zero bj; omega) with h|h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
  by_cases mid : z=1
  · exact Or.inl (middle_two f (fun j bj => by have loc := band j bj; omega))
  have dr : B.reverse.natDegree=B.natDegree := degree_reflect_unit _ _ le_rfl b0
  have reflected := left_two f.flip (fun j bj => by
    have le := le_natDegree_of_ne_zero bj
    rw [dr] at le ⊢
    rw [coeff_reverse,revAt_le le] at bj
    have loc := band _ bj
    omega)
  exact reflected.elim (fun h => Or.inl ((bit_reflect B _).1 h)) (fun h => Or.inr (Or.inr h))

private theorem no_second {A B : Poly} (f : UnitPair A B) (p g : ℕ)
    (gp : 0<g) (pg : p≤g) (degree : B.natDegree=g+2)
    (separated : ∀ i, A.coeff i≠0 → i≤p ∨ p+g≤i) : ¬ FractionalSecond B := by
  rintro ⟨_,positive,frac,band⟩
  have bad : ¬ Bit (B.coeff 2) := by
    rintro (h|h) <;> linarith
  by_cases one : g=1
  · have full := thin_ends_binary A B f.ma f.mb f.ha f.hb f.bf f.a0 f.b0 0 1 (by decide)
        (fun j bj => by have loc := band j bj; omega)
    exact bad (full 2)
  by_cases two : g=2
  · have nil := f.kill 2 2 (by decide) (by omega) positive.ne'
    have single := coeff_single_pair A B 0 2 (by
      intro u v sum au bv
      have loc := band v bv
      by_cases e : v=0
      · exact False.elim (au ((show u=2 by omega) ▸ nil))
      · omega)
    apply bad
    simpa only [single,f.a0,one_mul] using f.bf (0+2)
  let t := min (p+2) (B.natDegree-1)
  have eq := cut_mul A B (· ≤ t) (· ≤ p) (· ≤ 2) (by
    intro i j ai bj
    have locA := separated i ai
    have locB := band j bj
    dsimp only [t]
    constructor
    · intro small
      rw [le_min_iff] at small
      omega
    · rintro ⟨ip,j2⟩
      apply le_min (by omega)
      by_contra outside
      have boundary := f.kill i j (by omega) (by omega) bj
      exact ai boundary)
  have pure := eq ▸ cut_bin (A*B) (· ≤ t) f.bf
  have mons := monic_prefix_factors A B p 2 f.ha f.hb f.a0 f.b0
    (coeff_bound A B f.mb f.ha f.hb f.bf)
    (coeff_bound B A f.ma f.hb f.ha (by rw [mul_comm]; exact f.bf)) pure
  have top : (cut B (· ≤ 2)).coeff 2≠0 := by simpa using positive.ne'
  have degreeTwo := Nat.le_antisymm (prefix_deg B 2) (le_natDegree_of_ne_zero top)
  have unit := mons.2.coeff_natDegree
  rw [degreeTwo] at unit
  exact bad (Or.inr (by simpa using unit))

/-- In an unequal two-block crossing the gap in the full product also excludes
the residual trinomial, including the equality at the isolated prefix boundary. -/
theorem width_two_oriented (A B : Poly) (v w g : ℕ) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bf : Binary (A*B)) (a0 : A.coeff 0=1)
    (b0 : B.coeff 0=1) (between : 0<g) (orient₁ : v≤w+g) (orient₂ : w≤v+g)
    (deg : A.natDegree+B.natDegree=v+g+w) (bg : B.natDegree≤min v w)
    (budget : min v w≤g+2) (gap : ∀ n, (A*B).coeff n≠0 → n≤v ∨ v+g≤n)
    (q z : ℕ) (width : q+z+g=B.natDegree)
    (band : ∀ j, B.coeff j≠0 → j≤q ∨ B.natDegree≤j+z) : Binary B := by
  by_cases thin : q+z≤1
  · exact thin_ends_binary A B ma mb ha hb bf a0 b0 q z thin band
  let f : UnitPair A B := ⟨ma,mb,ha,hb,bf,a0,b0⟩
  have width2 : q+z=2 := by omega
  have degree : B.natDegree=g+2 := by omega
  have pv : v-B.natDegree≤g := by omega
  have pw : w-B.natDegree≤g := by omega
  obtain bin | left | right := thin_two_dichotomy A B ma mb ha hb bf a0 b0 q z width2.le band
  · exact bin
  · apply False.elim (no_second f (v-B.natDegree) g between pv degree ?_ left)
    intro i ai
    have loc := gap (i+B.natDegree) (nonzero_sum A B ha hb ai (mb.coeff_natDegree ▸ one_ne_zero))
    omega
  · have drA : A.reverse.natDegree=A.natDegree := degree_reflect_unit _ _ le_rfl a0
    have drB : B.reverse.natDegree=B.natDegree := degree_reflect_unit _ _ le_rfl b0
    apply False.elim (no_second f.flip (w-B.natDegree) g between pw (drB.trans degree) ?_ right)
    intro i ai
    have ib := le_natDegree_of_ne_zero ai
    rw [drA] at ib
    rw [coeff_reverse,revAt_le ib] at ai
    have loc := gap (A.natDegree-i+0) (nonzero_sum A B ha hb ai (b0 ▸ one_ne_zero))
    omega

end Green28R04
