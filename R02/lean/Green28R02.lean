import Green28
import Mathlib.Algebra.Polynomial.Reverse

noncomputable section
open Polynomial Finset Green28

namespace Green28R02

/-- The input is about product degree and arbitrary real coefficients. -/
def FairThrough (K : ℕ) : Prop :=
  ∀ F : Poly, Binary F → F.natDegree ≤ K → Fair F

private theorem cut_binary (F : Poly) (g : ℕ → Prop) (h : Binary F) : Binary (cut F g) := by
  intro i
  by_cases hi : g i <;> simp [hi, h i]

private theorem prefix_degree (F : Poly) (t : ℕ) : (cut F (· ≤ t)).natDegree ≤ t := by
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro i hi
  simp [show ¬ i ≤ t by omega]

private theorem suffix_degree (F : Poly) (d t : ℕ) (deg : F.natDegree ≤ d) :
    (down F (d-t)).natDegree ≤ t := by
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro i hi
  rw [coeff_down]
  apply coeff_eq_zero_of_natDegree_lt
  omega

theorem transfer_strict (V W : Poly) (d L K : ℕ) (base : FairThrough K)
    (large : 2*K < d) (spacing : 2*d ≤ L+K)
    (dv : V.natDegree = d) (dw : W.natDegree = d) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0 = 1) (w0 : W.coeff 0 = 1) (fv : Fair V) :
    Fair (V + X^L * W) := by
  let k := 2*d-L
  have hk : k ≤ K := by dsimp [k]; omega
  apply fair_two_blocks V W d L k (by dsimp [k]; omega) (by omega) dv dw bv bw v0 w0 fv
  · exact base _ (cut_binary _ _ bv) ((prefix_degree _ _).trans hk)
  · exact base _ (fun n => (coeff_down _ _ n).symm ▸ bw _) ((suffix_degree _ d k dw.le).trans hk)

private theorem cut_nonneg (A : Poly) (g : ℕ → Prop) (h : Nonneg A) : Nonneg (cut A g) := by
  intro i
  by_cases hh : g i <;> simp [hh, h i]

private theorem cut_bound (A : Poly) (g : ℕ → Prop) (h : ∀ i, A.coeff i ≤ 1) :
    ∀ i, (cut A g).coeff i ≤ 1 := by
  intro i
  by_cases hh : g i <;> simp [hh, h i]

private theorem prefix_nonzero (A : Poly) (t : ℕ) (h : A.coeff 0 = 1) : cut A (· ≤ t) ≠ 0 := by
  intro e
  have := congrArg (fun F : Poly => F.coeff 0) e
  simp [h] at this

private theorem monic_parts (A B : Poly) (az : A ≠ 0) (bz : B ≠ 0) (ha : Nonneg A)
    (hb : Nonneg B) (ua : ∀ i, A.coeff i ≤ 1) (ub : ∀ i, B.coeff i ≤ 1)
    (bf : Binary (A*B)) : A.Monic ∧ B.Monic := by
  have hh := bf (A.natDegree+B.natDegree)
  rw [coeff_mul_degree_add_degree] at hh
  exact one_pair (ha _) (hb _) (ua _) (ub _) (hh.resolve_left
    (mul_ne_zero (leadingCoeff_ne_zero.mpr az) (leadingCoeff_ne_zero.mpr bz)))

private theorem suffix_monic (A : Poly) (ma : A.Monic) (t : ℕ) (ht : t ≤ A.natDegree) :
    (down A t).Monic := by
  have c : (down A t).coeff (A.natDegree-t) = 1 := by
    simpa [Nat.sub_add_cancel ht] using ma.coeff_natDegree
  have deg : (down A t).natDegree = A.natDegree-t := by
    apply natDegree_eq_of_le_of_coeff_ne_zero _ (c ▸ one_ne_zero)
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro n hn
    rw [coeff_down]
    apply coeff_eq_zero_of_natDegree_lt
    omega
  show (down A t).coeff (down A t).natDegree = 1
  rwa [deg]

