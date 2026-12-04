import UnequalClosed
import ProofEither

noncomputable section
open Polynomial Green28 Green28R03

namespace Green28R04

/-- A restriction on the factor in a particular factorization, with arbitrary degree. -/
def EndFactorBound (e : ℕ) : Prop :=
  ∀ A B : Poly, A.Monic → B.Monic → Nonneg A → Nonneg B → Binary (A*B) →
    A.coeff 0=1 → B.coeff 0=1 → ∀ q z : ℕ, q+z≤e →
      (∀ j, B.coeff j≠0 → j≤q ∨ B.natDegree≤j+z) → Binary B

/-- The total number of occupied positions is bounded independently of the separation. -/
theorem card_of_two_ends (B : Poly) (q z : ℕ)
    (band : ∀ j, B.coeff j≠0 → j≤q ∨ B.natDegree≤j+z) : B.support.card≤q+z+2 := by
  classical
  have sub : B.support ⊆ Finset.range (q+1) ∪ Finset.Icc (B.natDegree-z) B.natDegree := by
    intro j hj
    have bj := mem_support_iff.mp hj
    have le := le_natDegree_of_ne_zero bj
    rcases band j bj with low|high
    · exact Finset.mem_union_left _ (Finset.mem_range.mpr (by omega))
    · exact Finset.mem_union_right _ (Finset.mem_Icc.mpr ⟨by omega,le⟩)
  have u := Finset.card_union_le (Finset.range (q+1)) (Finset.Icc (B.natDegree-z) B.natDegree)
  have c := Finset.card_le_card sub
  simp only [Finset.card_range, Nat.card_Icc] at u
  omega

/-- A crossing shorter factor occupies only its own end bands. Their widths sum
to its degree minus the distance between the two block endpoints. -/
theorem crossing_ends (B : Poly) (v g s : ℕ) (sv : s≤v) (cross : v+g≤s+B.natDegree)
    (no_gap : ∀ j, B.coeff j≠0 → s+j≤v ∨ v+g≤s+j) :
    ∃ q z : ℕ, q+z+g=B.natDegree ∧
      ∀ j, B.coeff j≠0 → j≤q ∨ B.natDegree≤j+z := by
  refine ⟨v-s,(s+B.natDegree)-(v+g),by omega,?_⟩
  intro j bj
  have := no_gap j bj
  omega

/-- Geometry retained at a crossing, including the two block lengths and the gap. -/
def CrossingTest (e : ℕ) : Prop :=
  ∀ (A B : Poly) (v w g : ℕ), A.Monic → B.Monic → Nonneg A → Nonneg B →
    Binary (A*B) → A.coeff 0=1 → B.coeff 0=1 → 0<g → v≤w+g → w≤v+g →
    A.natDegree+B.natDegree=v+g+w → B.natDegree≤min v w → min v w≤g+e →
    (∀ n,(A*B).coeff n≠0 → n≤v ∨ v+g≤n) → ∀ q z : ℕ, q+z+g=B.natDegree →
    (∀ j,B.coeff j≠0 → j≤q ∨ B.natDegree≤j+z) → Binary B

theorem endFactor_crossing {e : ℕ} (ends : EndFactorBound e) : CrossingTest e := by
  intro A B v w g ma mb ha hb bf a0 b0 _ _ _ _ bg budget _ q z width band
  exact ends A B ma mb ha hb bf a0 b0 q z (by omega) band

