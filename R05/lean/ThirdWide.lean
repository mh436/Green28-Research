import ThirdLayerCheck

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04

namespace Green28R05
variable {A B : Poly} {g p s q : ℕ}

/-- At the last mixed site a unit middle-row term forces the entire
    contribution of the upper-left rectangle to vanish. -/
theorem top_rectangle_zero (c : BandFrame A B g 3 p) {l t : ℕ}
    (sum : s+B.natDegree=l+t) (before : s<l) (unit : A.coeff s=1) (q : ℕ) :
    (down A l * cut B (·≤q)).coeff t=0 := by
  classical
  rw [coeff_mul]
  apply Finset.sum_eq_zero
  rintro ⟨i,j⟩ mem
  have ij := Finset.mem_antidiagonal.mp mem
  by_cases keep : j≤q
  · simp only [coeff_down,coeff_cut,if_pos keep]
    by_cases ai : A.coeff (i+l)=0
    · simp [ai]
    by_cases bj : B.coeff j=0
    · simp [bj]
    have clash := unit_pair_unique A B c.ha c.hb c.bf s B.natDegree (i+l) j unit c.bt ai bj (by omega)
    omega
  · simp [keep]

/-- A wide lower end of B leaves at most three degrees of freedom split
    between the two upper suffix degrees. -/
