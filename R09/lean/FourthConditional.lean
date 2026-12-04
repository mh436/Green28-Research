import NarrowFourth
import BandPacking

noncomputable section
open Polynomial Green28 Green28R02 Green28R03 Green28R04

namespace Green28R09
variable {A B : Poly} {g p : ℕ}

/-- The remaining fractional central position supplies all hypotheses for
    R04's compression theorem. The finite input is explicit. -/
theorem fourth_crossing_of_finite (c : BandFrame A B g 4 p) (cross : BandCrossing A B g 4)
    (front : Fair (cut (A*B) (·≤g+4))) (back : Fair (down (A*B) (4*g+4)))
    (finite : FairThrough 28) : Binary A ∧ Binary B := by
  by_cases small : g≤4
  · exact finite _ c.bf (by have := c.df; omega) _ _ c.ma c.mb c.ha c.hb rfl
  obtain ⟨s,q,f⟩ := c.bands cross
  obtain ⟨sr,qr,v⟩ := c.reflected.bands (c.reflected_crossing cross)
  by_contra fail
  obtain ⟨_,_,_,u,qu,room,frac⟩ := fractional_central_necessary c f v (by omega) front back fail
  have db := c.db
  exact fail (band_central_finite_seven c f v (by decide) (g+u) (fun z => frac (Or.inl z))
    (by omega) (by omega) finite)

-- The block orientation, normalization and fixed-width reversal below adapt
-- the proof of R05 ThirdLayer. Only the crossing input changes.
private theorem fourth_oriented (A B : Poly) (g : ℕ) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bf : Binary (A*B)) (unit : (A*B).coeff 0=1)
    (degree : A.natDegree+B.natDegree=5*g+8) (small : B.natDegree≤2*g+4)
    (gap : ∀ n, (A*B).coeff n≠0 → n≤2*g+4 ∨ 3*g+4≤n)
    (low : Fair (cut (A*B) (·≤2*g+4))) (front : Fair (cut (A*B) (·≤g+4)))
    (back : Fair (down (A*B) (4*g+4))) (finite : FairThrough 28) : Binary A ∧ Binary B := by
  rw [mul_coeff_zero] at unit
  have ab := one_pair (ha 0) (hb 0) (coeff_bound A B mb ha hb bf 0)
    (coeff_bound B A ma hb ha (by rwa [mul_comm B A]) 0) unit
  let p := 2*g+4-B.natDegree
  have c : BandFrame A B g 4 p := ⟨ma,mb,ha,hb,bf,ab.1,ab.2,by dsimp [p]; omega,
    by dsimp [p]; omega,gap⟩
  have binary : Binary B := by
    by_cases cross : BandCrossing A B g 4
    · exact (fourth_crossing_of_finite c cross front back finite).2
    · exact c.closed cross low
  exact ⟨binary_cofactor A B mb binary ha hb bf,binary⟩

private theorem fourth_intrinsic (F : Poly) (g : ℕ) (bf : Binary F) (unit : F.coeff 0=1)
    (degree : F.natDegree=5*g+8) (gap : ∀ n, F.coeff n≠0 → n≤2*g+4 ∨ 3*g+4≤n)
    (low : Fair (cut F (·≤2*g+4))) (front : Fair (cut F (·≤g+4)))
    (back : Fair (down F (4*g+4))) (finite : FairThrough 28) : Fair F := by
  intro A B ma mb ha hb eq
  subst F
  have degrees := (ma.natDegree_mul mb).symm.trans degree
  have an : A.coeff 0≠0 := by intro z; simp [mul_coeff_zero,z] at unit
  have bd := gap _ (nonzero_sum A B ha hb an (mb.coeff_natDegree ▸ one_ne_zero))
  by_cases sm : B.natDegree≤2*g+4
  · exact fourth_oriented A B g ma mb ha hb bf unit degrees sm gap low front back finite
  · rw [mul_comm A B] at bf unit gap low front back
    exact (fourth_oriented B A g mb ma hb ha bf unit (by omega) (by omega) gap low front back finite).symm