private theorem oriented (A B : Poly) (v w g e : ℕ) (test : CrossingTest e)
    (sep : 0<g) (o₁ : v≤w+g) (o₂ : w≤v+g) (deg : A.natDegree+B.natDegree=v+g+w)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bf : Binary (A*B)) (a0 : A.coeff 0=1) (b0 : B.coeff 0=1)
    (gap : ∀ n, (A*B).coeff n≠0 → n≤v ∨ v+g≤n) (bg : B.natDegree≤min v w)
    (budget : min v w≤g+e) (low : Fair (cut (A*B) (· ≤ v))) : Binary A ∧ Binary B := by
  let b := B.natDegree
  let s := (cut A (· ≤ v)).natDegree
  have sv : s≤v := prefix_deg A v
  have as_ : A.coeff s≠0 := prefix_top A v a0
  have gap' (i j : ℕ) (ai : A.coeff i≠0) (bj : B.coeff j≠0) :=
    gap (i+j) (nonzero_sum A B ha hb ai bj)
  have bbin : Binary B := by
    by_cases closed : s+b<v+g
    · have whole : cut B (· ≤ b)=B := by
        ext i
        by_cases ib : i≤b
        · simp [ib]
        · simp [ib,coeff_eq_zero_of_natDegree_lt (p:=B) (by omega : B.natDegree<i)]
      have eq := cut_mul A B (· ≤ v) (· ≤ v) (· ≤ b) (by
        intro i j ai bj
        have jb : j≤b := le_natDegree_of_ne_zero bj
        have no := gap' i j ai bj
        constructor
        · intro; exact ⟨by omega,jb⟩
        · rintro ⟨iv,_⟩
          have is_ : i≤s := le_natDegree_of_ne_zero (p:=cut A (· ≤ v)) (by simpa [iv] using ai)
          omega)
      have bin := eq ▸ cut_bin (A*B) (· ≤ v) bf
      have mons := monic_prefix_factors A B v b ha hb a0 b0 (coeff_bound A B mb ha hb bf)
        (coeff_bound B A ma hb ha (by rwa [mul_comm B A])) bin
      rw [whole] at eq
      exact (low _ _ mons.1 mb (cut_nn _ _ ha) hb eq.symm).2
    · obtain ⟨q,z,width,band⟩ := crossing_ends B v g s sv (by omega) (fun j bj => gap' s j as_ bj)
      exact test A B v w g ma mb ha hb bf a0 b0 sep o₁ o₂ deg bg budget gap q z width band
  exact ⟨binary_cofactor A B mb bbin ha hb bf,bbin⟩

/-- No window fairness is needed if the narrower block and the endpoint gap
differ by at most the known total end width e. -/
theorem intrinsic_crossing_transfer (F : Poly) (v w g e : ℕ) (test : CrossingTest e)
    (between : 0<g) (orient₁ : v≤w+g) (orient₂ : w≤v+g) (budget : min v w≤g+e)
    (bf : Binary F) (f0 : F.coeff 0=1) (df : F.natDegree=v+g+w)
    (band : ∀ n, F.coeff n≠0 → n≤v ∨ v+g≤n) (low : Fair (cut F (· ≤ v))) : Fair F := by
  intro A B ma mb ha hb eq
  subst F
  have degrees := (ma.natDegree_mul mb).symm.trans df
  rw [mul_coeff_zero] at f0
  obtain ⟨a0,b0⟩ := one_pair (ha 0) (hb 0) (coeff_bound A B mb ha hb bf 0)
    (coeff_bound B A ma hb ha (by rwa [mul_comm B A]) 0) f0
  have an := ma.coeff_natDegree
  have bn := mb.coeff_natDegree
  have ad := band (A.natDegree+0) (nonzero_sum _ _ ha hb (an ▸ one_ne_zero) (b0 ▸ one_ne_zero))
  have bd := band (0+B.natDegree) (nonzero_sum _ _ ha hb (a0 ▸ one_ne_zero) (bn ▸ one_ne_zero))
  have diff : A.natDegree≠B.natDegree := by
    intro same
    have clash := unit_pair_unique A B ha hb bf A.natDegree 0 0 B.natDegree an b0
      (a0 ▸ one_ne_zero) (bn ▸ one_ne_zero) (by omega)
    omega
  by_cases big : v+g≤A.natDegree
  · exact oriented A B v w g e test between orient₁ orient₂ degrees ma mb ha hb bf a0 b0 band (le_min (by omega) (by omega)) budget low
  · rw [mul_comm A B] at band low bf
    exact (oriented B A v w g e test between orient₁ orient₂ (by omega) mb ma hb ha bf b0 a0 band (le_min (by omega) (by omega)) budget low).symm

/-- Reversing unequal separated blocks leaves the endpoint distance g invariant. -/
theorem reverse_blocks_gap (V W : Poly) (v w g : ℕ) (sep : 0<g) (dv : V.natDegree=v)
    (dw : W.natDegree=w) (nw : W≠0) :
    (V+X^(v+g)*W).reverse=W.reverse+X^(w+g)*V.reverse := by
  have high : (X^(v+g)*W).natDegree=v+g+w := by
    rw [(monic_X_pow (v+g) : (X^(v+g) : Poly).Monic).natDegree_mul' nw,natDegree_X_pow,dw]
  have deg : (V+X^(v+g)*W).natDegree=v+g+w := by
    rw [natDegree_add_eq_right_of_natDegree_lt (by omega : V.natDegree<(X^(v+g)*W).natDegree),high]
  have lv := reflect_mul (1 : Poly) V (F:=w+g) (by simp) dv.le
  have hw := reflect_mul (X^(v+g) : Poly) W (F:=v+g) (by simp) dw.le
  have lo : reflect (w+g) (1 : Poly) = X^(w+g) := by simpa using (reflect_C (1 : ℝ) (w+g))
  have hi : reflect (v+g) (X^(v+g) : Poly)=1 := by simp [reflect_monomial]
  simp only [one_mul,lo] at lv
  rw [show (w+g)+v=v+g+w by omega] at lv
  simp only [hi,one_mul] at hw
  simp only [reverse,deg,reflect_add,lv,hw,dv,dw]
  exact add_comm _ _

theorem two_blocks_crossing_transfer (V W : Poly) (v w g e : ℕ) (test : CrossingTest e)
    (sep : 0<g) (orient₁ : v≤w+g) (orient₂ : w≤v+g) (budget : min v w≤g+e)
    (dv : V.natDegree=v) (dw : W.natDegree=w) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (one : Fair V ∨ Fair W) :
    Fair (V+X^(v+g)*W) := by
  have lower (U Z : Poly) (a b : ℕ) (du : U.natDegree=a) (dz : Z.natDegree=b)
      (bu : Binary U) (bz : Binary Z) (u0 : U.coeff 0=1) (z0 : Z.coeff 0=1)
      (o₁ : a≤b+g) (o₂ : b≤a+g) (limit : min a b≤g+e) (fair : Fair U) :
      Fair (U+X^(a+g)*Z) := by
    obtain ⟨bits,unit,degree,band,cutU⟩ := separated_data U Z a b (a+g) (by omega) du dz bu bz u0 z0
    exact intrinsic_crossing_transfer _ a b g e test sep o₁ o₂ limit bits unit degree band (cutU.symm ▸ fair)
  rcases one with fv|fw
  · exact lower V W v w dv dw bv bw v0 w0 orient₁ orient₂ budget fv
  have mon (U : Poly) (bu : Binary U) (u0 : U.coeff 0=1) : U.Monic := by
    have nz : U≠0 := by intro z; simp [z] at u0
    exact (bu _).resolve_left (by rw [coeff_natDegree]; exact leadingCoeff_ne_zero.mpr nz)
  have bits := (separated_data V W v w (v+g) (by omega) dv dw bv bw v0 w0).1
  apply fair_of_reverse_any _ bits
  rw [reverse_blocks_gap V W v w g sep dv dw (mon W bw w0).ne_zero]
  exact lower W.reverse V.reverse w v ((degree_reflect_unit W _ le_rfl w0).trans dw)
    ((degree_reflect_unit V _ le_rfl v0).trans dv) ((bit_reflect W _).2 bw) ((bit_reflect V _).2 bv)
    (by simpa only [coeff_zero_reverse] using mon W bw w0)
    (by simpa only [coeff_zero_reverse] using mon V bv v0) orient₂ orient₁ (by rwa [min_comm])
    ((Green28R02.fairness_reversal W bw w0).2 fw)

theorem two_blocks_end_transfer (V W : Poly) (v w g e : ℕ) (ends : EndFactorBound e)
    (sep : 0<g) (orient₁ : v≤w+g) (orient₂ : w≤v+g) (budget : min v w≤g+e)
    (dv : V.natDegree=v) (dw : W.natDegree=w) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (one : Fair V ∨ Fair W) :
    Fair (V+X^(v+g)*W) :=
  two_blocks_crossing_transfer V W v w g e (endFactor_crossing ends) sep orient₁ orient₂ budget
    dv dw bv bw v0 w0 one

end Green28R04
