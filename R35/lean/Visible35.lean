import Triple35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

variable {A B U V : Poly} {i p t l : ℕ}

theorem findOffset (L : Ends A U V p t) (small : l<p)
    (bad : ¬ ∃ c : ℚ, A.coeff (p+l)-A.coeff l*A.coeff p=(c:ℝ)) :
    ∃ j δ, Offset U V p j δ := by
  classical
  have mis : V.coeff (p+l)≠U.coeff l := by
    intro eq
    obtain ⟨x,_,u,_,_⟩ := L.split (p+l)
    apply bad
    refine ⟨x,?_⟩
    rw [lineRead L.toLine (p+l),lineRead L.toLine l,L.early l small,eq,u]
    ring
  have some : ∃ i, V.coeff (p+i)≠U.coeff i := ⟨l,mis⟩
  let j := Nat.find some
  have ne : V.coeff (p+j)≠U.coeff j := Nat.find_spec some
  have bound : j≤l := Nat.find_min' some mis
  refine ⟨j,V.coeff (p+j)-U.coeff j,?_,lt_of_le_of_lt bound small,?_,rfl,sub_ne_zero.mpr ne⟩
  · by_contra! e
    rw [show j=0 by omega,add_zero,L.vp,L.u0] at ne
    exact ne rfl
  intro i hij
  exact not_ne_iff.mp (Nat.find_min some hij)

/-- An observable failure of rational alignment, at any eligible index, suffices.
    i is the least occupied index of the original first factor. -/
theorem realOffset (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (dim : finrank ℚ (coeffSpan A)=2)
    {r t : ℕ} (ends : Boundary A r t)
    (base : A.coeff i≠0) (before : ∀ m<i, A.coeff m=0)
    (small : i+l<r)
    (bad : ¬ ∃ c : ℚ, A.coeff (r+l)-A.coeff (i+l)*A.coeff r=(c:ℝ)) :
    let h := finrank ℚ (coeffField A)-1
    let q := (strictValues B).card
    2*h-1≤q ∧ (A.coeff r≠A.coeff (A.natDegree-t) →
      A.coeff r + A.coeff (A.natDegree-t)≠1 → 3*h-2≤q) := by
  obtain ⟨u,_,F,G,U,V,p,s,φ,left,_,H,_,degree,L,bound,x,y,top,_,_,_,vals,_,extra⟩ :=
    realCoordinates ma mb ha hb bits dim
  have same : i=u := by
    rcases lt_trichotomy i u with lt|eq|lt
    · rw [←left] at base
      exact (base (shift_low F u i lt)).elim
    · exact eq
    have z := before u lt
    rw [←left] at z
    have e := shift_read F u 0
    rw [Nat.add_zero,H.a0] at e
    rw [e] at z
    exact (one_ne_zero z).elim
  subst i
  obtain ⟨rfl,rfl⟩ := bound.unique ends
  rw [add_assoc,←left,shift_read,shift_read,shift_read] at bad
  obtain ⟨j,δ,o⟩ := findOffset L (l:=l) (by omega) bad
  dsimp only
  refine ⟨extra _ _ o,?_⟩
  rw [x,y,vals]
  exact threeColumns H L degree top o

end Green28R35