/-- A unit contribution leaves no room for a distinct positive contribution. -/
private theorem exclusive (A B : Poly) (ha : Nonneg A) (hb : Nonneg B) (bf : Binary (A*B))
    (i j u v : ℕ) (ai : A.coeff i = 1) (bj : B.coeff j = 1)
    (au : A.coeff u ≠ 0) (bv : B.coeff v ≠ 0) (equal : u+v=i+j) : u=i := by
  classical
  by_contra ne
  let D := Finset.antidiagonal (i+j)
  let f := fun z : ℕ × ℕ => A.coeff z.1 * B.coeff z.2
  have ij : (i,j) ∈ D := Finset.mem_antidiagonal.mpr rfl
  have uv : (u,v) ∈ D.erase (i,j) := Finset.mem_erase.mpr
    ⟨fun h => ne (congrArg Prod.fst h), Finset.mem_antidiagonal.mpr equal⟩
  have hrest := Finset.single_le_sum (f := f) (fun z _ => mul_nonneg (ha _) (hb _)) uv
  have hsum := Finset.sum_erase_add D f ij
  have unit : f (i,j) = 1 := by simp [f, ai, bj]
  have pos : 0 < f (u,v) := mul_pos (lt_of_le_of_ne (ha _) au.symm) (lt_of_le_of_ne (hb _) bv.symm)
  have le : (A*B).coeff (i+j) ≤ 1 := by rcases bf (i+j) with h|h <;> simp [h]
  rw [coeff_mul] at le
  change ∑ z ∈ D, f z ≤ 1 at le
  linarith

/-- All extra ordered pairs at the two original cutoffs when d=2k. -/
theorem critical_contaminants (k p q i j : ℕ) (hk : 0 < k) (budget : p+q ≤ k)
    (im : i ≤ 3*k+p) (jb : j+p ≤ 2*k) (side : i+q ≤ 2*k ∨ 3*k ≤ i)
    (left : i ≤ p ∨ k+p ≤ i) (right : j ≤ q ∨ k+q ≤ j) :
    ((i+j ≤ k ∧ ¬ (i ≤ p ∧ j ≤ q)) →
        (p=0 ∧ i=k ∧ j=0) ∨ (q=0 ∧ i=0 ∧ j=k)) ∧
    ((4*k ≤ i+j ∧ ¬ (3*k ≤ i ∧ k+q ≤ j)) →
        (p+q=0 ∧ i=2*k ∧ j=2*k) ∨ (p+q=k ∧ i=3*k+p ∧ j=q)) := by
  rcases side with h|h <;> rcases left with l|l <;> rcases right with u|u <;>
    constructor <;> intro hh <;> omega

private theorem drop_high (A B : Poly) (t u : ℕ)
    (pairs : ∀ i j, A.coeff i ≠ 0 → B.coeff j ≠ 0 → (t+u ≤ i+j ↔ t ≤ i ∧ u ≤ j)) :
    down (A*B) (t+u) = down A t * down B u := by
  apply (Polynomial.isRegular_X_pow (R := ℝ) (t+u)).1
  calc
    X^(t+u) * down (A*B) (t+u) = cut (A*B) (t+u ≤ ·) := raise_down _ _
    _ = cut A (t ≤ ·) * cut B (u ≤ ·) := cut_mul A B _ _ _ pairs
    _ = X^(t+u) * (down A t * down B u) := by
      rw [← raise_down, ← raise_down, pow_add]
      ac_rfl

