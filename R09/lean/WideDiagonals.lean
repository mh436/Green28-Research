import WideEnd

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06

namespace Green28R09
variable {A B : Poly} {g p s q t m : ℕ}

private theorem raise_segment (A : Poly) (x t : ℕ) :
    X^x * cut (down A x) (·≤t)=cut A (fun i => x≤i ∧ i≤x+t) := by
  ext i
  rw [coeff_X_pow_mul',coeff_cut]
  by_cases bound : x≤i
  · rw [if_pos bound,coeff_cut]
    by_cases keep : i-x≤t
    · simp [keep, bound, show i≤x+t by omega, Nat.sub_add_cancel bound]
    · simp [keep, show ¬i≤x+t by omega]
  · simp [bound]

/-- In the mixed band the only two rectangles are upper A times lower B,
    and middle A times upper B, with the latter diagonal numbered t+m. -/
theorem mixed_diagonal (c : BandFrame A B g 4 p) (f : BandGeometry A B g 4 p s q)
    (hg : 5≤g) (wide : g≤q) (widths : p+q+t=g+4) (hm : m≤t) :
    (A*B).coeff (3*g+4+m) =
      (down A (3*g+4)*cut B (·≤q)).coeff m +
      (cut (down A (g+p)) (·≤t)*down B (g+q)).coeff (t+m) := by
  classical
  let L := 3*g+4
  let u := g+q
  let x := g+p
  have sq := f.sq
  have db := c.db
  have two : (A*B).coeff (L+m)=(cut A (L≤·)*cut B (·≤q)).coeff (L+m) +
      (cut A (fun i => x≤i ∧ i≤x+t)*cut B (u≤·)).coeff (L+m) := by
    rw [coeff_mul,coeff_mul,coeff_mul,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    rintro ⟨i,j⟩ mem
    have sum : i+j=L+m := Finset.mem_antidiagonal.mp mem
    by_cases ai : A.coeff i=0
    · simp [coeff_cut,ai]
    by_cases bj : B.coeff j=0
    · simp [coeff_cut,bj]
    have al := f.aBand i ai
    have bl := f.bBand j bj
    have jd := le_natDegree_of_ne_zero bj
    dsimp [L,u,x] at *
    by_cases upper : 3*g+4≤i
    · have low : j≤q := by omega
      have off : ¬ (g+p≤i ∧ i≤g+p+t) := by omega
      simp only [coeff_cut,if_pos upper,if_pos low,if_neg off,zero_mul,add_zero]
    · have mid : g+p≤i ∧ i≤g+p+t := by omega
      have high : g+q≤j := by omega
      simp only [coeff_cut,if_neg upper,zero_mul,if_pos mid,if_pos high,zero_add]
  have shift : L+m=(x+u)+(t+m) := by dsimp [L,x,u]; omega
  have midEq : (cut A (fun i => x≤i ∧ i≤x+t)*cut B (u≤·)).coeff (L+m) =
      (cut (down A x) (·≤t)*down B u).coeff (t+m) := by
    rw [← raise_segment A x t,← raise_down B u]
    have e : (X^x*cut (down A x) (·≤t))*(X^u*down B u) =
        X^(x+u)*(cut (down A x) (·≤t)*down B u) := by rw [pow_add (X : Poly) x u]; ac_rfl
    rw [e,shift,coeff_X_pow_mul',if_pos (by omega : x+u≤x+u+(t+m))]
    congr 1
    omega
  exact two.trans (congrArg₂ (·+·) (shifted_piece_coeff A B L q m) midEq)

/-- Explicit finite sum in the two row coordinates, including missing entries. -/
theorem mixed_diagonal_sum (c : BandFrame A B g 4 p) (f : BandGeometry A B g 4 p s q)
    (hg : 5≤g) (wide : g≤q) (widths : p+q+t=g+4) (hm : m≤t) :
    (A*B).coeff (3*g+4+m) = (down A (3*g+4)*cut B (·≤q)).coeff m +
      ∑ ij ∈ (Finset.antidiagonal (t+m)).filter (fun ij : ℕ×ℕ => ij.1≤t ∧ ij.2≤t),
        A.coeff (g+p+ij.1)*B.coeff (g+q+ij.2) := by
  classical
  rw [mixed_diagonal c f hg wide widths hm]
  congr 1
  rw [coeff_mul,Finset.sum_filter]
  apply Finset.sum_congr rfl
  rintro ⟨i,j⟩ _
  have db := c.db
  by_cases ci : i≤t
  · by_cases gj : j≤t
    · simp [coeff_cut,ci,gj,Nat.add_comm i (g+p),Nat.add_comm j (g+q)]
    · have z : B.coeff (j+(g+q))=0 := coeff_eq_zero_of_natDegree_lt (by omega)
      simp [coeff_cut,ci,gj,z]
  · simp [coeff_cut,ci]

/-- The leading coefficient of B pairs with a middle A coefficient at the
    very degree where a unit suffix A coefficient pairs with the constant. -/
theorem unit_kills_middle {h : ℕ} (c : BandFrame A B g h p) (positive : 0<B.natDegree)
    (i : ℕ) (unit : A.coeff (3*g+h+i)=1) : A.coeff (g+p+i)=0 := by
  by_contra nz
  have db := c.db
  have clash := unit_pair_unique A B c.ha c.hb c.bf (3*g+h+i) 0 (g+p+i) B.natDegree
    unit c.b0 nz (c.bt ▸ one_ne_zero) (by omega)
  omega

theorem mixed_last_D_zero (c : BandFrame A B g 4 p) (f : BandGeometry A B g 4 p s q)
    (hg : 5≤g) (wide : g≤q) (widths : p+q+t=g+4) : (down A (3*g+4)).coeff t=0 := by
  rcases (upper_suffix_bits c f hg wide).1 t with z | unit
  · exact z
  have sq := f.sq
  have db := c.db
  have atD : A.coeff (3*g+4+t)=1 := by simpa only [coeff_down,Nat.add_comm t] using unit
  have kill := unit_kills_middle c (by omega) t atD
  exact (f.aS ((show s=g+p+t by omega) ▸ kill)).elim

/-- Reviewer reduction: the geometry with t=p cannot be realized. -/
theorem mixed_equal_impossible (c : BandFrame A B g 4 p) (f : BandGeometry A B g 4 p s q)
    (hg : 5≤g) (wide : g≤q) (widths : p+q+p=g+4) : False := by
  have z := mixed_last_D_zero c f hg wide widths
  have one := c.atM
  rw [coeff_down,Nat.add_comm p] at z
  exact one_ne_zero (one.symm.trans z)

/-- The occupied (s,b) unit removes the whole upper-left contribution. -/
private theorem last_zero_of_unit (c : BandFrame A B g 4 p) (before : s<3*g+4)
    (sum : s+B.natDegree=3*g+4+t) (unit : A.coeff s=1) (q : ℕ) :
    (down A (3*g+4)*cut B (·≤q)).coeff t=0 := by
  classical
  rw [coeff_mul]
  apply Finset.sum_eq_zero
  rintro ⟨i,j⟩ mem
  have ij := Finset.mem_antidiagonal.mp mem
  by_cases keep : j≤q
  · simp only [coeff_down,coeff_cut,if_pos keep]
    by_cases ai : A.coeff (i+(3*g+4))=0
    · simp [ai]
    by_cases bj : B.coeff j=0
    · simp [bj]
    have clash := unit_pair_unique A B c.ha c.hb c.bf s B.natDegree (i+(3*g+4)) j
      unit c.bt ai bj (by omega)
    omega
  · simp [keep]

/-- Reviewer reduction (3,0,1,1), directly from D₀=0 or D₀=1. -/
theorem reviewer_three_one_zero (c : BandFrame A B g 4 3)
    (f : BandGeometry A B g 4 3 (g+4) g) (hg : 5≤g) :
    (down A (3*g+4)*cut B (·≤g)).coeff 1=0 := by
  have d1 := mixed_last_D_zero c f hg le_rfl (t:=1) (by omega)
  have db := c.db
  rcases (upper_suffix_bits c f hg le_rfl).1 0 with z | u
  · have eq := coeff_single_pair (down A (3*g+4)) (cut B (·≤g)) 0 1 (by
      intro i j ij ai _
      have ne : i≠1 := fun e => ai (e ▸ d1)
      omega)
    exact eq.trans (by rw [z,zero_mul])
  have unit : A.coeff (3*g+4+0)=1 := by simpa only [coeff_down,Nat.zero_add,Nat.add_zero] using u
  have hole := unit_kills_middle c (by omega) 0 unit
  have single := coeff_single_pair A B (g+4) 0 (by
    intro i j eq ai bj
    have al := f.aBand i ai
    have bl := f.bBand j bj
    have ne : i≠g+3+0 := fun e => ai (e ▸ hole)
    omega)
  have lower : Bit (A.coeff (g+4)) := by simpa only [single,c.b0,mul_one] using c.bf ((g+4)+0)
  exact last_zero_of_unit c (by omega) (by omega) (lower.resolve_left f.aS) g

/-- With the factors binary the last mixed retained coefficient always vanishes. -/
theorem wide_last_zero (c : BandFrame A B g 4 p) (f : BandGeometry A B g 4 p s q)
    (hg : 5≤g) (wide : g≤q) (widths : p+q+t=g+4) :
    (down A (3*g+4)*cut B (·≤q)).coeff t=0 := by
  have sq := f.sq
  have db := c.db
  have unit := ((fourth_wide_end c f hg wide).1 s).resolve_left f.aS
  exact last_zero_of_unit c (by omega) (by omega) unit q

theorem six_mixed_sites (p r t m : ℕ) (budget : p+r+t=4)
    (hp : 0<p) (hm : 0<m) (inside : m≤t) (away : m≠p) :
    (p=2 ∧ r=0 ∧ t=2 ∧ m=1) ∨ (p=3 ∧ r=0 ∧ t=1 ∧ m=1) ∨
    (p=1 ∧ r=0 ∧ t=3 ∧ m=2) ∨ (p=1 ∧ r=0 ∧ t=3 ∧ m=3) ∨
    (p=1 ∧ r=1 ∧ t=2 ∧ m=2) ∨ (p=2 ∧ r=1 ∧ t=1 ∧ m=1) := by
  have ps : p=1 ∨ p=2 ∨ p=3 := by omega
  have ts : t=1 ∨ t=2 ∨ t=3 := by omega
  rcases ps with rfl | rfl | rfl <;> rcases ts with rfl | rfl | rfl <;> simp_all <;> omega

end Green28R09
