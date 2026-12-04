import ProofEither
import Unequal

/-! The displayed support has unequal block data (65,45,98). The nominal prefix
has width 33 but its actual degree is two. Reversing the nominal degree-twelve
suffix gives degree nine. The only finite fairness bounds used here are the
kernel-verified degree-two and degree-ten results. -/

noncomputable section
open Polynomial Finset Green28

namespace Green28R03

/-- Every element of the displayed finite support carries coefficient one. -/
def supportPolynomial (S : Finset ℕ) : Poly := ∑ i ∈ S, X^i

@[simp] theorem supportPolynomial_coeff (S : Finset ℕ) (n : ℕ) :
    (supportPolynomial S).coeff n = if n ∈ S then 1 else 0 := by
  classical
  simp [supportPolynomial,finset_sum_coeff,coeff_X_pow]

def witness143Support : Finset ℕ :=
  {0,1,2,36,37,38,39,40,41,43,44,45,65,98,99,100,101,104,108,
   134,135,136,137,138,139,141,142,143}

def witness143 : Poly := supportPolynomial witness143Support

/-- The indicated nontrivial seven-by-four support product expands exactly to the witness. -/
theorem witness143_factorization :
    witness143 = supportPolynomial {0,1,2,65,98,99,100} * supportPolynomial {0,36,39,43} := by
  let S : Finset ℕ := {0,1,2,65,98,99,100}
  let T : Finset ℕ := {0,36,39,43}
  let plus := fun z : ℕ × ℕ => z.1+z.2
  have sums : (S ×ˢ T).image plus=witness143Support := by
    dsimp only [S,T,plus]
    decide
  have unique : Set.InjOn plus (S ×ˢ T : Finset (ℕ × ℕ)) := by
    apply Finset.card_image_iff.mp
    dsimp only [S,T,plus]
    decide
  change supportPolynomial witness143Support = supportPolynomial S * supportPolynomial T
  simp only [supportPolynomial,← sums,Finset.sum_image unique,Finset.sum_product,
    Finset.sum_mul_sum,plus,pow_add]

private theorem ranges143 {n : ℕ} (hn : witness143.coeff n ≠ 0) :
    n ≤ 2 ∨ (36≤n ∧ n≤45) ∨ n=65 ∨ (98≤n ∧ n≤108) ∨ (134≤n ∧ n≤143) := by
  have mem : n∈witness143Support := by
    by_contra outside
    exact hn (by simp [witness143,outside])
  simp only [witness143Support,Finset.mem_insert,Finset.mem_singleton] at mem
  omega

theorem witness143_binary : Binary witness143 := by
  intro n
  by_cases mem : n∈witness143Support <;> simp [witness143,mem]

private theorem member143 (n : ℕ) (mem : n∈witness143Support) : witness143.coeff n=1 := by
  simp [witness143,mem]

private theorem prefix143_nonzero (t n : ℕ) (nz : (cut witness143 (· ≤ t)).coeff n≠0) :
    n≤t ∧ witness143.coeff n≠0 := by
  by_cases nt : n≤t
  · exact ⟨nt,by simpa only [coeff_cut,if_pos nt] using nz⟩
  · simp [nt] at nz

/-- The exact unequal-block windows have degrees two and twelve. The latter has
    a factor X^3 before its nonzero coefficients of span nine. -/
