import GapFinite
import GapPacking
import FourthConditional

noncomputable section
open Polynomial Green28 Green28R02 Green28R03 Green28R04 Green28R06 Green28R09

namespace Green28R10

private theorem zero_in_gap {F : Poly} {l h n : ℕ}
    (gap : ∀ j, F.coeff j ≠ 0 → j ≤ l ∨ h ≤ j) (low : l<n) (high : n<h) :
    F.coeff n = 0 := by
  by_contra nz
  rcases gap _ nz with v | v <;> omega

/-- The central and the small-parameter branches use gap-specific finite proofs. -/
theorem fourth_crossing {A B : Poly} {g p : ℕ} (c : BandFrame A B g 4 p)
    (cross : BandCrossing A B g 4) (front : Fair (cut (A*B) (·≤g+4)))
    (back : Fair (down (A*B) (4*g+4))) : Binary A ∧ Binary B := by
  have total : A.natDegree+B.natDegree=5*g+8 := by
    have := c.da
    have := c.db
    omega
  have short := c.db
  have ctx : Normalized A B := ⟨c.ma,c.mb,c.ha,c.hb,c.bf,c.a0,c.b0⟩
  by_cases small : g ≤ 2
  · exact small_fourth ctx small total (by omega)
  by_cases h3 : g = 3
  · exact gap23_factors ctx (by omega) (by omega) (zero_in_gap c.gap (by omega) (by omega))
  by_cases h4 : g = 4
  · exact gap28_factors ctx (by omega) (by omega)
      (zero_in_gap c.gap (by omega) (by omega)) (zero_in_gap c.gap (by omega) (by omega))
  obtain ⟨s,q,f⟩ := c.bands cross
  obtain ⟨sr,qr,v⟩ := c.reflected.bands (c.reflected_crossing cross)
  by_contra fail
  obtain ⟨_,_,_,u,qu,room,frac⟩ := fractional_central_necessary c f v (by omega) front back fail
  obtain ⟨U,V,norm,du,dv,gap,transA,transB⟩ :=
    fourth_gap_repack c f v (by omega) qu room (fun z => frac (Or.inl z))
  obtain ⟨bu,bv⟩ := gap28_factors norm (by omega) (by omega)
    (zero_in_gap gap (by omega) (by omega)) (zero_in_gap gap (by omega) (by omega))
  exact fail ⟨transA.mp bu,transB.mp bv⟩

-- Adapt the R09 orientation, block reversal and original-window proof (MIT).
-- The sole crossing call now goes to the closed result above.
private theorem oriented (A B : Poly) (g : ℕ) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bf : Binary (A*B)) (unit : (A*B).coeff 0=1)
    (degree : A.natDegree+B.natDegree=5*g+8) (small : B.natDegree≤2*g+4)
    (gap : ∀ n, (A*B).coeff n≠0 → n≤2*g+4 ∨ 3*g+4≤n)
    (low : Fair (cut (A*B) (·≤2*g+4))) (front : Fair (cut (A*B) (·≤g+4)))
    (back : Fair (down (A*B) (4*g+4))) : Binary A ∧ Binary B := by
  rw [mul_coeff_zero] at unit
  have ab := one_pair (ha 0) (hb 0) (coeff_bound A B mb ha hb bf 0)
    (coeff_bound B A ma hb ha (by rwa [mul_comm B A]) 0) unit
  let p := 2*g+4-B.natDegree
  have c : BandFrame A B g 4 p := ⟨ma,mb,ha,hb,bf,ab.1,ab.2,by dsimp [p]; omega,
    by dsimp [p]; omega,gap⟩
  by_cases cross : BandCrossing A B g 4
  · exact fourth_crossing c cross front back
  · have bb := c.closed cross low
    exact ⟨binary_cofactor A B mb bb ha hb bf,bb⟩

open private original_window_identities from FourthConditional