/-- Orient the factors using only the two degree bounds and the gap. -/
private theorem critical_oriented (A B : Poly) (k : ℕ) (hk : 0 < k)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bf : Binary (A*B)) (unit0 : (A*B).coeff 0=1)
    (degs : A.natDegree+B.natDegree=5*k) (bs : B.natDegree ≤ 2*k)
    (gap : ∀ n, (A*B).coeff n ≠ 0 → n ≤ 2*k ∨ 3*k ≤ n)
    (fv : Fair (cut (A*B) (· ≤ 2*k))) (lo : Fair (cut (A*B) (· ≤ k)))
    (hi : Fair (down (A*B) (4*k))) : Binary A ∧ Binary B := by
  have ua := coeff_bound A B mb ha hb bf
  have ub := coeff_bound B A ma hb ha (by rwa [mul_comm B A])
  rw [mul_coeff_zero] at unit0
  obtain ⟨a0,b0⟩ := one_pair (ha 0) (hb 0) (ua 0) (ub 0) unit0
  let b := B.natDegree
  let p := 2*k-b
  let U := cut A (· ≤ 2*k)
  let s := U.natDegree
  let q := 2*k-s
  have bp : b+p=2*k := by dsimp [p,b]; omega
  have md : A.natDegree=3*k+p := by dsimp [p,b]; omega
  have sd : s ≤ 2*k := prefix_degree A _
  have sq : s+q=2*k := by dsimp [q]; omega
  have uz : U ≠ 0 := prefix_nonzero A _ a0
  have az : A.coeff s ≠ 0 := by
    have h : U.coeff s ≠ 0 := by rw [show s=U.natDegree from rfl, coeff_natDegree]; exact leadingCoeff_ne_zero.mpr uz
    simpa only [U, coeff_cut, if_pos sd] using h
  have bn : B.coeff b = 1 := mb.coeff_natDegree
  have incl (i j : ℕ) (a : A.coeff i ≠ 0) (b' : B.coeff j ≠ 0) := gap (i+j) (nonzero_sum A B ha hb a b')
  have side (i : ℕ) (ai : A.coeff i ≠ 0) : i ≤ s ∨ 3*k ≤ i := by
    rcases incl i 0 ai (b0 ▸ one_ne_zero) with h|h
    · left
      apply le_natDegree_of_ne_zero (p := U)
      simpa [U, show i ≤ 2*k by omega] using ai
    · right; omega
  have binaryB : Binary B := by
    by_cases closed : s+b < 3*k
    · have product : cut (A*B) (· ≤ 2*k) = U*B := by
        have eq := cut_mul A B (· ≤ 2*k) (· ≤ 2*k) (fun _ => True) (by
          intro i j ai bj
          have sd' := side i ai
          have gj := incl i j ai bj
          have dj : j ≤ b := le_natDegree_of_ne_zero bj
          constructor
          · intro h; exact ⟨by omega, trivial⟩
          · rintro ⟨h,_⟩; omega)
        have ident : cut B (fun _ => True) = B := by ext; simp
        simpa only [ident,U] using eq
      have bb : Binary (U*B) := product ▸ cut_binary _ _ bf
      have mons := monic_parts U B uz mb.ne_zero (cut_nonneg _ _ ha) hb (cut_bound _ _ ua) ub bb
      exact (fv U B mons.1 mb (cut_nonneg _ _ ha) hb product.symm).2
    · have budget : p+q ≤ k := by omega
      have pos : 0 < p+q := by
        by_contra! neg
        have same : s+0=0+b := by omega
        have h := exclusive A B ha hb bf 0 b s 0 a0 bn az (b0 ▸ one_ne_zero) same
        omega
      have no_edge (hp : p=0) (i : ℕ) (ai : A.coeff i ≠ 0) : i ≠ k := by
        intro e
        have al : A.coeff (3*k) = 1 := by simpa [md,hp] using ma.coeff_natDegree
        have h := exclusive A B ha hb bf (3*k) 0 i b al b0 ai (bn ▸ one_ne_zero) (by omega)
        omega
      have limits (i j : ℕ) (ai : A.coeff i ≠ 0) (bj : B.coeff j ≠ 0) :
          (i ≤ p ∨ k+p ≤ i) ∧ (j ≤ q ∨ k+q ≤ j) := by
        have l := incl i b ai (bn ▸ one_ne_zero)
        have r := incl s j az bj
        omega
      have contamination (i j : ℕ) (ai : A.coeff i ≠ 0) (bj : B.coeff j ≠ 0) := by
        have di := le_natDegree_of_ne_zero ai
        have dj : j ≤ b := le_natDegree_of_ne_zero bj
        have lr := limits i j ai bj
        exact critical_contaminants k p q i j hk budget (by omega) (by omega)
          (by have h := side i ai; omega) lr.1 lr.2
      have lower : Binary (cut B (· ≤ q)) := by
        by_cases z : q=0
        · intro n
          by_cases nz : n=0
          · simp [nz,b0]
          · simp [z,nz]
        · have eq : cut (A*B) (· ≤ k) = cut A (· ≤ p) * cut B (· ≤ q) := by
            apply cut_mul
            intro i j ai bj
            constructor
            · intro h
              by_contra bad
              rcases (contamination i j ai bj).1 ⟨h,bad⟩ with h'|h'
              · exact no_edge h'.1 i ai h'.2.1
              · omega
            · rintro ⟨h,h'⟩; omega
          have bprod := eq ▸ cut_binary (A*B) (· ≤ k) bf
          have mons := monic_parts _ _ (prefix_nonzero _ p a0) (prefix_nonzero _ q b0)
            (cut_nonneg _ _ ha) (cut_nonneg _ _ hb) (cut_bound _ _ ua) (cut_bound _ _ ub) bprod
          exact (lo _ _ mons.1 mons.2 (cut_nonneg _ _ ha) (cut_nonneg _ _ hb) eq.symm).2
      intro j
      by_cases jq : j ≤ q
      · simpa [jq] using lower j
      by_cases jz : B.coeff j = 0
      · exact Or.inl jz
      have r := (limits 0 j (a0 ▸ one_ne_zero) jz).2
      have dj : j ≤ b := le_natDegree_of_ne_zero jz
      by_cases full : p+q=k
      · exact Or.inr ((show j=b by omega) ▸ bn)
      · have edges (i j' : ℕ) (ai : A.coeff i ≠ 0) (bj : B.coeff j' ≠ 0) :
            3*k+k ≤ i+j' ↔ 3*k ≤ i ∧ k ≤ j' := by
          constructor
          · intro h
            by_contra bad
            have r' := (contamination i j' ai bj).2 ⟨by omega, by omega⟩
            omega
          · rintro ⟨l,r'⟩; omega
        have eq := drop_high A B (3*k) k edges
        rw [show 3*k+k=4*k by omega] at eq
        have high := (hi _ _ (suffix_monic _ ma (3*k) (by omega))
          (suffix_monic _ mb k (by change k ≤ b; omega))
          (fun n => (coeff_down _ _ n).symm ▸ ha _) (fun n => (coeff_down _ _ n).symm ▸ hb _) eq.symm).2
        simpa only [coeff_down, Nat.sub_add_cancel (show k ≤ j by omega)] using high (j-k)
  exact ⟨binary_cofactor A B mb binaryB ha hb bf,binaryB⟩

