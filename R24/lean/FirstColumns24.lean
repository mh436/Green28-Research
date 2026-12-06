import LayerCounting24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

theorem first_columns {A B : Poly} {r a m : ℕ} (S : Single A B r) (D : Columns A B r a m)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i) (one : 1≤m)
    (k : ℕ) (kn : k<(minpoly ℤ (A.coeff r)).natDegree) :
    (D.polys 0).eval (k:ℚ)=1 ∧ (D.polys 1).eval (k:ℚ)= -(k:ℚ) := by
  have hi:=factor_integral S.ma S.mb S.bits r
  have b0:=D.reps 0 (Nat.zero_le _) k kn
  simp only [Nat.zero_mul,Nat.add_zero] at b0
  have b1:=D.reps 1 one k kn
  simp only [Nat.one_mul] at b1
  have l:=rep_unique hi kn b0 (first_tower S k)
  have h:=rep_unique hi kn b1 (second_tower S au ap least k)
  have sign : (-1:ℤ)^k≠0:=pow_ne_zero _ (by decide)
  have eq0 : (D.I^k*D.G).coeff 0=1:=mul_left_cancel₀ sign (by simpa using l)
  have eq1 : (D.I^k*D.G).coeff a= -(k:ℤ):=mul_left_cancel₀ sign (by rw [h];ring)
  rw [D.evals,D.evals,zero_mul,one_mul,eq0,eq1];push_cast;exact ⟨rfl,rfl⟩

theorem first_two_good {A B : Poly} {r a m : ℕ} (S : Single A B r) (D : Columns A B r a m)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i) (one : 1≤m) :
    let n:=(minpoly ℤ (A.coeff r)).natDegree
    goodLayers D.polys n 0=Ico 1 n ∧ goodLayers D.polys n 1=Ico 1 n := by
  let n:=(minpoly ℤ (A.coeff r)).natDegree
  have fill (j) (bound : j≤1) : goodLayers D.polys n j=Ico 1 n:=by
    ext k
    rw [good_mem,mem_Ico]
    constructor
    · exact fun h=>h.1
    intro h
    have front:=first_columns S D au ap least one k h.2
    have kp : (0:ℚ)<k:=by exact_mod_cast h.1
    refine ⟨h,?_⟩
    rcases (show j=0 ∨ j=1 by omega) with z|z
    · subst j;rw [front.1];exact ⟨one_ne_zero,fun i lt=>(Nat.not_lt_zero _ lt).elim⟩
    · subst j;rw [front.2];refine ⟨by linarith only [kp],?_⟩
      intro i lt
      rw [show i=0 by omega,front.1];linarith only [kp]
  exact ⟨fill 0 (by decide),fill 1 le_rfl⟩

theorem third_good {A B : Poly} {r a m : ℕ} (S : Single A B r) (D : Columns A B r a m)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i) (two : 2≤m) :
    Ico 3 (minpoly ℤ (A.coeff r)).natDegree ⊆ goodLayers D.polys (minpoly ℤ (A.coeff r)).natDegree 2 := by
  intro k hk
  obtain ⟨kp,kn⟩:=mem_Ico.mp hk
  have h:=first_columns S D au ap least (by omega) k kn
  have greater : (1:ℚ)<(D.polys 2).eval (k:ℚ):=by rw [D.evals];exact_mod_cast D.double two k kp
  have nk : (0:ℚ)≤k:=Nat.cast_nonneg k
  apply good_mem.mpr
  refine ⟨⟨by omega,kn⟩,by linarith only [greater],?_⟩
  intro i il
  rcases (show i=0 ∨ i=1 by omega) with e|e <;> subst i
  · rw [h.1];linarith only [greater]
  · rw [h.2];linarith only [greater,nk]

theorem three_column_spectrum {A B : Poly} {r a : ℕ} (S : Single A B r)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i) (early : 2*a<r) :
    3*(minpoly ℤ (A.coeff r)).natDegree-5≤(weightValues B).card := by
  obtain ⟨D⟩:=columns_exist S au ap least 2 early
  obtain ⟨g0,g1⟩:=first_two_good S D au ap least (by decide)
  have g2:=card_le_card (third_good S D au ap least le_rfl)
  have bound:=count_layers S D
  rw [show 2+1=3 by decide,sum_range_succ,sum_range_succ,sum_range_succ,sum_range_zero,zero_add,g0,g1,Nat.card_Ico] at bound
  rw [Nat.card_Ico] at g2
  have dg:=normalized_degree_ge_four S
  omega

end Green28R24
