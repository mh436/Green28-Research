import FifthCrossing

noncomputable section
open Polynomial Green28 Green28R02 Green28R03 Green28R04
namespace Green28R14

/-- An actual-crossing predicate that can be supplied at any layer h. -/
def CrossingRule (g h : Nat) : Prop :=
  ∀ {A B : Poly} {p : Nat}, BandFrame A B g h p → BandCrossing A B g h →
    Fair (cut (A*B) (·≤g+h)) → Fair (down (A*B) (4*g+h)) → Binary A ∧ Binary B

private theorem oriented (A B : Poly) (g h : Nat) (rule : CrossingRule g h)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B) (bf : Binary (A*B))
    (unit : (A*B).coeff 0=1) (degree : A.natDegree+B.natDegree=5*g+2*h) (small : B.natDegree≤2*g+h)
    (gap : ∀ n, (A*B).coeff n≠0 → n≤2*g+h ∨ 3*g+h≤n)
    (low : Fair (cut (A*B) (·≤2*g+h))) (front : Fair (cut (A*B) (·≤g+h)))
    (back : Fair (down (A*B) (4*g+h))) : Binary A ∧ Binary B := by
  rw [mul_coeff_zero] at unit
  have ab := one_pair (ha 0) (hb 0) (coeff_bound A B mb ha hb bf 0)
    (coeff_bound B A ma hb ha (by rwa [mul_comm B A]) 0) unit
  let p := 2*g+h-B.natDegree
  have c : BandFrame A B g h p := ⟨ma,mb,ha,hb,bf,ab.1,ab.2,by dsimp [p]; omega,by dsimp [p]; omega,gap⟩
  by_cases cross : BandCrossing A B g h
  · exact rule c cross front back
  · have bb := c.closed cross low
    exact ⟨binary_cofactor A B mb bb ha hb bf,bb⟩