private theorem critical_intrinsic (F : Poly) (k : ℕ) (hk : 0<k) (bf : Binary F)
    (f0 : F.coeff 0=1) (deg : F.natDegree=5*k)
    (gap : ∀ n, F.coeff n ≠ 0 → n ≤ 2*k ∨ 3*k ≤ n)
    (fv : Fair (cut F (· ≤ 2*k))) (lo : Fair (cut F (· ≤ k)))
    (hi : Fair (down F (4*k))) : Fair F := by
  intro A B ma mb ha hb e
  subst F
  have hd := (ma.natDegree_mul mb).symm.trans deg
  have ap : A.coeff 0 ≠ 0 := by intro ez; simp [mul_coeff_zero,ez] at f0
  have btop : B.coeff B.natDegree ≠ 0 := mb.coeff_natDegree ▸ one_ne_zero
  have sb := gap (0+B.natDegree) (nonzero_sum A B ha hb ap btop)
  by_cases sm : B.natDegree ≤ 2*k
  · exact critical_oriented A B k hk ma mb ha hb bf f0 hd sm gap fv lo hi
  · rw [mul_comm A B] at bf f0 gap fv lo hi
    exact (critical_oriented B A k hk mb ma hb ha bf f0 (by omega) (by omega) gap fv lo hi).symm

