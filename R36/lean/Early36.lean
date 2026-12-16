import Main36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {A B g U V S P : Poly} {h p t d j : ℕ} {φ : Form}

theorem firstPartner (H : Normalized A B) (L : Ends A U V p t)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ) :
    B.coeff p=1-A.coeff p := by
  have ap := mem_support_iff.mp (mem_filter.mp (L.boundary H).2.2.2.1).1
  have pos := L.pos
  have b0 : B.coeff 0≠0 := by rw [H.b0];exact one_ne_zero
  have eq := coeff_two_cells A B p p 0 0 p (by omega) (by omega) pos.ne' (by
    intro i j ij ai bj
    by_contra! diff
    have u := ((L.flag i).mp (L.early _ (by omega))).resolve_left ai
    have w := (earlyBit H L degree top (j:=j) (by omega)).2.resolve_left bj
    have hit := unit_pair_unique A B H.ha H.hb H.bits i j p 0 u w ap b0 (by omega)
    omega)
  have one := (H.bits p).resolve_left (nonzero_sum A B H.ha H.hb ap b0)
  rw [one,H.b0,H.a0,mul_one,one_mul] at eq
  linarith

def Mild (S : Poly) (h : ℕ) : Prop := ∀ i, ¬Large h (S.coeff i)

theorem Mild.reverse (ok : Mild S h) : Mild S.reverse h := by
  intro i
  rw [coeff_reverse]
  exact ok _

theorem mildGap (H : Normalized A B) (L : Ends A U V p t)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    (zero : track B (A.coeff p) h φ 0=P^h*S) (ok : Mild S h)
    (s0 : S.coeff 0=1) (one : P.coeff 0=1)
    (int : ∀ i<p, ∃ z : ℤ, P.coeff i=(z:ℝ)) : Below (P-1) p := by
  apply oneGap one
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro ip lt
    by_contra nz
    have gap := oneGap one (p:=i) (fun x hx xi => ih x xi hx (by omega))
    have e := (earlyBit H L degree top lt).1
    rw [zero,firstRead s0 gap ip] at e
    exact ok i (heavy (H.hb i) (H.ub i) nz (int i lt) e)

theorem reversePower (P : Poly) (h : ℕ) : (P^h).reverse=P.reverse^h := by
  induction h with
  | zero => rw [pow_zero,pow_zero,←map_one (C : ℝ →+* Poly),reverse_C]
  | succ h ih => rw [pow_succ,pow_succ,reverse_mul_of_domain,ih]

theorem reverseStart (H : Normalized A B) {a : ℝ} (top : Top a h φ) :
    track B.reverse a h φ 0=(track B a h φ 0).reverse := by
  obtain ⟨_,de,_⟩ := projected_origin H top
  ext i
  rw [readTrack,coeff_reverse,coeff_reverse,de,readTrack]

end Green28R36