theorem original_windows (V W : Poly) (g h : Nat) (sep : 0<g) (dv : V.natDegree=2*g+h) :
    cut (V+X^(3*g+h)*W) (·≤g+h)=cut V (·≤g+h) ∧ down (V+X^(3*g+h)*W) (4*g+h)=down W g := by
  constructor
  · ext n
    by_cases nk : n≤g+h
    · simp [nk,coeff_X_pow_mul',show ¬3*g+h≤n by omega]
    · simp [nk]
  · ext n
    have lo : V.coeff (n+(4*g+h))=0 := coeff_eq_zero_of_natDegree_lt (by omega)
    simp only [coeff_down,coeff_add,lo,zero_add,coeff_X_pow_mul',if_pos (by omega : 3*g+h≤n+(4*g+h))]
    congr 1
    omega

private theorem lower (V W : Poly) (g h : Nat) (sep : 0<g) (rule : CrossingRule g h)
    (dv : V.natDegree=2*g+h) (dw : W.natDegree=2*g+h) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (low : Fair V) (front : Fair (cut V (·≤g+h)))
    (back : Fair (down W g)) : Fair (V+X^(3*g+h)*W) := by
  obtain ⟨bf,unit,df,gap,cv⟩ := separated_data V W (2*g+h) (2*g+h) (3*g+h)
    (by omega) dv dw bv bw v0 w0
  obtain ⟨lo,hi⟩ := original_windows V W g h sep dv
  have fl : Fair (cut (V+X^(3*g+h)*W) (·≤2*g+h)) := by rwa [cv]
  have fp : Fair (cut (V+X^(3*g+h)*W) (·≤g+h)) := by rwa [lo]
  have fs : Fair (down (V+X^(3*g+h)*W) (4*g+h)) := by rwa [hi]
  intro A B ma mb ha hb eq
  rw [←eq] at bf unit df gap fl fp fs
  have degrees : A.natDegree+B.natDegree=5*g+2*h := by rw [←ma.natDegree_mul mb,df]; omega
  have an : A.coeff 0≠0 := by intro z; simp [mul_coeff_zero,z] at unit
  have bd := gap _ (nonzero_sum A B ha hb an (mb.coeff_natDegree ▸ one_ne_zero))
  by_cases sm : B.natDegree≤2*g+h
  · exact oriented A B g h rule ma mb ha hb bf unit degrees sm gap fl fp fs
  · rw [mul_comm A B] at bf unit gap fl fp fs
    exact (oriented B A g h rule mb ma hb ha bf unit (by omega) (by omega) gap fl fp fs).symm

/-- Parameterized version of the R09/R10 assembly. Fixed-width reflection
exchanges the original windows even when the suffix has zero constant. -/
theorem blocks_of_crossing_rule (V W : Poly) (g h : Nat) (sep : 0<g) (rule : CrossingRule g h)
    (dv : V.natDegree=2*g+h) (dw : W.natDegree=2*g+h) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (one : Fair V ∨ Fair W)
    (front : Fair (cut V (·≤g+h))) (back : Fair (down W g)) : Fair (V+X^(3*g+h)*W) := by
  rcases one with fv | fw
  · exact lower V W g h sep rule dv dw bv bw v0 w0 fv front back
  have mon (P : Poly) (bits : Binary P) (unit : P.coeff 0=1) : P.Monic := by
    have nz : P≠0 := by intro e; simp [e] at unit
    exact (bits _).resolve_left (by rw [coeff_natDegree]; exact leadingCoeff_ne_zero.mpr nz)
  let d := 2*g+h
  have shift : 3*g+h=d+g := by dsimp [d]; omega
  have bits := (separated_data V W d d (d+g) (by omega) dv dw bv bw v0 w0).1
  apply fair_of_reverse_any _ (shift.symm ▸ bits)
  rw [shift,reverse_blocks_gap V W d d g sep dv dw (mon W bw w0).ne_zero,← shift]
  apply lower W.reverse V.reverse g h sep rule
    ((degree_reflect_unit W _ le_rfl w0).trans dw) ((degree_reflect_unit V _ le_rfl v0).trans dv)
    ((bit_reflect W _).2 bw) ((bit_reflect V _).2 bv)
    (by simpa only [coeff_zero_reverse] using mon W bw w0)
    (by simpa only [coeff_zero_reverse] using mon V bv v0) ((fairness_reversal W bw w0).2 fw)
  · apply fair_from_reflected (cut W.reverse (·≤g+h)) (g+h) (cut_bin _ _ ((bit_reflect W _).2 bw))
    · simpa only [coeff_cut,if_pos (Nat.zero_le _),coeff_zero_reverse] using mon W bw w0
    · exact prefix_deg _ _
    · rwa [reflect_prefix_reverse W (g+h) (by omega),show W.natDegree-(g+h)=g by omega]
  · have rd : V.reverse.natDegree=V.natDegree := degree_reflect_unit V _ le_rfl v0
    have inv := Green28R13.reverse_invol V v0
    have id := reflect_prefix_reverse V.reverse (g+h) (by omega)
    rw [inv,rd,show V.natDegree-(g+h)=g by omega] at id
    rw [← id]
    exact (fair_fixed_reflect_iff _ (g+h) (cut_bin V _ bv) (by simp [v0]) (prefix_deg V _)).2 front

theorem fifth_two_blocks (V W : Poly) (g : Nat) (hg : 6≤g) (dv : V.natDegree=2*g+5)
    (dw : W.natDegree=2*g+5) (bv : Binary V) (bw : Binary W) (v0 : V.coeff 0=1) (w0 : W.coeff 0=1)
    (one : Fair V ∨ Fair W) (front : Fair (cut V (·≤g+5))) (back : Fair (down W g)) :
    Fair (V+X^(3*g+5)*W) :=
  blocks_of_crossing_rule V W g 5 (by omega) (fun c cross => fifth_crossing c cross hg)
    dv dw bv bw v0 w0 one front back

/-- Fifth layer at k >= 11, using the two original fixed-width windows. -/
theorem fifth_two_blocks_k (V W : Poly) (k : Nat) (hk : 11≤k) (dv : V.natDegree=2*k-5)
    (dw : W.natDegree=2*k-5) (bv : Binary V) (bw : Binary W) (v0 : V.coeff 0=1) (w0 : W.coeff 0=1)
    (one : Fair V ∨ Fair W) (front : Fair (cut V (·≤k))) (back : Fair (down W (k-5))) :
    Fair (V+X^(3*k-10)*W) := by
  let g := k-5
  have kg : g+5=k := by dsimp [g]; omega
  have eq : 3*k-10=3*g+5 := by omega
  rw [eq]
  exact fifth_two_blocks V W g (by omega) (dv.trans (by omega)) (dw.trans (by omega))
    bv bw v0 w0 one (kg ▸ front) back

end Green28R14