private theorem original_window_identities (V W : Poly) (g : ℕ) (sep : 0<g) (dv : V.natDegree=2*g+4) :
    cut (V+X^(3*g+4)*W) (·≤g+4)=cut V (·≤g+4) ∧
    down (V+X^(3*g+4)*W) (4*g+4)=down W g := by
  let F := V+X^(3*g+4)*W
  constructor
  · change cut F (·≤g+4)=cut V (·≤g+4)
    ext n
    by_cases nk : n≤g+4
    · simp [F,nk,coeff_X_pow_mul',show ¬3*g+4≤n by omega]
    · simp [nk]
  · change down F (4*g+4)=down W g
    ext n
    have lo : V.coeff (n+(4*g+4))=0 := coeff_eq_zero_of_natDegree_lt (by omega)
    simp only [coeff_down,F,coeff_add,lo,zero_add,coeff_X_pow_mul',if_pos (by omega : 3*g+4≤n+(4*g+4))]
    congr 1
    omega

private theorem fourth_lower (V W : Poly) (g : ℕ) (sep : 0<g) (dv : V.natDegree=2*g+4)
    (dw : W.natDegree=2*g+4) (bv : Binary V) (bw : Binary W) (v0 : V.coeff 0=1)
    (w0 : W.coeff 0=1) (low : Fair V) (front : Fair (cut V (·≤g+4)))
    (back : Fair (down W g)) (finite : FairThrough 28) : Fair (V+X^(3*g+4)*W) := by
  let F := V+X^(3*g+4)*W
  obtain ⟨bf,unit,df,gap,cv⟩ := separated_data V W (2*g+4) (2*g+4) (3*g+4)
    (by omega) dv dw bv bw v0 w0
  obtain ⟨low_eq,high_eq⟩ := original_window_identities V W g sep dv
  exact fourth_intrinsic F g bf unit (df.trans (by omega)) gap (cv ▸ low)
    (low_eq ▸ front) (high_eq ▸ back) finite

/-- Fourth interior layer conditional on the general finite input through 28. Both original windows have g+5 positions. -/
theorem fourth_two_blocks_of_finite (V W : Poly) (g : ℕ) (sep : 0<g) (dv : V.natDegree=2*g+4)
    (dw : W.natDegree=2*g+4) (bv : Binary V) (bw : Binary W) (v0 : V.coeff 0=1)
    (w0 : W.coeff 0=1) (one : Fair V ∨ Fair W) (front : Fair (cut V (·≤g+4)))
    (back : Fair (down W g)) (finite : FairThrough 28) : Fair (V+X^(3*g+4)*W) := by
  rcases one with fv|fw
  · exact fourth_lower V W g sep dv dw bv bw v0 w0 fv front back finite
  have mon (P : Poly) (bits : Binary P) (unit : P.coeff 0=1) : P.Monic := by
    have nz : P≠0 := by intro e; simp [e] at unit
    exact (bits _).resolve_left (by rw [coeff_natDegree]; exact leadingCoeff_ne_zero.mpr nz)
  let d := 2*g+4
  have shift : 3*g+4=d+g := by dsimp [d]; omega
  have bits := (separated_data V W d d (d+g) (by omega) dv dw bv bw v0 w0).1
  apply fair_of_reverse_any _ (shift.symm ▸ bits)
  rw [shift,reverse_blocks_gap V W d d g sep dv dw (mon W bw w0).ne_zero,← shift]
  apply fourth_lower W.reverse V.reverse g sep
    ((degree_reflect_unit W _ le_rfl w0).trans dw) ((degree_reflect_unit V _ le_rfl v0).trans dv)
    ((bit_reflect W _).2 bw) ((bit_reflect V _).2 bv)
    (by simpa only [coeff_zero_reverse] using mon W bw w0)
    (by simpa only [coeff_zero_reverse] using mon V bv v0) ((fairness_reversal W bw w0).2 fw)
  · apply fair_from_reflected (cut W.reverse (·≤g+4)) (g+4) (cut_bin _ _ ((bit_reflect W _).2 bw))
    · simpa only [coeff_cut,if_pos (Nat.zero_le _),coeff_zero_reverse] using mon W bw w0
    · exact prefix_deg _ _
    · rwa [reflect_prefix_reverse W (g+4) (by omega),show W.natDegree-(g+4)=g by omega]
  · have rd : V.reverse.natDegree=V.natDegree := degree_reflect_unit V _ le_rfl v0
    have inv : V.reverse.reverse=V := by ext i; simp only [coeff_reverse,rd,revAt_invol]
    have id := reflect_prefix_reverse V.reverse (g+4) (by omega)
    rw [inv,rd,show V.natDegree-(g+4)=g by omega] at id
    rw [← id]
    exact (fair_fixed_reflect_iff _ (g+4) (cut_bin V _ bv) (by simp [v0]) (prefix_deg V _)).2 front
  · exact finite

theorem fourth_two_blocks_k_of_finite (V W : Poly) (k : ℕ) (hk : 5≤k)
    (dv : V.natDegree=2*k-4) (dw : W.natDegree=2*k-4)
    (bv : Binary V) (bw : Binary W) (v0 : V.coeff 0=1) (w0 : W.coeff 0=1)
    (one : Fair V ∨ Fair W) (front : Fair (cut V (·≤k))) (back : Fair (down W (k-4)))
    (finite : FairThrough 28) : Fair (V+X^(3*k-8)*W) := by
  let g := k-4
  have kg : g+4=k := by dsimp [g]; omega
  have eq : 3*k-8=3*g+4 := by omega
  rw [eq]
  exact fourth_two_blocks_of_finite V W g (by omega) (dv.trans (by omega)) (dw.trans (by omega))
    bv bw v0 w0 one (kg ▸ front) back finite

end Green28R09
