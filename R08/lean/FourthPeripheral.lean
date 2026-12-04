import FourthSuccessor

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R05

namespace Green28R08
variable {A B : Poly} {g p q : ℕ}

/-- At p=g+2 the width-two residual would give a complete quadratic subproduct
    with a fractional leading coefficient. -/
theorem fourth_fractional_impossible (c : BandFrame A B g 4 (g+2)) (hg : 5≤g) :
    ¬FractionalSecond B := by
  rintro ⟨b1,beta,strict,shape⟩
  let b := B.natDegree
  have db : b=g+2 := by have := c.db; dsimp [b]; omega
  have betaNZ := ne_of_gt beta
  have gap : A.coeff (b+1)=0 := by
    by_contra nz
    have loc := first_A_band c (b+1) nz
    omega
  have hole0 : A.coeff b=0 := by
    by_contra nz
    have clash := unit_pair_unique A B c.ha c.hb c.bf 0 b b 0 c.a0 c.bt nz (c.b0 ▸ one_ne_zero) (by omega)
    omega
  have hole2 : A.coeff (b-2)=0 := by
    by_contra nz
    have clash := unit_pair_unique A B c.ha c.hb c.bf 0 b (b-2) 2 c.a0 c.bt nz betaNZ (by omega)
    omega
  have one : Bit (A.coeff 1) := by
    have eq := coeff_single_pair A B 1 0 (by
      intro i j ij _ bj
      have ne : j≠1 := fun e => bj (e ▸ b1)
      omega)
    simpa only [eq,c.b0,mul_one] using c.bf (1+0)
  have hole1 : A.coeff (b-1)=0 := by
    by_contra nz
    rcases one with az | au
    · have eq := coeff_single_pair A B (b-1) 2 (by
        intro i j ij ai bj
        have form : j=0 ∨ j=2 ∨ j=b := shape j bj
        have na : i≠1 := fun e => ai (e ▸ az)
        have nb : i≠b+1 := fun e => ai (e ▸ gap)
        omega)
      have pos := (c.bf ((b-1)+2)).resolve_left (eq ▸ mul_ne_zero nz betaNZ)
      have unit := (one_pair (c.ha _) (c.hb _) (c.ua _) (c.ub _) (eq.symm ▸ pos)).2
      linarith
    · have clash := unit_pair_unique A B c.ha c.hb c.bf 1 b (b-1) 2 au c.bt nz betaNZ (by omega)
      omega
  have eq : cut (A*B) (·<b)=cut A (·≤g+2)*cut B (·≤2) := by
    apply cut_mul
    intro i j ai bj
    have form : j=0 ∨ j=2 ∨ j=b := shape j bj
    have n0 : i≠b := fun e => ai (e ▸ hole0)
    have n1 : i≠b-1 := fun e => ai (e ▸ hole1)
    have n2 : i≠b-2 := fun e => ai (e ▸ hole2)
    omega
  have low := rectangle_prefix c _ (by decide : 2≤4) eq
  have bb : Bit (B.coeff 2) := by simpa using low 2
  rcases bb with zero | unit <;> linarith

theorem fourth_double_successor (c : BandFrame A B g 4 (g+2)) (hg : 5≤g) (small : q≤2)
    (band : ∀ j, B.coeff j≠0 → j≤q ∨ g+q≤j) : Binary B := by
  have db := c.db
  obtain bits | bad | bad := thin_two_dichotomy A B c.ma c.mb c.ha c.hb c.bf c.a0 c.b0
    q (B.natDegree-(g+q)) (by omega) (by intro j nz; have loc := band j nz; omega)
  · exact bits
  · exact (fourth_fractional_impossible c hg bad).elim
  · exact (fourth_fractional_impossible c.reflected hg bad).elim

/-- A support cover suffices. No actual crossing witness or fairness hypothesis
    on a block or a window is needed once the cover and budget are available. -/
theorem fourth_with_cover (c : BandFrame A B g 4 p) (hg : 5≤g) (large : g≤p)
    (budget : p+q≤g+4) (band : ∀ j, B.coeff j≠0 → j≤q ∨ g+q≤j) : Binary A ∧ Binary B := by
  suffices bb : Binary B from ⟨binary_cofactor A B c.mb bb c.ha c.hb c.bf,bb⟩
  by_cases eq : p=g
  · subst p
    exact fourth_equal c hg (by omega) band
  by_cases succ : p=g+1
  · subst p
    exact fourth_successor c hg (by omega) band
  by_cases two : p=g+2
  · subst p
    exact fourth_double_successor c hg (by omega) band
  have db := c.db
  apply thin_ends_binary A B c.ma c.mb c.ha c.hb c.bf c.a0 c.b0 q (B.natDegree-(g+q))
    (by omega)
  intro j bj
  have loc := band j bj
  omega

/-- Fourth layer, every actual crossing of deficit at least g. -/
theorem fourth_large_deficit (c : BandFrame A B g 4 p) (cross : BandCrossing A B g 4)
    (hg : 5≤g) (large : g≤p) : Binary A ∧ Binary B := by
  obtain ⟨s,q,f⟩ := c.bands cross
  exact fourth_with_cover c hg large f.budget f.bBand

end Green28R08
