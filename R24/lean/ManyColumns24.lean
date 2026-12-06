import FirstColumns24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

theorem loss_sum (m : ℕ) : 3*(∑j∈range (m+1), j*(j+1))=m*(m+1)*(m+2) := by
  induction m with
  | zero => decide
  | succ m ih =>
    rw [sum_range_succ,Nat.mul_add,ih]
    ring

theorem rank_layers {p : ℕ → ℚ[X]} (deg : ∀i,(p i).natDegree=i) (nz : ∀i,p i≠0)
    (n m : ℕ) : (m+1)*(n-1) ≤ (∑j∈range (m+1),(goodLayers p n j).card) +
        ∑j∈range (m+1),j*(j+1) := by
  have h:=Finset.sum_le_sum (s:=range (m+1)) (fun j _=>loss_bound deg nz n j)
  simpa [sum_add_distrib] using h

theorem rank_layers_extra {A B : Poly} {r a m : ℕ} (S : Single A B r) (D : Columns A B r a m)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i) (two : 2≤m) :
    let n:=(minpoly ℤ (A.coeff r)).natDegree
    6+(m+1)*(n-1) ≤ (∑j∈range (m+1),(goodLayers D.polys n j).card) + ∑j∈range (m+1),j*(j+1) := by
  let n:=(minpoly ℤ (A.coeff r)).natDegree
  let g:=fun j=>(goodLayers D.polys n j).card
  have dg : 4≤n:=normalized_degree_ge_four S
  have nz (j:ℕ) : D.polys j≠0:=by
    intro z
    have coef:=D.top j
    rw [z,coeff_zero] at coef
    exact (div_ne_zero (pow_ne_zero _ (by decide)) (by exact_mod_cast Nat.factorial_ne_zero j)) coef.symm
  obtain ⟨f0,f1⟩:=first_two_good S D au ap least (by omega)
  have f2:=card_le_card (third_good S D au ap least two)
  have z : g 0=n-1:=by dsimp [g,n];rw [f0,Nat.card_Ico]
  have o : g 1=n-1:=by dsimp [g,n];rw [f1,Nat.card_Ico]
  change (Ico 3 n).card≤g 2 at f2
  rw [Nat.card_Ico] at f2
  have rec (M:ℕ) : 2≤M → 6+(M+1)*(n-1)≤ (∑j∈range (M+1),g j)+∑j∈range (M+1),j*(j+1):=by
    induction M with
    | zero => omega
    | succ M ih =>
      intro bound
      by_cases low : M=1
      · subst M
        simp only [sum_range_succ,sum_range_zero,zero_add,MulZeroClass.zero_mul,Nat.reduceAdd,Nat.reduceMul,z,o]
        omega
      have prev:=ih (by omega)
      have next:=loss_bound D.degree_eq nz n (M+1)
      change n-1≤g (M+1)+(M+1)*(M+1+1) at next
      rw [sum_range_succ (n:=M+1) (f:=g),sum_range_succ (n:=M+1) (f:=fun j=>j*(j+1)),Nat.succ_mul]
      omega
  exact rec m two

/-- The argument uses real factors and a finite inverse cut strictly above every actual read. -/
theorem multiple_column_spectrum {A B : Poly} {r a : ℕ} (S : Single A B r)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (m : ℕ) (early : m*a<r) :
    (m+1)*((minpoly ℤ (A.coeff r)).natDegree-1) + (if 2≤m then 6 else 0) -
      m*(m+1)*(m+2)/3 ≤ (weightValues B).card := by
  obtain ⟨D⟩:=columns_exist S au ap least m early
  have total:=count_layers S D
  have loss:=loss_sum m
  split
  · next two =>
    have e:=rank_layers_extra S D au ap least two
    dsimp only at e
    omega
  · have nz (j:ℕ) : D.polys j≠0:=by
      intro z
      have coef:=D.top j
      rw [z,coeff_zero] at coef
      exact (div_ne_zero (pow_ne_zero _ (by decide)) (by exact_mod_cast Nat.factorial_ne_zero j)) coef.symm
    have e:=rank_layers D.degree_eq nz (minpoly ℤ (A.coeff r)).natDegree m
    omega

end Green28R24
