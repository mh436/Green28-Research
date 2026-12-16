import Mirror36
import Cubic36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {A B g U V S P : Poly} {h p t d : ℕ} {φ : Form}

theorem bothWays (s : Split A B U V p t h d φ g P S) (H : Normalized A B)
    (L : Ends A U V p t) (dim : finrank ℚ (coeffSpan A)=2)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    (eq : B.natDegree=h*(p+t)+d) (low : d<h) :
    Obstruction B S h d ∧ 4≤d ∧
      ((t<p ∧ Jump S h p) ∨ (p<t ∧ Jump S.reverse h t)) := by
  have large := degree_three H.ma H.mb H.ha H.hb H.bits dim
  have hh : 2≤h := by omega
  rcases lt_or_gt_of_ne (differentEnds H L top (by omega)) with pt|tp
  · obtain ⟨_,_,_,_,N,r,dr,tr⟩ := orientOther s H L dim degree top eq low
    have R := reverseNorm H
    have obs := oriented r R N dr tr hh low pt
    have jump := forceJump r R N dr tr (by omega) pt
    have notbit : ¬Binary S := fun b => obs.nonbit ((bit_reflect _ _).2 b)
    have size := obs.size
    rw [massReverse s.s0] at size
    exact ⟨⟨s.factorB H L degree top,(s.leading H L).2.2.2.1,s.s0,s.integer H L degree top,
      s.ds,notbit,obs.lower,size⟩,jump.four R obs low,Or.inr ⟨pt,jump⟩⟩
  have obs := oriented s H L degree top hh low tp
  have jump := forceJump s H L degree top (by omega) tp
  exact ⟨obs,jump.four H obs low,Or.inl ⟨tp,jump⟩⟩

structure FactorData (A B U V : Poly) (p t h d : ℕ) (φ : Form)
    (g P S : Poly) : Prop where
  split : Split A B U V p t h d φ g P S
  formA : A=g*(P+C (A.coeff p)*X^p)
  intG : IntegerPoly g
  monG : g.Monic
  monP : P.Monic
  intP : ∀ i, i≠p → ∃ z : ℤ, P.coeff i=(z:ℝ)
  slope : V.leadingCoeff=1
  same : A.coeff p=A.coeff (A.natDegree-t)
  obstruction : Obstruction B S h d
  lower : 4≤d
  sizeJump : (t<p ∧ Jump S h p) ∨ (p<t ∧ Jump S.reverse h t)

theorem defectStructure (H : Normalized A B)
    (L : Ends A U V p t) (dim : finrank ℚ (coeffSpan A)=2)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    (eq : B.natDegree=h*(p+t)+d) (low : d<h) :
    ∃ g P S, FactorData A B U V p t h d φ g P S := by
  obtain ⟨g,P,S,s⟩ := smallSplit H L top eq low
  obtain ⟨gi,gm,pm,_,lc,y⟩ := s.leading H L
  obtain ⟨o,four,j⟩ := bothWays s H L dim degree top eq low
  exact ⟨g,P,S,s,s.factorA L,gi,gm,pm,fun _ ne => s.intPart H L ne,lc,y,o,four,j⟩

end Green28R36
