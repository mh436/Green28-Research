import ThirdLayerCheck

noncomputable section
open Polynomial Green28 Green28R03 Green28R04

namespace Green28R05
variable {A B : Poly} {g p s q : ℕ}

theorem cubic_prefix (c : BandFrame A B g 3 p) {r t m : ℕ} (short : t ≤ 3)
    (eq : cut (A*B) (·≤m) = cut A (·≤r)*cut B (·≤t)) : Binary (cut B (·≤t)) := by
  have bits := eq ▸ cut_bin (A*B) (·≤m) c.bf
  obtain ⟨ma,mb⟩ := monic_prefix_factors _ _ _ _ c.ha c.hb c.a0 c.b0 c.ua c.ub bits
  exact Green28Review.cubic_factor _ _ ma mb (cut_nn _ _ c.ha) (cut_nn _ _ c.hb)
    bits (by simp [c.a0]) (by simp [c.b0]) ((prefix_deg B t).trans short)

theorem reflected_entry (P : Poly) {j : ℕ} (bound : j≤P.natDegree) :
    P.reverse.coeff (P.natDegree-j) = P.coeff j := by
  rw [coeff_reverse, revAt_le (by omega), show P.natDegree-(P.natDegree-j)=j by omega]

/-- A bit at the first upper-band position either vanishes or saturates the
    single coefficient on which the two possible prefix formulas disagree. -/
theorem edge_bit_prefix (c : BandFrame A B g 3 g) (hg : 4≤g) {r : ℕ} (small : r≤3)
    (band : ∀ j, B.coeff j≠0 → j≤r ∨ g+r≤j) (edge : Bit (B.coeff (g+r))) :
    Binary (cut B (·≤r)) := by
  have db := c.db
  have ab (i : ℕ) (ai : A.coeff i≠0) : i≤g ∨ 2*g≤i := by
    have h := c.incl i B.natDegree ai (c.bt ▸ one_ne_zero)
    omega
  rcases edge with zero | unit
  · apply cubic_prefix c small (m:=g+r) (r:=g)
    apply cut_mul
    intro i j ai bj
    have h := ab i ai
    have b := band j bj
    have ne : j≠g+r := fun e => bj (e ▸ zero)
    omega
  · apply cubic_prefix c small (m:=g+r-1) (r:=g)
    apply cut_mul
    intro i j ai bj
    have h := ab i ai
    have b := band j bj
    constructor
    · omega
    · rintro ⟨ig,jr⟩
      by_contra! ex
      have clash := unit_pair_unique A B c.ha c.hb c.bf 0 (g+r) i j c.a0 unit ai bj (by omega)
      omega

theorem width_one_prefix (c : BandFrame A B g 3 g) (hg : 4≤g)
    (band : ∀ j, B.coeff j≠0 → j≤1 ∨ g+1≤j) : Bit (B.coeff 1) := by
  by_cases edge : B.coeff (g+1)=0
  · have lo := edge_bit_prefix c hg (by decide : 1≤3) band (Or.inl edge)
    simpa using lo 1
  have db := c.db
  have a2 : A.coeff 2=0 := by
    by_contra nz
    have clash := unit_pair_unique A B c.ha c.hb c.bf 0 B.natDegree 2 (g+1) c.a0 c.bt nz edge (by omega)
    omega
  have b2 : B.coeff 2=0 := by
    by_contra nz
    have al := band 2 nz
    omega
  by_cases a1 : A.coeff 1=0
  · have eq := coeff_single_pair A B 0 1 (by
      intro i j ij ai _
      have ne : i≠1 := fun e => ai (e ▸ a1)
      omega)
    simpa only [eq,c.a0,one_mul] using c.bf (0+1)
  by_cases b1 : B.coeff 1=0
  · exact Or.inl b1
  have eq := coeff_single_pair A B 1 1 (by
    intro i j ij ai bj
    have ne : i≠2 := fun e => ai (e ▸ a2)
    have nf : j≠2 := fun e => bj (e ▸ b2)
    omega)
  have value := (c.bf (1+1)).resolve_left (eq ▸ mul_ne_zero a1 b1)
  exact Or.inr (one_pair (c.ha 1) (c.hb 1) (c.ua 1) (c.ub 1) (eq.symm ▸ value)).2

