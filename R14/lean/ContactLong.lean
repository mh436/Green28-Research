import FourSections

noncomputable section
open Polynomial Green28 Green28R03 Green28R04
namespace Green28R14
variable {A B : Poly} {g p q r s t v : Nat}

theorem Layout.tails (e : Layout A B g p q r s t v) :
    ((down A (3*g+5)).natDegree=p ∧ (down A (3*g+5)).Monic) ∧
    ((down B v).natDegree=r ∧ (down B v).Monic) := by
  have da := e.frame.da
  have loc := e.positions
  have a := suffix_degree_monic A e.frame.ma (3*g+5) (by omega)
  have b := suffix_degree_monic B e.frame.mb v (by omega)
  exact ⟨⟨a.1.trans (by omega),a.2⟩,⟨b.1.trans (by omega),b.2⟩⟩

theorem Layout.close_from_short (e : Layout A B g p q r s t v)
    (low : Binary (pref B q)) (high : Binary (down B v)) : Binary A ∧ Binary B := by
  have pos := e.positions
  have sz := e.sizes
  have db := e.frame.db
  have gap : (pref B q).natDegree<v := lt_of_le_of_lt (prefix_deg _ _) (by omega)
  have bb : Binary B := e.short_split.symm ▸ (separated_bits _ _ _ gap).2 ⟨low,high⟩
  exact ⟨binary_cofactor A B e.frame.mb bb e.frame.ha e.frame.hb e.frame.bf,bb⟩

/-- The long-factor contact (p,r)=(5,0). All four sections are complete
binary polynomials, including the shifted piece starting on the window edge. -/
theorem long_contact (e : Layout A B g 5 q 0 s t v) : Binary A ∧ Binary B := by
  let P := pref A 5
  let E := pref B q
  let U := middle A t s
  let L := 3*g+5
  let D := down A L
  let h := g-5
  have loc := e.positions
  have sz := e.sizes
  have db := e.frame.db
  have ta := e.tails
  have hd : D.natDegree=5 := ta.1.1
  have unit : (down B v).coeff 0=1 := by
    simpa only [ta.2.1] using ta.2.2.coeff_natDegree
  have one : down B v=1 := by rw [zero_degree_constant _ ta.2.1,unit,C_1]
  have eq : A*B=P*E+X^t*(U*E+X^h*P)+X^L*(D*E+U)+X^(L+v)*D := by
    calc
      A*B = (P+X^t*U+X^L*D)*(E+X^v) := congrArg₂ (·*·) e.long_split (by simpa only [one,mul_one] using e.short_split)
      _ = _ := expand_long P U D E _ _ _ _ (by dsimp [h]; omega) (by dsimp [L]; omega)
  have up : P.natDegree≤5 := prefix_deg _ _
  have ue : E.natDegree≤q := prefix_deg _ _
  have uu : U.natDegree≤s-t := middle_bound _ _ _
  have jbound : (U*E+X^h*P).natDegree≤g := by
    apply (natDegree_add_le _ _).trans (max_le _ _)
    · apply natDegree_mul_le.trans
      omega
    · apply (shift_bound _ _).trans
      dsimp [h]
      omega
  obtain ⟨bi,bj,bk,bt⟩ := four_sections _ _ _ _ _ _ _ _ eq e.frame.bf
    (lt_of_le_of_lt natDegree_mul_le (by omega)) (by dsimp [L]; omega)
    (lt_of_le_of_lt (natDegree_add_le _ _) (max_lt (lt_of_le_of_lt natDegree_mul_le (by omega)) (by omega)))
  have u0 : U.coeff 0≠0 := by
    simpa only [U,middle_coeff,Nat.zero_add,if_pos loc.2.2.2] using e.middle_nz
  have recover := recover_long P U D E h (by dsimp [h]; omega)
    (cut_nn _ _ e.frame.ha) (coeff_down_nn _ _ (cut_nn _ _ e.frame.ha))
    (coeff_down_nn _ _ e.frame.ha) (cut_nn _ _ e.frame.hb)
    (by simp [P,pref,e.frame.a0]) (by simp [E,pref,e.frame.b0]) u0 bi bj bk bt
  apply e.close_from_short recover.2.1
  rw [one]
  intro n
  by_cases h0 : n=0
  · exact Or.inr (by simp [h0])
  · exact Or.inl (coeff_eq_zero_of_natDegree_lt (by rw [natDegree_one]; omega))

end Green28R14
