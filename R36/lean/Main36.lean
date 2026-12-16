import Both36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {A B G S U V : Poly} {h d j p t : ℕ} {φ : Form}

/-- The actual diameter of the support. -/
def width (B : Poly) := B.natDegree-B.natTrailingDegree

def NoRationalPart (B : Poly) : Prop :=
  ∀ S : Poly, S ∣ B → RationalPoly S → S.coeff 0=1 → S.natDegree=0

theorem shiftDimensions (e : X^j*G=B) (one : G.coeff 0=1) :
    B.natTrailingDegree=j ∧ width B=G.natDegree := by
  have nz := constantNZ one
  have z := natTrailingDegree_eq_zero.mpr
    (Or.inr (show G.coeff 0≠0 by rw [one]; exact one_ne_zero))
  have base : B.natTrailingDegree=j := by
    rw [←e,natTrailingDegree_mul (pow_ne_zero j X_ne_zero) nz,natTrailingDegree_X_pow,z,add_zero]
  refine ⟨base,?_⟩
  rw [width,base,←e,natDegree_mul (pow_ne_zero j X_ne_zero) nz,natDegree_X_pow,Nat.add_sub_cancel_left]

theorem Obstruction.up (o : Obstruction G S h d) (e : X^j*G=B) : Obstruction B S h d := by
  have sd : S ∣ B := by rw [←e];exact dvd_mul_of_dvd_right o.div _
  exact ⟨sd,o.mon,o.one,o.integral,o.degree,o.nonbit,o.lower,o.size⟩

/-- No extra condition on the original factorization. This interface supplies the
    normalization, the shared coordinate, and the residual polynomial if d<h. -/
theorem realStructure (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (dim : finrank ℚ (coeffSpan A)=2) :
    let h := finrank ℚ (coeffField A)-1
    ∃ F G U V p t d φ, X^A.natTrailingDegree*F=A ∧ X^B.natTrailingDegree*G=B ∧
      Normalized F G ∧ Ends F U V p t ∧ Boundary A (A.natTrailingDegree+p) t ∧
      A.coeff (A.natTrailingDegree+p)=F.coeff p ∧ A.coeff (A.natDegree-t)=F.coeff (F.natDegree-t) ∧
      finrank ℚ (coeffSpan F)=2 ∧ finrank ℚ (coeffField F)=h+1 ∧
      Top (F.coeff p) h φ ∧ width B=G.natDegree ∧ G.natDegree=h*(p+t)+d ∧
      min 4 h≤d ∧ (d<h → ∃ g P S, FactorData F G U V p t h d φ g P S ∧ Obstruction B S h d) := by
  intro h
  obtain ⟨i,j,F,G,U,V,p,t,φ,x,y,H,df,degree,L,ends,l,r,top,_,sep,_⟩ :=
    realCoordinates ma mb ha hb bits dim
  have ai := (shiftDimensions x H.a0).1
  obtain ⟨bj,w⟩ := shiftDimensions y H.b0
  let d := G.natDegree-h*(p+t)
  have eq : G.natDegree=h*(p+t)+d := (Nat.add_sub_of_le sep.le).symm
  have cond (low : d<h) : ∃ g P S, FactorData F G U V p t h d φ g P S ∧ Obstruction B S h d := by
    obtain ⟨g,P,S,s⟩ := defectStructure H L df degree top eq low
    exact ⟨g,P,S,s,s.obstruction.up y⟩
  refine ⟨F,G,U,V,p,t,d,φ,by rwa [ai],by rwa [bj],H,L,by rwa [ai],by rwa [ai],r,
    df,degree,top,w,eq,?_,cond⟩
  rcases lt_or_ge d h with e|e
  · obtain ⟨_,_,_,s,_⟩ := cond e
    exact (min_le_left 4 h).trans s.lower
  exact (min_le_right 4 h).trans e

/-- r is the first strict position of the input A. B may start with zeros. -/
theorem realDegree (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (dim : finrank ℚ (coeffSpan A)=2)
    {r t : ℕ} (ends : Boundary A r t) :
    let h := finrank ℚ (coeffField A)-1
    let p := r-A.natTrailingDegree
    let E := width B
    h*(p+t)+min 4 h≤E ∧
    (E<h*(p+t)+h → A.coeff r=A.coeff (A.natDegree-t) ∧
       ∃ S, RationalPoly S ∧ Obstruction B S h (E-h*(p+t))) ∧
    (A.coeff r≠A.coeff (A.natDegree-t) ∨ NoRationalPart B → h*(p+t+1)≤E) := by
  intro h
  obtain ⟨F,G,U,V,p,s,d,φ,_,_,_,_,b,x,y,_,_,_,w,e,lo,cond⟩ :=
    realStructure ma mb ha hb bits dim
  obtain ⟨rfl,rfl⟩ := b.unique ends
  dsimp only
  rw [Nat.add_sub_cancel_left,w,e]
  change min 4 h≤d at lo
  refine ⟨Nat.add_le_add_left lo _,?_,?_⟩
  · intro low
    obtain ⟨_,_,S,a,o⟩ := cond (Nat.lt_of_add_lt_add_left low)
    rw [Nat.add_sub_cancel_left,x,y]
    exact ⟨a.same,S,a.split.sr,o⟩
  intro extra
  rw [Nat.mul_add h (p+s) 1,mul_one]
  by_contra! bad
  obtain ⟨_,_,S,a,o⟩ := cond (Nat.lt_of_add_lt_add_left bad)
  rcases extra with diff|none
  · rw [x,y] at diff
    exact diff a.same
  have z := none S o.div a.split.sr o.one
  have f := a.lower
  rw [o.degree] at z
  omega

end Green28R36
