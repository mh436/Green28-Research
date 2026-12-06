import SevenResults22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R23

theorem seven_table {A B : Poly} {t a x : ℕ} {c : ℤ} (S : Single A B t)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (negative : c< -1) (extra : Rep (A.coeff t) 3 c (B.coeff x)) (count : (weightValues B).card=7)
    {k i : ℕ} {L : ℤ} (kp : 0<k) (bound : k<(minpoly ℤ (A.coeff t)).natDegree)
    (nz : L≠0) (rep : Rep (A.coeff t) k L (B.coeff i)) : ∃ j:Fin 7,(k,L)=sevenTag c j := by
  classical
  let u:=A.coeff t
  let loc (i:Fin 7):=sevenIndex t a x i
  let tag (i:Fin 7):=sevenTag c i
  have hi:=factor_integral S.ma S.mb S.bits t
  have dg:=normalized_degree_ge_four S
  have reps (i:Fin 7) : Rep u (tag i).1 (tag i).2 (B.coeff (loc i)):=by
    fin_cases i
    · exact first_tower S 1
    · exact second_tower S au ap least 1
    · exact first_tower S 2
    · exact second_tower S au ap least 2
    · exact first_tower S 3
    · exact second_tower S au ap least 3
    · exact extra
  have tags (i:Fin 7) : 0<(tag i).1 ∧ (tag i).1<(minpoly ℤ u).natDegree ∧ (tag i).2≠0:=by
    change 4≤(minpoly ℤ u).natDegree at dg
    fin_cases i <;> norm_num [tag,sevenTag] <;> omega
  let val (i:Fin 7) : ↥(weightValues B):=⟨B.coeff (loc i),mem_image_of_mem _
    (fractional_rep S (tags i).1 (tags i).2.1 (tags i).2.2 (reps i))⟩
  have inj : Function.Injective val:=by
    intro i j e
    have eq : B.coeff (loc i)=B.coeff (loc j):=congrArg Subtype.val e
    have r:=reps i
    rw [eq] at r
    exact seven_labels negative (degrees_and_leads hi (tags i).2.1 (tags j).2.1 (tags i).2.2 (tags j).2.2 r (reps j))
  have onto:=(Fintype.bijective_iff_injective_and_card val).mpr ⟨inj,by simp [count]⟩
  have bi : B.coeff i∈weightValues B:=mem_image_of_mem _ (fractional_rep S kp bound nz rep)
  obtain ⟨j,hj⟩:=onto.2 ⟨B.coeff i,bi⟩
  have eq : B.coeff (loc j)=B.coeff i:=congrArg Subtype.val hj
  have r:=reps j
  rw [eq] at r
  exact ⟨j,degrees_and_leads hi bound (tags j).2.1 nz (tags j).2.2 rep r⟩

theorem square_table {K : ℤ} {L : ℤ} (hit : L≠0 → ∃ j:Fin 7,(2,L)=sevenTag (-K) j) :
    L=0 ∨ L=1 ∨ L= -2 := by
  by_cases z : L=0
  · exact Or.inl z
  obtain ⟨i,eq⟩:=hit z
  fin_cases i <;> norm_num [sevenTag] at eq <;> omega

theorem cubic_table {K : ℤ} {L : ℤ} (hit : L≠0 → ∃ j:Fin 7,(3,-L)=sevenTag (-K) j) :
    L=0 ∨ L=1 ∨ L= -3 ∨ L=K := by
  by_cases z : L=0
  · exact Or.inl z
  obtain ⟨i,eq⟩:=hit z
  fin_cases i <;> norm_num [sevenTag] at eq <;> omega

end Green28R23
