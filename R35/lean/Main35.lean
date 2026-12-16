import Base35
import Extra35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

variable {A B U V : Poly} {p t h : ℕ} {φ : Form}

/-- Full access to the projected rows, including the top and bottom boundary data. -/
theorem normalizedCoordinates (H : Normalized A B) (dim : finrank ℚ (coeffSpan A)=2)
    (degree : finrank ℚ (coeffField A)=h+1) :
    ∃ U V p t φ, Ends A U V p t ∧ Boundary A p t ∧ Top (A.coeff p) h φ ∧
      p≠t ∧ h*(p+t)<B.natDegree ∧
      (∀ k<h, U * track B (A.coeff p) h φ (k+1) = -(V * track B (A.coeff p) h φ k)) ∧
      (∀ k≤h, Ray (track B (A.coeff p) h φ k) p t B.natDegree V.leadingCoeff k) ∧
      2*h≤(strictPositions B).card ∧ h+(gain h V.leadingCoeff).card≤(strictValues B).card ∧
      (∀ j δ, Offset U V p j δ → 2*h-1≤(strictValues B).card) := by
  obtain ⟨U,V,p,l⟩ := affine_line H.ma H.a0 dim
  have L := getEnds H l
  obtain ⟨φ,top⟩ := makeTop H l degree
  have sep := strictDegree H L dim degree top
  have n := degree_three H.ma H.mb H.ha H.hb H.bits dim
  exact ⟨U,V,p,_,φ,L,L.boundary H,top,differentEnds H L top (by omega),sep,
    fun _ k => project H l top k,fun _ k => rays H L top k,
    positionCount H L top sep,columnCount H L top,fun _ _ o => extraColumn H L degree top o⟩

/-- The displacement i is the initial power of A. The right depth t is unchanged. -/
theorem realCoordinates (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (dim : finrank ℚ (coeffSpan A)=2) :
    let h := finrank ℚ (coeffField A)-1
    ∃ i j F G U V p t φ, X^i*F=A ∧ X^j*G=B ∧ Normalized F G ∧
      finrank ℚ (coeffSpan F)=2 ∧ finrank ℚ (coeffField F)=h+1 ∧
      Ends F U V p t ∧ Boundary A (i+p) t ∧
      A.coeff (i+p)=F.coeff p ∧ A.coeff (A.natDegree-t)=F.coeff (F.natDegree-t) ∧
      Top (F.coeff p) h φ ∧ p≠t ∧ h*(p+t)<G.natDegree ∧
      2*h≤(strictPositions B).card ∧ strictValues B=strictValues G ∧
      h+(gain h V.leadingCoeff).card≤(strictValues B).card ∧
      (∀ l δ, Offset U V p l δ → 2*h-1≤(strictValues B).card) := by
  intro h
  obtain ⟨i,j,F,G,left,right,H⟩ := split_lowest ma mb ha hb bits
  obtain ⟨df,eq⟩ := shiftedRank ma mb bits H left right dim
  have degree : finrank ℚ (coeffField F)=h+1 := by
    have := degree_three ma mb ha hb bits dim
    dsimp [h]; omega
  obtain ⟨U,V,p,t,φ,L,b,top,diff,sep,_,_,pc,qc,o⟩ := normalizedCoordinates H df degree
  obtain ⟨bound,x,y⟩ := shiftedBoundary mb ha hb bits H left b
  obtain ⟨pos,vals⟩ := shiftedStrict ma ha hb bits H right
  refine ⟨i,j,F,G,U,V,p,t,φ,left,right,H,df,degree,L,bound,x,y,top,diff,sep,?_,vals,?_,?_⟩
  · rw [pos,card_image_of_injective _ (show Function.Injective (j+·) from fun _ _ e => Nat.add_left_cancel e)]
    exact pc
  · rwa [vals]
  rwa [vals]

theorem realPositions (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (dim : finrank ℚ (coeffSpan A)=2) :
    2*(finrank ℚ (coeffField A)-1) ≤ (strictPositions B).card := by
  obtain ⟨_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,pc,_⟩ :=
    realCoordinates ma mb ha hb bits dim
  exact pc

/-- r and D-t are signed-off by Boundary on the original support. -/
theorem realSpectrum (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (dim : finrank ℚ (coeffSpan A)=2)
    {r t : ℕ} (ends : Boundary A r t) :
    let h := finrank ℚ (coeffField A)-1
    let x := A.coeff r
    let y := A.coeff (A.natDegree-t)
    let q := (strictValues B).card
    (∃ c v : ℚ, v≠0 ∧ y=(c:ℝ)+v*x) ∧
    (∀ c v : ℚ, y=(c:ℝ)+v*x → (v=1 ↔ x=y) ∧ (v= -1 ↔ x+y=1) ∧
      h+(gain h (v:ℝ)).card ≤ q) ∧
    h+1≤q ∧ (x≠y → h+(h+1)/2≤q ∧ (x+y≠1 → 2*h≤q)) := by
  obtain ⟨i,j,F,G,U,V,p,s,φ,_,_,H,_,_,L,bound,x,y,top,_,_,_,vals,count,_⟩ :=
    realCoordinates ma mb ha hb bits dim
  obtain ⟨rfl,rfl⟩ := bound.unique ends
  dsimp only
  rw [x,y]
  refine ⟨?_,?_,?_,?_⟩
  · obtain ⟨c,v,_,nz,e⟩ := L.slope
    exact ⟨c,v,nz,e⟩
  · intro c v split
    have lead := slopeUnique H L split
    have e := signs H L
    rw [lead] at e count
    norm_cast at e
    exact ⟨e.1,e.2,count⟩
  · have := degree_three ma mb ha hb bits dim
    have := degree_le_values ma mb ha hb bits dim
    omega
  rw [vals]
  exact endValues H L top

end Green28R35
