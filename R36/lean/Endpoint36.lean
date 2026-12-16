import Early36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {A B g U V S P : Poly} {h p t d j : ℕ} {φ : Form}

/-- The intermediate factor P has no positive off-centre terms except its leading unit.
    The common coordinate at the two first fractions forces the endpoint equality. -/
theorem bridge (H : Normalized A B) (L : Ends A U V p t)
    (dim : finrank ℚ (coeffSpan A)=2) (degree : finrank ℚ (coeffField A)=h+1)
    (top : Top (A.coeff p) h φ) (eq : B.natDegree=h*(p+t)+d) (low : d<h)
    (F : FactorData A B U V p t h d φ g P S) (ok : Mild S h) :
    Below (P-1) p ∧ (∀ i, p<i → i<p+t → P.coeff i=0) ∧ S.coeff p=S.reverse.coeff t := by
  have s := F.split
  have R := reverseNorm H
  obtain ⟨Y,W,_,_,N,_,dr,tr⟩ := orientOther s H L dim degree top eq low
  have a : A.reverse.coeff t=A.coeff p := by
    rw [coeff_reverse,revAt_le (L.boundary H).2.2.1,F.same]
  have step : track B.reverse (A.reverse.coeff t) h φ 0=P.reverse^h*S.reverse := by
    rw [a,reverseStart H top,s.zeroRow,reverse_mul_of_domain,reversePower]
  have ro : S.reverse.coeff 0=1 := by rw [coeff_zero_reverse,F.obstruction.mon.leadingCoeff]
  have po : P.reverse.coeff 0=1 := by rw [coeff_zero_reverse,F.monP.leadingCoeff]
  have front := mildGap H L degree top s.zeroRow ok s.s0 s.p0 (fun i hi=>F.intP _ hi.ne)
  have back := mildGap R N dr tr step ok.reverse ro po (by
    intro i hi
    rw [coeff_reverse,revAt_le (by rw [s.dp];omega : i≤P.natDegree),s.dp]
    exact F.intP _ (by omega))
  refine ⟨front,?_,?_⟩
  · intro i il ih
    have u := back (p+t-i) (by omega)
    rw [coeff_sub,coeff_one,if_neg (by omega : p+t-i≠0),sub_zero,coeff_reverse,s.dp,
      revAt_le (by omega : p+t-i≤p+t),show p+t-(p+t-i)=i by omega] at u
    exact u
  have pair : B.coeff p=B.reverse.coeff t := by
    rw [firstPartner H L degree top,firstPartner R N dr tr,a]
  have read : (track B (A.coeff p) h φ 0).coeff p=
      (track B.reverse (A.reverse.coeff t) h φ 0).coeff t := by
    rw [readTrack,readTrack,pair,a]
  rw [s.zeroRow,step,firstRead s.s0 front L.pos,firstRead ro back L.later,coeff_reverse P,s.dp,
    revAt_le (by omega : t≤p+t),Nat.add_sub_cancel] at read
  exact add_right_cancel read

theorem endpointRule (H : Normalized A B) (L : Ends A U V p t)
    (dim : finrank ℚ (coeffSpan A)=2) (degree : finrank ℚ (coeffField A)=h+1)
    (top : Top (A.coeff p) h φ) (eq : B.natDegree=h*(p+t)+d) (low : d<h)
    (F : FactorData A B U V p t h d φ g P S) (ok : Mild S h) (orient : t<p) :
    S.coeff p=S.reverse.coeff t ∧ S.coeff t=1 ∧ S.coeff p-S.coeff (p+t)=(h:ℝ) := by
  obtain ⟨front,mid,same⟩ := bridge H L dim degree top eq low F ok
  have s := F.split
  have m : P.coeff (p+t)=1 := by rw [←s.dp,F.monP.coeff_natDegree]
  have one : S.coeff t=1 := by
    rcases (earlyS s H L degree top front orient).2 with z|w
    · have row := atLate s H L degree top (by omega) front L.later orient mid
      rw [z,m,mul_zero,add_zero] at row
      exact (ok _ (heavy (H.hb _) (H.ub _) one_ne_zero ⟨1,by simp⟩ row)).elim
    exact w
  have matchEnd := lateEqual s H L degree top (by omega) front L.later orient mid one
  rw [m,mul_one] at matchEnd
  exact ⟨same,one,matchEnd⟩

end Green28R36