private theorem lower (V W : Poly) (g : ℕ) (sep : 0<g) (dv : V.natDegree=2*g+4)
    (dw : W.natDegree=2*g+4) (bv : Binary V) (bw : Binary W) (v0 : V.coeff 0=1)
    (w0 : W.coeff 0=1) (low : Fair V) (front : Fair (cut V (·≤g+4)))
    (back : Fair (down W g)) : Fair (V+X^(3*g+4)*W) := by
  obtain ⟨bf,unit,df,gap,cv⟩ := separated_data V W (2*g+4) (2*g+4) (3*g+4)
    (by omega) dv dw bv bw v0 w0
  obtain ⟨lo,hi⟩ := original_window_identities V W g sep dv
  have fairLow : Fair (cut (V+X^(3*g+4)*W) (·≤2*g+4)) := by rwa [cv]
  have fairFront : Fair (cut (V+X^(3*g+4)*W) (·≤g+4)) := by rwa [lo]
  have fairBack : Fair (down (V+X^(3*g+4)*W) (4*g+4)) := by rwa [hi]
  intro A B ma mb ha hb eq
  rw [←eq] at bf unit df gap fairLow fairFront fairBack
  have degrees : A.natDegree+B.natDegree=5*g+8 := by rw [←ma.natDegree_mul mb,df]; omega
  have an : A.coeff 0≠0 := by intro z; simp [mul_coeff_zero,z] at unit
  have bd := gap _ (nonzero_sum A B ha hb an (mb.coeff_natDegree ▸ one_ne_zero))
  by_cases sm : B.natDegree≤2*g+4
  · exact oriented A B g ma mb ha hb bf unit degrees sm gap fairLow fairFront fairBack
  · rw [mul_comm A B] at bf unit gap fairLow fairFront fairBack
    exact (oriented B A g mb ma hb ha bf unit (by omega) (by omega) gap fairLow fairFront fairBack).symm

theorem fourth_two_blocks (V W : Poly) (g : ℕ) (sep : 0<g) (dv : V.natDegree=2*g+4)
    (dw : W.natDegree=2*g+4) (bv : Binary V) (bw : Binary W) (v0 : V.coeff 0=1)
    (w0 : W.coeff 0=1) (one : Fair V ∨ Fair W) (front : Fair (cut V (·≤g+4)))
    (back : Fair (down W g)) : Fair (V+X^(3*g+4)*W) := by
  rcases one with fv|fw
  · exact lower V W g sep dv dw bv bw v0 w0 fv front back
  have mon (P : Poly) (bits : Binary P) (unit : P.coeff 0=1) : P.Monic := by
    have nz : P≠0 := by intro e; simp [e] at unit
    exact (bits _).resolve_left (by rw [coeff_natDegree]; exact leadingCoeff_ne_zero.mpr nz)
  let d := 2*g+4
  have shift : 3*g+4=d+g := by dsimp [d]; omega
  have bits := (separated_data V W d d (d+g) (by omega) dv dw bv bw v0 w0).1
  apply fair_of_reverse_any _ (shift.symm ▸ bits)
  rw [shift,reverse_blocks_gap V W d d g sep dv dw (mon W bw w0).ne_zero,← shift]
  apply lower W.reverse V.reverse g sep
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

/-- The fourth layer, with only the original block and window hypotheses. -/
theorem fourth_two_blocks_k (V W : Poly) (k : ℕ) (hk : 5≤k)
    (dv : V.natDegree=2*k-4) (dw : W.natDegree=2*k-4)
    (bv : Binary V) (bw : Binary W) (v0 : V.coeff 0=1) (w0 : W.coeff 0=1)
    (one : Fair V ∨ Fair W) (front : Fair (cut V (·≤k))) (back : Fair (down W (k-4))) :
    Fair (V+X^(3*k-8)*W) := by
  let g := k-4
  have kg : g+4=k := by dsimp [g]; omega
  have eq : 3*k-8=3*g+4 := by omega
  rw [eq]
  exact fourth_two_blocks V W g (by omega) (dv.trans (by omega)) (dw.trans (by omega))
    bv bw v0 w0 one (kg ▸ front) back

end Green28R10
