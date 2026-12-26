import Start104
noncomputable section
open Polynomial Finset G103.Poly
namespace G104

def Low {R : Type} [CommRing R] (i : ℕ) (P : R[X]) : Prop := ∀ j, j<i → P.coeff j=0

section
variable {R : Type} [CommRing R] {P Q : R[X]} {i j : ℕ}

theorem Low.mono (h : Low i P) (e : j≤i) : Low j P := fun k hk => h k (hk.trans_le e)
theorem Low.plus (h : Low i P) (e : Low i Q) : Low i (P+Q) := by
  intro k hk
  rw [coeff_add,h k hk,e k hk,add_zero]
theorem Low.minus (h : Low i P) (e : Low i Q) : Low i (P-Q) := by
  intro k hk
  rw [coeff_sub,h k hk,e k hk,sub_zero]
theorem Low.prod (h : Low i P) (e : Low j Q) : Low (i+j) (P*Q) := by
  intro k hk
  rw [coeff_mul]
  apply sum_eq_zero
  rintro ⟨x,y⟩ hxy
  have z : x+y=k := mem_antidiagonal.mp hxy
  by_cases hx : x<i
  · exact mul_eq_zero_of_left (h x hx) _
  exact mul_eq_zero_of_right _ (e y (by omega))

theorem Low.right (h : Low i P) (Q : R[X]) : Low i (P*Q) :=
  h.prod (show Low 0 Q from fun k hk => by omega)
theorem Low.left (h : Low i P) (Q : R[X]) : Low i (Q*P) := by rw [mul_comm];exact h.right Q

theorem Low.leading (h : Low i P) (e : Low j Q) :
    (P*Q).coeff (i+j)=P.coeff i * Q.coeff j := by
  rw [coeff_mul,Finset.sum_eq_single (i,j)]
  · rintro ⟨x,y⟩ hxy ne
    have z : x+y=i+j := mem_antidiagonal.mp hxy
    have ne' : x≠i ∨ y≠j := by
      by_contra! t
      exact ne (Prod.ext t.1 t.2)
    by_cases hx : x<i
    · exact mul_eq_zero_of_left (h x hx) _
    exact mul_eq_zero_of_right _ (e y (by omega))
  · simp
theorem Low.head (h : Low i P) (Q : R[X]) : (P*Q).coeff i=P.coeff i*Q.coeff 0 :=
  h.leading (show Low 0 Q from fun k hk => by omega)

theorem Low.strip (h : Low i (P*Q)) (e : Q.coeff 0=1) : Low i P := by
  intro j
  induction j using Nat.strong_induction_on with
  | h j ih =>
    intro lt
    have t : Low j P := fun k hk => ih k hk (hk.trans lt)
    have hh := h j lt
    rw [t.head,e,mul_one] at hh
    exact hh

theorem Low.ext (h : Low i P) (e : P.coeff i=0) : Low (i+1) P := by
  intro k hk
  rcases eq_or_lt_of_le (Nat.le_of_lt_succ hk) with rfl|f
  · exact e
  exact h _ f

theorem Low.mul_zero (h : Low i P) (e : ∀ k, i≤k → k≤j → P.coeff k≠0 → Q.coeff (j-k)=0) :
    (P*Q).coeff j = 0 := by
  rw [coeff_mul]
  apply sum_eq_zero
  rintro ⟨x,y⟩ hxy
  have z : x+y=j := mem_antidiagonal.mp hxy
  by_cases p : P.coeff x=0
  · exact mul_eq_zero_of_left p _
  exact mul_eq_zero_of_right _ (show Q.coeff y=0 by
    rw [show y=j-x by omega]
    exact e x (le_of_not_gt fun l => p (h _ l)) (by omega) p)
end
theorem low_lift {i : ℕ} {U : ZP} (h : Low i U) : Low i (liftR U) := by
  intro k hk
  rw [lift_coeff,h k hk,Int.cast_zero]
end G104