theorem small_end_first (c : BandFrame A B g 3 g) (hg : 4≤g) {r : ℕ} (small : r≤1)
    (band : ∀ j, B.coeff j≠0 → j≤r ∨ g+r≤j) : Binary B := by
  have db := c.db
  have low (j : ℕ) (hj : j≤r) : Bit (B.coeff j) := by
    by_cases zero : j=0
    · exact Or.inr (zero ▸ c.b0)
    have rr : r=1 := by omega
    have jj : j=1 := by omega
    subst r
    subst j
    exact width_one_prefix c hg band
  let z := 3-r
  have zr : r+z=3 := by dsimp [z]; omega
  have revBand (j : ℕ) (nz : B.reverse.coeff j≠0) : j≤z ∨ g+z≤j := by
    have jb := (le_natDegree_of_ne_zero nz).trans B.reverse_natDegree_le
    rw [coeff_reverse,revAt_le jb] at nz
    have b := band _ nz
    omega
  have revEdge : Bit (B.reverse.coeff (g+z)) := by
    rw [coeff_reverse, revAt_le (by omega), show B.natDegree-(g+z)=r by omega]
    exact low r le_rfl
  have back := edge_bit_prefix c.reflected hg (by omega : z≤3) revBand revEdge
  intro j
  by_cases nz : B.coeff j=0
  · exact Or.inl nz
  rcases band j nz with lo|hi
  · exact low j lo
  have bound := le_natDegree_of_ne_zero nz
  have jr : B.natDegree-j≤z := by omega
  simpa only [coeff_cut,if_pos jr,reflected_entry B bound] using back (B.natDegree-j)

theorem deficit_equal (c : BandFrame A B g 3 g) (f : BandGeometry A B g 3 g s q)
    (hg : 4≤g) : Binary B := by
  have db := c.db
  have budget := f.budget
  by_cases small : q≤1
  · exact small_end_first c hg small f.bBand
  apply (bit_reflect B B.natDegree).1
  apply small_end_first c.reflected hg (r:=3-q) (by omega)
  intro j nz
  have jb := (le_natDegree_of_ne_zero nz).trans B.reverse_natDegree_le
  rw [coeff_reverse,revAt_le jb] at nz
  have band := f.bBand _ nz
  omega

/-- In the width-two trinomial residual the leading monomial of B forces
    two holes at the end of the first A band. -/
theorem fractional_impossible (c : BandFrame A B g 3 (g+1)) (hg : 4≤g) :
    ¬FractionalSecond B := by
  rintro ⟨b1,beta,strict,shape⟩
  let b := B.natDegree
  have db : b+(g+1)=2*g+3 := c.db
  have betaNZ := ne_of_gt beta
  have hole (i : ℕ) (lo : g+1<i) (hi : i<2*g+1) : A.coeff i=0 := by
    by_contra nz
    have inc := c.incl i B.natDegree nz (c.bt ▸ one_ne_zero)
    change i+b≤2*g+3 ∨ 3*g+3≤i+b at inc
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
        have nb : i≠b+1 := fun e => ai (e ▸ hole (b+1) (by omega) (by omega))
        omega)
      have pos := (c.bf ((b-1)+2)).resolve_left (eq ▸ mul_ne_zero nz betaNZ)
      have h := (one_pair (c.ha _) (c.hb _) (c.ua _) (c.ub _) (eq.symm ▸ pos)).2
      linarith
    · have clash := unit_pair_unique A B c.ha c.hb c.bf 1 b (b-1) 2 au c.bt nz betaNZ (by omega)
      omega
  have eq : cut (A*B) (·≤b-1)=cut A (·≤g+1)*cut B (·≤2) := by
    apply cut_mul
    intro i j ai bj
    have form : j=0 ∨ j=2 ∨ j=b := shape j bj
    have na : i≠b-2 := fun e => ai (e ▸ hole2)
    have nb : i≠b-1 := fun e => ai (e ▸ hole1)
    omega
  have small := cubic_prefix c (by decide : 2≤3) eq
  have bb : Bit (B.coeff 2) := by simpa using small 2
  rcases bb with hz|hu <;> linarith

theorem deficit_successor (c : BandFrame A B g 3 (g+1))
    (f : BandGeometry A B g 3 (g+1) s q) (hg : 4≤g) : Binary B := by
  have db := c.db
  have budget := f.budget
  obtain bits | bad | bad := thin_two_dichotomy A B c.ma c.mb c.ha c.hb c.bf c.a0 c.b0
    q (B.natDegree-(g+q)) (by omega) (by
      intro j nz
      have band := f.bBand j nz
      omega)
  · exact bits
  · exact (fractional_impossible c hg bad).elim
  · exact (fractional_impossible c.reflected hg bad).elim

end Green28R05