/-- At the critical gap, fairness of the same two end polynomials still suffices. -/
theorem critical_two_blocks (V W : Poly) (k : ℕ) (hk : 0<k)
    (dv : V.natDegree=2*k) (dw : W.natDegree=2*k) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (fv : Fair V)
    (lo : Fair (cut V (· ≤ k))) (hi : Fair (down W k)) :
    Fair (V + X^(3*k) * W) := by
  let F := V + X^(3*k) * W
  have below (n : ℕ) (hn : n<3*k) : F.coeff n=V.coeff n := by
    simp [F, coeff_X_pow_mul', Nat.not_le.mpr hn]
  have above (n : ℕ) (hn : 3*k≤n) : F.coeff n=W.coeff (n-3*k) := by
    have z : V.coeff n=0 := coeff_eq_zero_of_natDegree_lt (by omega)
    simp [F, coeff_X_pow_mul',hn,z]
  have wz : W ≠ 0 := by intro e; simp [e] at w0
  have htop : F.coeff (5*k) ≠ 0 := by
    rw [above _ (by omega), show 5*k-3*k=2*k by omega, ←dw, coeff_natDegree]
    exact leadingCoeff_ne_zero.mpr wz
  have deg : F.natDegree=5*k := by
    apply natDegree_eq_of_le_of_coeff_ne_zero _ htop
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro n hn
    rw [above n (by omega)]
    apply coeff_eq_zero_of_natDegree_lt
    omega
  have same_cut (t : ℕ) (ht : t≤2*k) : cut F (· ≤ t)=cut V (· ≤ t) := by
    ext n
    by_cases nt : n ≤ t
    · simp [nt,below n (by omega)]
    · simp [nt]
  have low : cut F (· ≤ 2*k)=V := by
    rw [same_cut _ le_rfl]
    ext n
    by_cases h : n≤2*k
    · simp [h]
    · simp [h,coeff_eq_zero_of_natDegree_lt (p := V) (by omega : V.natDegree<n)]
  have high : down F (4*k)=down W k := by
    ext n
    rw [coeff_down,coeff_down,above _ (by omega)]
    congr 1
    omega
  apply critical_intrinsic F k hk _ ((below 0 (by omega)).trans v0) deg _
    (low.symm ▸ fv) ((same_cut k (by omega)).symm ▸ lo) (high.symm ▸ hi)
  · intro n
    by_cases h : n<3*k
    · rw [below n h]; exact bv n
    · rw [above n (by omega)]; exact bw _
  · intro n hn
    by_cases h : 3*k≤n
    · exact Or.inr h
    · rw [below n (by omega)] at hn
      have := le_natDegree_of_ne_zero hn
      exact Or.inl (by omega)

/-- The finite-input transfer includes the boundary d = 2K for positive block degree. -/
theorem transfer_closed (V W : Poly) (d L K : ℕ) (base : FairThrough K)
    (positive : 0<d) (large : 2*K≤d) (spacing : 2*d≤L+K)
    (dv : V.natDegree=d) (dw : W.natDegree=d) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (fv : Fair V) : Fair (V + X^L * W) := by
  let k := 2*d-L
  have hk : k≤K := by dsimp [k]; omega
  by_cases separate : 2*k<d
  · apply transfer_strict V W d L k (fun F h e => base F h (e.trans hk)) separate
      (by dsimp [k]; omega) dv dw bv bw v0 w0 fv
  · have dk : d=2*k := by omega
    have lk : L=3*k := by dsimp [k] at *; omega
    rw [lk]
    apply critical_two_blocks V W k (by omega) (dv.trans dk) (dw.trans dk) bv bw v0 w0 fv
    · exact base _ (cut_binary _ _ bv) ((prefix_degree _ _).trans hk)
    · apply base _ (fun n => (coeff_down _ _ n).symm ▸ bw _)
      apply le_trans _ hk
      have h := suffix_degree W (2*k) k (by omega)
      simpa [show 2*k-k=k by omega] using h

/-- An unconditional application using the independently rebuilt finite theorem. -/
theorem twenty_ten (V W : Poly) (d L : ℕ) (large : 20≤d) (spacing : 2*d≤L+10)
    (dv : V.natDegree=d) (dw : W.natDegree=d) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (fv : Fair V) : Fair (V + X^L*W) :=
  transfer_closed V W d L 10 fair_degree_ten (by omega) (by omega) spacing dv dw bv bw v0 w0 fv

private theorem reverse_binary (F : Poly) : Binary F.reverse ↔ Binary F := by
  constructor
  · intro h i
    simpa only [coeff_reverse,revAt_invol] using h (revAt F.natDegree i)
  · intro h i
    simpa only [coeff_reverse] using h (revAt F.natDegree i)

private theorem reverse_degree_unit (F : Poly) (u : F.coeff 0=1) : F.reverse.natDegree=F.natDegree := by
  apply le_antisymm F.reverse_natDegree_le
  apply le_natDegree_of_ne_zero
  simp [coeff_reverse, u]

private theorem rev_monic (F : Poly) (u : F.coeff 0=1) : F.reverse.Monic := by
  show F.reverse.coeff F.reverse.natDegree=1
  simp [reverse_degree_unit F u,coeff_reverse,u]

private theorem bin_monic (F : Poly) (bf : Binary F) (f0 : F.coeff 0=1) : F.Monic := by
  have nz : F ≠ 0 := by intro e; simp [e] at f0
  exact (bf _).resolve_left (by rw [coeff_natDegree]; exact leadingCoeff_ne_zero.mpr nz)

private theorem from_reverse (F : Poly) (bf : Binary F) (f0 : F.coeff 0=1)
    (h : Fair F.reverse) : Fair F := by
  intro A B ma mb ha hb eq
  subst F
  rw [mul_coeff_zero] at f0
  obtain ⟨a,b⟩ := one_pair (ha 0) (hb 0) (coeff_bound _ _ mb ha hb bf 0)
    (coeff_bound _ _ ma hb ha (by rwa [mul_comm B A]) 0) f0
  have out := h A.reverse B.reverse (rev_monic _ a) (rev_monic _ b)
    (fun i => (coeff_reverse A i).symm ▸ ha _) (fun i => (coeff_reverse B i).symm ▸ hb _)
    (reverse_mul_of_domain A B).symm
  exact ⟨(reverse_binary _).1 out.1,(reverse_binary _).1 out.2⟩

theorem fairness_reversal (F : Poly) (bf : Binary F) (f0 : F.coeff 0=1) :
    Fair F.reverse ↔ Fair F := by
  refine ⟨from_reverse _ bf f0,?_⟩
  intro fair
  have mon := bin_monic _ bf f0
  have invol : F.reverse.reverse=F := by ext n; simp only [coeff_reverse,reverse_degree_unit F f0,revAt_invol]
  apply from_reverse _ ((reverse_binary _).2 bf) (by simpa only [coeff_zero_reverse] using mon)
  rwa [invol]

/-- Reversing the whole product allows either block to supply the fair input. -/
theorem transfer_either (V W : Poly) (d L K : ℕ) (base : FairThrough K)
    (positive : 0<d) (large : 2*K≤d) (spacing : 2*d≤L+K)
    (dv : V.natDegree=d) (dw : W.natDegree=d) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (choice : Fair V ∨ Fair W) : Fair (V + X^L*W) := by
  rcases choice with fv|fw
  · exact transfer_closed _ _ d L K base positive large spacing dv dw bv bw v0 w0 fv
  have sep : d<L := by omega
  have wn : W ≠ 0 := by intro e; simp [e] at w0
  have high : (X^L*W).natDegree=L+d := by
    rw [(monic_X_pow L : (X^L : Poly).Monic).natDegree_mul' wn,natDegree_X_pow,dw]
  have deg : (V + X^L*W).natDegree=L+d := by
    rw [natDegree_add_eq_right_of_natDegree_lt (by omega : V.natDegree<(X^L*W).natDegree),high]
  have reflected : (V+X^L*W).reverse=W.reverse + X^L*V.reverse := by
    rw [reverse,deg,reflect_add]
    have r1 : reflect L (1 : Poly)=X^L := by simpa using (reflect_C (1 : ℝ) L)
    have r2 : reflect L (X^L : Poly)=1 := by simp [reflect_monomial]
    have rv := reflect_mul (1 : Poly) V (F := L) (by simp) dv.le
    have rw' := reflect_mul (X^L : Poly) W (F := L) (by simp) dw.le
    simp only [one_mul,r1] at rv
    rw [rv,rw',r2,one_mul,add_comm]
    simp only [reverse,dv,dw]
  have fbin : Binary (V+X^L*W) := by
    intro n
    by_cases h : L≤n
    · have vz : V.coeff n=0 := coeff_eq_zero_of_natDegree_lt (by omega)
      simpa [coeff_X_pow_mul',h,vz] using bw (n-L)
    · simpa [coeff_X_pow_mul',h] using bv n
  have f0 : (V+X^L*W).coeff 0=1 := by
    rw [coeff_add,coeff_X_pow_mul',if_neg (by omega : ¬L≤0),v0,add_zero]
  apply from_reverse _ fbin f0
  rw [reflected]
  exact transfer_closed _ _ d L K base positive large spacing
    ((reverse_degree_unit W w0).trans dw) ((reverse_degree_unit V v0).trans dv)
    ((reverse_binary _).2 bw) ((reverse_binary _).2 bv)
    (by simpa only [coeff_zero_reverse] using bin_monic W bw w0)
    (by simpa only [coeff_zero_reverse] using bin_monic V bv v0)
    ((fairness_reversal W bw w0).2 fw)

end Green28R02