theorem wide_end (c : BandFrame A B g 3 p) (f : BandGeometry A B g 3 p s q)
    (hg : 4≤g) (wide : g≤q) : Binary B := by
  let l := 3*g+3
  let u := g+q
  let t := g+3-(p+q)
  let D := down A l
  let G := down B u
  let E := cut B (·≤q)
  have db := c.db
  have da : A.natDegree=l+p := c.da
  have sq := f.sq
  have budget := f.budget
  have widths : p+q+t=g+3 := by dsimp [t]; omega
  have sum : s+B.natDegree=l+t := by dsimp [l]; omega
  have dData := suffix_degree_monic A c.ma l (by omega)
  have gData := suffix_degree_monic B c.mb u (by dsimp [u]; omega)
  have dD : D.natDegree=p := by change (down A l).natDegree=p; omega
  have dG : G.natDegree=t := by change (down B u).natDegree=t; dsimp [u] at *; omega
  have dE : E.natDegree≤q := prefix_deg B q
  have exactTop : down (A*B) (l+u)=D*G := by
    apply down_rectangle
    intro i j ai bj
    have al := f.aBand i ai
    have bl := f.bBand j bj
    have di := le_natDegree_of_ne_zero ai
    have dj := le_natDegree_of_ne_zero bj
    dsimp [l,u] at *
    omega
  have dgBit : Binary (D*G) := by
    rw [← exactTop]
    exact fun n => (coeff_down _ _ n).symm ▸ c.bf _
  have hD : Nonneg D := fun i => (coeff_down A l i).symm ▸ c.ha _
  have hG : Nonneg G := fun i => (coeff_down B u i).symm ▸ c.hb _
  have hE : Nonneg E := cut_nn B _ c.hb
  have swap : Binary (G*D) := by rwa [mul_comm]
  have bD : Binary D := by
    by_cases small : p≤2
    · exact small_factor_binary_any D G dData.2 gData.2 hD hG dgBit (by omega)
    · have bG := small_factor_binary_any G D gData.2 dData.2 hG hD swap (by omega)
      exact binary_cofactor D G gData.2 bG hD hG dgBit
  have bG := binary_cofactor G D dData.2 bD hG hD swap
  have e0 : E.coeff 0=1 := by simp [E,c.b0]
  have dp : D.coeff p=1 := dD ▸ dData.2.coeff_natDegree
  have bound (m : ℕ) : (D*E).coeff m≤1 := by
    rw [← show (cut A (l≤·)*cut B (·≤q)).coeff (l+m)=(D*E).coeff m from
      shifted_piece_coeff A B l q m]
    exact (clipped_coefficient_le A B _ _ c.ha c.hb _).trans (bound_of_bit (c.bf _))
  have kill (i : ℕ) (ai : A.coeff (l+i)=1) : A.coeff (g+p+i)=0 := by
    by_contra nz
    have clash := unit_pair_unique A B c.ha c.hb c.bf (l+i) 0 (g+p+i) B.natDegree
      ai c.b0 nz (c.bt ▸ one_ne_zero) (by dsimp [l]; omega)
    dsimp [l] at clash
    omega
  have last (qeq : q=g) (endpos : p+q<s)
      (empty : ∀ i, g+p≤i → i<s → A.coeff i=0) : (D*E).coeff t=0 := by
    have eq := coeff_single_pair A B s 0 (by
      intro i j ij ai bj
      have a := f.aBand i ai
      have b := f.bBand j bj
      have no : ¬(g+p≤i ∧ i<s) := fun x => ai (empty i x.1 x.2)
      omega)
    have bit : Bit (A.coeff s) := by simpa only [eq,c.b0,mul_one] using c.bf (s+0)
    exact top_rectangle_zero c sum (by dsimp [l]; omega) (bit.resolve_left f.aS) q
  have bDE : Binary (D*E) := by
    intro m
    by_cases zero : m=0
    · simpa only [zero,mul_coeff_zero,e0,mul_one] using bD 0
    by_cases far : p+q<m
    · have deg := natDegree_mul_le (p:=D) (q:=E)
      exact Or.inl (coeff_eq_zero_of_natDegree_lt (by omega))
    by_cases pure : t<m
    · have pair := retained_coefficient A B (l≤·) (·≤q) (l+m) (by
        intro i j eq ai bj
        have a := f.aBand i ai
        have b := f.bBand j bj
        have di := le_natDegree_of_ne_zero ai
        have dj := le_natDegree_of_ne_zero bj
        dsimp [l] at *
        omega)
      rw [← show (A*B).coeff (l+m)=(D*E).coeff m from pair.trans (shifted_piece_coeff A B l q m)]
      exact c.bf _
    by_cases atp : m=p
    · have lower := term_le_coeff D E hD hE p 0
      rw [dp,e0,mul_one,Nat.add_zero] at lower
      exact Or.inr (atp ▸ le_antisymm (bound p) lower)
    by_cases pz : p=0
    · have single := coeff_single_pair A B 0 m (by
        intro i j ij ai _
        have a := f.aBand i ai
        omega)
      have bm : Bit (B.coeff m) := by simpa only [single,c.a0,one_mul] using c.bf (0+m)
      have eq := coeff_single_pair D E 0 m (by
        intro i j _ ai _
        have di := le_natDegree_of_ne_zero ai
        omega)
      have d0 : D.coeff 0=1 := pz ▸ dp
      have eqm : (D*E).coeff m=B.coeff m := by
        simpa only [Nat.zero_add,d0,one_mul,E,coeff_cut,if_pos (by omega : m≤q)] using eq
      exact eqm ▸ bm
    have cases : (p=2 ∧ t=1 ∧ m=1) ∨ (p=1 ∧ t=2 ∧ m=2) := by omega
    have qg : q=g := by rcases cases with h|h <;> omega
    have before : p+q<s := by rcases cases with h|h <;> omega
    have mt : m=t := by rcases cases with h|h <;> omega
    have second (p1 : p=1) : A.coeff (g+p+1)=0 := by
      apply kill 1
      rw [← p1]
      exact c.atM
    rcases bD 0 with d0 | d0
    · rcases cases with ⟨_,_,m1⟩ | ⟨p1,_,m2⟩
      · have eq := coeff_single_pair D E 1 0 (by
          intro i j ij ai _
          have ne : i≠0 := fun e => ai (e ▸ d0)
          omega)
        have eqm : (D*E).coeff 1=D.coeff 1 := by simpa only [Nat.add_zero,e0,mul_one] using eq
        rw [m1,eqm]
        exact bD 1
      · by_cases cz : A.coeff (g+p)=0
        · have endzero := last qg before (by
            intro i lo hi
            have choices : i=g+p ∨ i=g+p+1 := by omega
            rcases choices with e|e
            · exact e ▸ cz
            · exact e ▸ second p1)
          exact Or.inl (mt ▸ endzero)
        · have bm : Bit (B.coeff 1) := by
            by_cases bz : B.coeff 1=0
            · exact Or.inl bz
            have eq := coeff_single_pair A B (g+p) 1 (by
              intro i j ij ai bj
              have a := f.aBand i ai
              have b := f.bBand j bj
              have ne : i≠g+p+1 := fun e => ai (e ▸ second p1)
              omega)
            have unit := (c.bf ((g+p)+1)).resolve_left (eq ▸ mul_ne_zero cz bz)
            exact Or.inr (one_pair (c.ha _) (c.hb _) (c.ua _) (c.ub _) (eq.symm ▸ unit)).2
          have eq := coeff_single_pair D E 1 1 (by
            intro i j ij ai _
            have di := le_natDegree_of_ne_zero ai
            have ne : i≠0 := fun e => ai (e ▸ d0)
            omega)
          have d1 : D.coeff 1=1 := p1 ▸ dp
          have e1 : E.coeff 1=B.coeff 1 := by simp [E,show 1≤q by omega]
          have eqm : (D*E).coeff m=B.coeff 1 := by simpa only [m2, d1,one_mul,e1] using eq
          exact eqm ▸ bm
    · have cu : A.coeff l=1 := by simpa only [D,coeff_down,Nat.zero_add] using d0
      have cz := kill 0 (by simpa only [Nat.add_zero] using cu)
      rw [Nat.add_zero] at cz
      have endzero := last qg before (by
        intro i lo hi
        rcases cases with ⟨p2,_,_⟩|⟨p1,_,_⟩
        · exact (show i=g+p by omega) ▸ cz
        · have choices : i=g+p ∨ i=g+p+1 := by omega
          rcases choices with e|e
          · exact e ▸ cz
          · exact e ▸ second p1)
      exact Or.inl (mt ▸ endzero)
  have bE := binary_cofactor E D dData.2 bD hE hD (by rwa [mul_comm E D])
  intro j
  by_cases zero : B.coeff j=0
  · exact Or.inl zero
  rcases f.bBand j zero with low|high
  · simpa only [E,coeff_cut,if_pos low] using bE j
  · have le : u≤j := high
    simpa only [G,coeff_down,Nat.sub_add_cancel le] using bG (j-u)

end Green28R05
