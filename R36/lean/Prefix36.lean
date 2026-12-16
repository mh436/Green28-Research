import Endpoint36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36


variable {A B g U V S P : Poly} {h p t d j : ℕ} {φ : Form}

/-- Only a bounded prefix has to avoid large coefficients. -/
def Cut (S : Poly) (h j : ℕ) : Prop :=
  0<j ∧ (∀ i≤j, ¬Large h (S.coeff i)) ∧ S.coeff j≠0 ∧ S.coeff j≠1

theorem readCut (H : Normalized A B) (L : Ends A U V p t)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    (zero : track B (A.coeff p) h φ 0=P^h*S) (cut : Cut S h j)
    (s0 : S.coeff 0=1) (po : P.coeff 0=1)
    (int : ∀ i<p, ∃ z : ℤ, P.coeff i=(z:ℝ)) :
    p≤j ∧ Below (P-1) p := by
  have van (i) (ip : 0<i) (lt : i<p) (b : i≤j) : P.coeff i=0 := by
    induction i using Nat.strong_induction_on with
    | h i ih =>
      by_contra nz
      have gap := oneGap po (p:=i) (fun x hx xi => ih x xi hx (by omega) (by omega))
      have e := (earlyBit H L degree top lt).1
      rw [zero,firstRead s0 gap ip] at e
      exact cut.2.1 i b (heavy (H.hb i) (H.ub i) nz (int i lt) e)
  have bound : p≤j := by
    by_contra! lt
    obtain ⟨e,b⟩ := earlyBit H L degree top lt
    have gap := oneGap po (p:=j) (fun i ip il => van i ip (by omega) il.le)
    rw [zero,firstRead s0 gap cut.1,van j cut.1 lt le_rfl,mul_zero,add_zero] at e
    rw [e] at b
    exact b.elim cut.2.2.1 cut.2.2.2
  exact ⟨bound,oneGap po (fun i ip il => van i ip il (by omega))⟩

/-- Both cuts together bound the actual first positions. The reverse comparison
    and the leading unit of P supply a test even when S is large elsewhere. -/
theorem twoCuts {l : ℕ} (H : Normalized A B) (L : Ends A U V p t)
    (dim : finrank ℚ (coeffSpan A)=2) (degree : finrank ℚ (coeffField A)=h+1)
    (top : Top (A.coeff p) h φ) (eq : B.natDegree=h*(p+t)+d) (low : d<h)
    (F : FactorData A B U V p t h d φ g P S) (orient : t<p)
    (left : Cut S h j) (right : Cut S.reverse h l) :
    p≤j ∧ t≤l ∧ S.coeff p=S.reverse.coeff t ∧
    ((S.coeff t=0 ∧ S.coeff (p+t)≤1-(h:ℝ)) ∨
     (S.coeff t=1 ∧ S.coeff p-S.coeff (p+t)=(h:ℝ))) := by
  have s := F.split
  have R := reverseNorm H
  obtain ⟨Y,W,_,_,N,_,dr,tr⟩ := orientOther s H L dim degree top eq low
  have a : A.reverse.coeff t=A.coeff p := by
    rw [coeff_reverse,revAt_le (L.boundary H).2.2.1,F.same]
  have step : track B.reverse (A.reverse.coeff t) h φ 0=P.reverse^h*S.reverse := by
    rw [a,reverseStart H top,s.zeroRow,reverse_mul_of_domain,reversePower]
  have ro : S.reverse.coeff 0=1 := by rw [coeff_zero_reverse,F.obstruction.mon.leadingCoeff]
  have po : P.reverse.coeff 0=1 := by rw [coeff_zero_reverse,F.monP.leadingCoeff]
  obtain ⟨le,front⟩ := readCut H L degree top s.zeroRow left s.s0 s.p0 (fun i hi=>F.intP _ hi.ne)
  obtain ⟨rt,back⟩ := readCut R N dr tr step right ro po (by
    intro i hi
    rw [coeff_reverse,revAt_le (by rw [s.dp];omega : i≤P.natDegree),s.dp]
    exact F.intP _ (by omega))
  have mid (i) (il : p<i) (ih : i<p+t) : P.coeff i=0 := by
    have u := back (p+t-i) (by omega)
    rw [coeff_sub,coeff_one,if_neg (by omega : p+t-i≠0),sub_zero,coeff_reverse,s.dp,
      revAt_le (by omega : p+t-i≤p+t),show p+t-(p+t-i)=i by omega] at u
    exact u
  refine ⟨le,rt,?_,?_⟩
  · have pair : B.coeff p=B.reverse.coeff t := by
      rw [firstPartner H L degree top,firstPartner R N dr tr,a]
    have read : (track B (A.coeff p) h φ 0).coeff p=
        (track B.reverse (A.reverse.coeff t) h φ 0).coeff t := by
      rw [readTrack,readTrack,pair,a]
    rw [s.zeroRow,step,firstRead s.s0 front L.pos,firstRead ro back L.later,coeff_reverse P,s.dp,
      revAt_le (by omega : t≤p+t),Nat.add_sub_cancel] at read
    exact add_right_cancel read
  have m : P.coeff (p+t)=1 := by rw [←s.dp,F.monP.coeff_natDegree]
  rcases (earlyS s H L degree top front orient).2 with z|z
  · have row := atLate s H L degree top (by omega) front L.later orient mid
    rw [z,m,mul_zero,add_zero,mul_one] at row
    exact Or.inl ⟨z,by linarith only [row,H.ub (p+t)]⟩
  have matchEnd := lateEqual s H L degree top (by omega) front L.later orient mid z
  rw [m,mul_one] at matchEnd
  exact Or.inr ⟨z,matchEnd⟩

end Green28R36
