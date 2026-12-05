import FifthLarge

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R05 Green28R08 Green28R13
namespace Green28R14

abbrev pref (P : Poly) (p : Nat) := cut P (·≤p)
def middle (A : Poly) (t s : Nat) := down (pref A s) t

structure Layout (A B : Poly) (g p q r s t v : Nat) : Prop where
  frame : BandFrame A B g 5 p
  sizes : 6≤g ∧ p<g ∧ q<g ∧ r<g
  positions : s+q=2*g+5 ∧ t=g+p+r ∧ v+r=B.natDegree ∧ t≤s
  middle_nz : A.coeff t≠0
  along : ∀ i, A.coeff i≠0 → i≤p ∨ (t≤i ∧ i≤s) ∨ 3*g+5≤i
  short : ∀ j, B.coeff j≠0 → j≤q ∨ v≤j

variable {A B : Poly} {g p q r s sr t v : Nat}

theorem narrow_layout (c : BandFrame A B g 5 p) (front : BandGeometry A B g 5 p s q)
    (back : BandGeometry A.reverse B.reverse g 5 p sr r)
    (hg : 6≤g) (pg : p<g) (qg : q<g) (rg : r<g)
    (ends : ∀ j, B.coeff j≠0 → j≤q ∨ B.natDegree-j≤r) :
    Layout A B g p q r s (g+p+r) (B.natDegree-r) := by
  have da := c.da
  have db := c.db
  have sq := front.sq
  have srq := back.sq
  have room := front.budget
  have rev (i : Nat) (ai : A.coeff i≠0) : A.reverse.coeff (A.natDegree-i)≠0 :=
    fun bad => ai ((reflected_entry A (le_natDegree_of_ne_zero ai)).symm.trans bad)
  have sloc := back.aBand _ (rev _ front.aS)
  have sl := le_natDegree_of_ne_zero front.aS
  have tpos := back.aS
  rw [coeff_reverse,revAt_le (by omega : sr≤A.natDegree),show A.natDegree-sr=g+p+r by omega] at tpos
  refine ⟨c,⟨hg,pg,qg,rg⟩,⟨sq,rfl,by omega,by omega⟩,tpos,?_,?_⟩
  · intro i ai
    have fl := front.aBand i ai
    have bl := back.aBand _ (rev i ai)
    have bound := le_natDegree_of_ne_zero ai
    omega
  · intro j bj
    have bl := ends j bj
    omega

theorem middle_coeff (A : Poly) (t s i : Nat) :
    (middle A t s).coeff i = if i+t≤s then A.coeff (i+t) else 0 := by
  by_cases keep : i+t≤s <;> simp [middle,pref,keep]

theorem middle_bound (A : Poly) (t s : Nat) : (middle A t s).natDegree≤s-t := by
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro i beyond
  rw [middle_coeff,if_neg (by omega)]

theorem Layout.long_split (e : Layout A B g p q r s t v) :
    A = pref A p + X^t*middle A t s + X^(3*g+5)*down A (3*g+5) := by
  have sizes := e.sizes
  have loc := e.positions
  ext i
  simp only [coeff_add,pref,coeff_cut,coeff_X_pow_mul',middle_coeff,coeff_down]
  by_cases lo : i≤p
  · simp [lo,show ¬t≤i by omega,show ¬3*g+5≤i by omega]
  by_cases hi : 3*g+5≤i
  · simp [lo,hi,show t≤i by omega,Nat.sub_add_cancel hi,Nat.sub_add_cancel (by omega : t≤i),
      show ¬i≤s by omega]
  by_cases mid : t≤i ∧ i≤s
  · simp [lo,hi,mid.1,Nat.sub_add_cancel mid.1,mid.2]
  have hole : A.coeff i=0 := by by_contra nz; have := e.along i nz; omega
  by_cases start : t≤i
  · simp [lo,hi,start,Nat.sub_add_cancel start,show ¬i≤s by omega,hole]
  · simp [lo,hi,start,hole]

theorem Layout.short_split (e : Layout A B g p q r s t v) :
    B = pref B q + X^v*down B v := by
  have pos := e.positions
  have sizes := e.sizes
  have db := e.frame.db
  ext j
  simp only [coeff_add,pref,coeff_cut,coeff_X_pow_mul',coeff_down]
  by_cases lo : j≤q
  · simp [lo,show ¬v≤j by omega]
  by_cases hi : v≤j
  · simp [lo,hi,Nat.sub_add_cancel hi]
  have hole : B.coeff j=0 := by by_contra nz; have := e.short j nz; omega
  simp [lo,hi,hole]

theorem Layout.pure (e : Layout A B g p q r s t v) (m : Nat) (room : p+q≤m)
    (long : m<t) (short : m<v ∨ (m=v ∧ B.coeff v=0)) :
    cut (A*B) (·≤m)=pref A p*pref B q := by
  apply cut_mul
  intro i j ai bj
  have a := e.along i ai
  have b := e.short j bj
  have pos := e.positions
  have sz := e.sizes
  rcases short with less | ⟨same,absent⟩
  · omega
  · have diff : j≠v := fun h => bj (h ▸ absent)
    omega

theorem Layout.prefix_identity (e : Layout A B g p q r s t v) :
    cut (A*B) (·≤p+q)=pref A p*pref B q := by
  have pos := e.positions
  have sz := e.sizes
  have db := e.frame.db
  exact e.pure _ le_rfl (by omega) (Or.inl (by omega))

theorem fair_read (c : BandFrame A B g 5 p) {q m : Nat}
    (equal : cut (A*B) (·≤m)=pref A p*pref B q) (fair : Fair (cut (A*B) (·≤m))) :
    Binary (pref B q) := by
  have bits := equal ▸ cut_bin _ _ c.bf
  have mon := monic_prefix_factors _ _ _ _ c.ha c.hb c.a0 c.b0 c.ua c.ub bits
  exact (fair _ _ mon.1 mon.2 (cut_nn _ _ c.ha) (cut_nn _ _ c.hb) equal.symm).2

theorem Layout.short_prefix (e : Layout A B g p q r s t v) (small : p≤4 ∨ q≤4) :
    Binary (pref B q) := by
  have c := e.frame
  have eq := e.prefix_identity
  rcases small with left | right
  · have bits := eq ▸ cut_bin _ _ c.bf
    have mon := monic_prefix_factors _ _ _ _ c.ha c.hb c.a0 c.b0 c.ua c.ub bits
    have swap : Binary (pref B q*pref A p) := by rwa [mul_comm]
    have ba := quartic_factor
      ⟨mon.2,mon.1,cut_nn _ _ c.hb,cut_nn _ _ c.ha,swap,by simp [pref,c.b0],by simp [pref,c.a0]⟩
      ((prefix_deg A p).trans left)
    exact binary_cofactor _ _ mon.1 ba (cut_nn _ _ c.hb) (cut_nn _ _ c.ha) swap
  · exact rectangle_prefix c _ right eq

end Green28R14
