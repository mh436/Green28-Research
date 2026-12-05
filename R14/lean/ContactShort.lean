import ContactLong

noncomputable section
open Polynomial Green28 Green28R03 Green28R04
namespace Green28R14
variable {A B : Poly} {g p r s t v : Nat}

theorem constant_mul_bound (α : ℝ) (P : Poly) : (C α*P).natDegree≤P.natDegree := by
  simpa only [natDegree_C,zero_add] using (natDegree_mul_le (p:=C α) (q:=P))

/-- An occupied short inner edge at q=5, p+r=g recovers both complete factors
without invoking either window. The middle coefficient is then a unit. -/
theorem short_occupied_contact (e : Layout A B g p 5 r s t v) (edge : p+r=g)
    (occupied : B.coeff v≠0) : A.coeff t=1 ∧ Binary A ∧ Binary B := by
  let P := pref A p
  let E := pref B 5
  let L := 3*g+5
  let D := down A L
  let H := down B v
  let h := g-5
  let α := A.coeff t
  have loc := e.positions
  have sz := e.sizes
  have db := e.frame.db
  have ta := e.tails
  have hd : D.natDegree=p := ta.1.1
  have hh : H.natDegree=r := ta.2.1
  have uc : middle A t s=C α := by
    have bound := middle_bound A t s
    have d : (middle A t s).natDegree=0 := by omega
    rw [zero_degree_constant _ d,middle_coeff, Nat.zero_add,if_pos loc.2.2.2]
  have eq : A*B=P*E+X^v*(P*H+X^h*(C α*E))+X^L*(D*E+C α*H)+X^(L+v)*(D*H) := by
    calc
      A*B = (P+X^t*C α+X^L*D)*(E+X^v*H) := congrArg₂ (·*·) (by simpa only [uc] using e.long_split) e.short_split
      _ = _ := expand_short P D E H α _ _ _ _ (by dsimp [h]; omega) (by dsimp [L]; omega)
  have up : P.natDegree≤p := prefix_deg _ _
  have ue : E.natDegree≤5 := prefix_deg _ _
  have jlim : (P*H+X^h*(C α*E)).natDegree≤g := by
    apply (natDegree_add_le _ _).trans (max_le _ _)
    · apply natDegree_mul_le.trans
      omega
    · apply (shift_bound _ _).trans
      have := constant_mul_bound α E
      dsimp [h]
      omega
  obtain ⟨bi,bj,bk,bt⟩ := four_sections _ _ _ _ _ _ _ _ eq e.frame.bf
    (lt_of_le_of_lt natDegree_mul_le (by omega)) (by dsimp [L]; omega)
    (lt_of_le_of_lt (natDegree_add_le _ _) (max_lt (lt_of_le_of_lt natDegree_mul_le (by omega))
      (lt_of_le_of_lt (constant_mul_bound α H) (by omega))))
  have positive : 0<α := lt_of_le_of_ne (e.frame.ha _) (Ne.symm e.middle_nz)
  have recover := recover_short P D E H α h (by dsimp [h]; omega) positive
    (cut_nn _ _ e.frame.ha) (coeff_down_nn _ _ e.frame.ha) (cut_nn _ _ e.frame.hb) (coeff_down_nn _ _ e.frame.hb)
    (coeff_down_upper _ _ e.frame.ua) (coeff_down_upper _ _ e.frame.ub) ta.1.2.ne_zero
    (by simp [P,pref,e.frame.a0]) (by simp [E,pref,e.frame.b0]) (by simpa only [H,coeff_down,Nat.zero_add] using occupied)
    bi bj bk bt
  exact ⟨recover.1,e.close_from_short recover.2.2.2.2 recover.2.2.1⟩

/-- If the short inner edge is empty, the inclusive original window equals
the low product. Its fairness certifies the forward short prefix. -/
theorem short_empty_contact (e : Layout A B g p 5 r s t v) (edge : p+r=g)
    (empty : B.coeff v=0) (front : Fair (cut (A*B) (·≤g+5))) : Binary (pref B 5) := by
  have pos := e.positions
  have sizes := e.sizes
  have db := e.frame.db
  exact fair_read e.frame (e.pure (g+5) (by omega) (by omega) (Or.inr ⟨by omega,empty⟩)) front

end Green28R14