theorem witness143_windows :
    cut witness143 (· ≤ 32) = supportPolynomial {0,1,2} ∧
    down witness143 131 = X^3*supportPolynomial {0,1,2,3,4,5,7,8,9} := by
  constructor <;> ext i
  · rw [coeff_cut,supportPolynomial_coeff]
    by_cases up : i≤32
    · have mem : i∈witness143Support ↔ i∈({0,1,2} : Finset ℕ) := by
        simp only [witness143Support,Finset.mem_insert,Finset.mem_singleton]
        omega
      simp only [if_pos up,witness143,supportPolynomial_coeff,mem]
    · have out : i∉({0,1,2} : Finset ℕ) := by
        simp only [Finset.mem_insert,Finset.mem_singleton]
        omega
      simp [up,out]
  · rw [coeff_down,coeff_X_pow_mul']
    by_cases hi : 3≤i
    · have mem : i+131 ∈ witness143Support ↔ i-3 ∈ ({0,1,2,3,4,5,7,8,9} : Finset ℕ) := by
        simp only [witness143Support,Finset.mem_insert,Finset.mem_singleton]
        omega
      simp only [if_pos hi,witness143,supportPolynomial_coeff,mem]
    · have out : i+131 ∉ witness143Support := by
        simp only [witness143Support,Finset.mem_insert,Finset.mem_singleton]
        omega
      simp [hi,witness143,out]

/-- The low block degree, two window degrees and the first nonzero index of the last
    window are determined in the kernel from the 28 displayed exponents. -/
theorem witness143_geometry : witness143.natDegree=143 ∧
    (cut witness143 (· ≤ 65)).natDegree=65 ∧ (cut witness143 (· ≤ 32)).natDegree=2 ∧
    (down witness143 131).natDegree=12 ∧ (down witness143 131).natTrailingDegree=3 := by
  have c143 := member143 143 (by decide)
  have c134 := member143 134 (by decide)
  have d : witness143.natDegree=143 := by
    apply natDegree_eq_of_le_of_coeff_ne_zero _ (c143 ▸ one_ne_zero)
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro n hn
    by_contra nz
    have := ranges143 nz
    omega
  have l : (cut witness143 (· ≤ 65)).natDegree=65 := by
    apply natDegree_eq_of_le_of_coeff_ne_zero (prefix_deg _ _)
    simpa only [coeff_cut,if_pos (le_rfl : 65≤65),member143 65 (by decide)] using
      (one_ne_zero : (1 : ℝ)≠0)
  have f : (cut witness143 (· ≤ 32)).natDegree=2 := by
    apply natDegree_eq_of_le_of_coeff_ne_zero
    · apply natDegree_le_iff_coeff_eq_zero.mpr
      intro n hn
      by_contra nz
      have z := prefix143_nonzero 32 n nz
      have := ranges143 z.2
      omega
    · rw [coeff_cut,if_pos (by decide : 2≤32),member143 2 (by decide)]
      exact one_ne_zero
  let Q := down witness143 131
  have last : Q.coeff 12≠0 := by
    rw [show Q=down witness143 131 from rfl,coeff_down]
    exact c143 ▸ one_ne_zero
  have first : Q.coeff 3≠0 := by
    rw [show Q=down witness143 131 from rfl,coeff_down]
    exact c134 ▸ one_ne_zero
  have qd : Q.natDegree=12 := by
    apply natDegree_eq_of_le_of_coeff_ne_zero _ last
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro n hn
    rw [show Q=down witness143 131 from rfl,coeff_down]
    exact coeff_eq_zero_of_natDegree_lt (by omega)
  have qt : Q.natTrailingDegree=3 := by
    apply le_antisymm (natTrailingDegree_le_of_ne_zero first)
    have qnz : Q≠0 := by intro z; exact first (by rw [z]; rfl)
    apply le_natTrailingDegree qnz
    intro i hi
    rw [show Q=down witness143 131 from rfl,coeff_down]
    by_contra nz
    have := ranges143 nz
    omega
  exact ⟨d,l,f,qd,qt⟩

theorem witness143_top_reverse_degree : (down witness143 131).reverse.natDegree=9 := by
  obtain ⟨_,_,_,d,t⟩ := witness143_geometry
  rw [reverse_natDegree,d,t]

/-- A binary product whose degree is not a sum of two positive support exponents
    admits only a constant factor in every allowed decomposition. -/
theorem fair_of_unsplit_degree (F : Poly) (bf : Binary F) (unit : F.coeff 0=1)
    (no_split : ∀ i j, F.coeff i ≠ 0 → F.coeff j ≠ 0 → i+j=F.natDegree → i=0 ∨ j=0) :
    Fair F := by
  intro A B ma mb ha hb eq
  subst F
  rw [mul_coeff_zero] at unit
  have nonzero : A.coeff 0*B.coeff 0≠0 := unit ▸ one_ne_zero
  have an : (A*B).coeff A.natDegree≠0 := by
    simpa using nonzero_sum A B ha hb (ma.coeff_natDegree ▸ one_ne_zero)
      (right_ne_zero_of_mul nonzero)
  have bn : (A*B).coeff B.natDegree≠0 := by
    simpa using nonzero_sum A B ha hb (left_ne_zero_of_mul nonzero)
      (mb.coeff_natDegree ▸ one_ne_zero)
  have zero_degree (G : Poly) (mg : G.Monic) (z : G.natDegree=0) : Binary G := by
    intro n
    by_cases eq : n=G.natDegree
    · exact Or.inr (eq ▸ mg.coeff_natDegree)
    · exact Or.inl (coeff_eq_zero_of_natDegree_lt (by omega))
  rcases no_split _ _ an bn (ma.natDegree_mul mb).symm with a|b
  · have ca := zero_degree A ma a
    exact ⟨ca,binary_cofactor B A ma ca hb ha (by rwa [mul_comm B A])⟩
  · have cb := zero_degree B mb b
    exact ⟨binary_cofactor A B mb cb ha hb bf,cb⟩

/-- All nonnegative real monic factorizations of this degree-143 polynomial are binary. -/
theorem witness143_fair : Fair witness143 := by
  obtain ⟨d,lowdeg,frontdeg,_,_⟩ := witness143_geometry
  have f0 := member143 0 (by decide)
  apply unequal_intrinsic witness143 65 45 98 (by decide) (by decide) (by decide) (by decide)
    witness143_binary f0 d
  · intro n nz
    have := ranges143 nz
    omega
  · apply fair_of_unsplit_degree _ (cut_bin _ _ witness143_binary) (by simp [f0])
    intro i j ai bj ij
    have az := prefix143_nonzero 65 i ai
    have bz := prefix143_nonzero 65 j bj
    have ar := ranges143 az.2
    have br := ranges143 bz.2
    omega
  · apply fair_degree_two _ (cut_bin _ _ witness143_binary)
    exact frontdeg.le
  · let Q := down witness143 131
    have bQ : Binary Q := fun n => (coeff_down _ _ n).symm ▸ witness143_binary _
    apply fair_of_reverse_any Q bQ
    apply fair_degree_ten _ ((bit_reflect Q Q.natDegree).2 bQ)
    exact witness143_top_reverse_degree.le.trans (by decide)

end Green28R03
