import Fifth38

noncomputable section
open Polynomial Finset Green28 Green28R34
namespace Green28R38

variable {a : ℝ} {A B : Poly}
abbrev Four := Trace row04

def twice (b : System34) := b.D + b.D - (b.Q+b.Q) + b.R

theorem lowFour (z : Four) : NN (twice z.b) ∧ (twice z.b).coeff (z.p+z.p)=1 := by
  have tp : z.b.T.coeff z.p = 1 := by rw [z.tail,z.first];rfl
  have vp : z.b.V.coeff z.p = 1 := by rw [z.v,z.first];rfl
  have rp := (transmit z.b.u z.b.r z.quiet z.low).2
  rw [tp,vp,mul_one,z.r] at rp
  have spec (i : ℕ) : 0 ≤ (twice z.b).coeff i ∧
      ((z.L i).r = 1 → (twice z.b).coeff i = 1) := by
    have law : z.L i = origin ∨ z.L i ∈ alphabet row04 := by
      by_cases h : i=0
      · exact .inl (h ▸ z.start)
      · exact .inr (z.legal i (Nat.pos_of_ne_zero h))
    simp only [twice,coeff_add,coeff_sub,z.data,z.q,z.r]
    generalize z.L i = l at law ⊢
    simp only [alphabet,List.mem_cons,List.not_mem_nil,or_false] at law
    rcases law with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide
  exact ⟨fun i => (spec i).1,(spec _).2 rp⟩

theorem twice_formula (z : Four) :
    let b := z.b
    (b.U+b.V)*twice b + b.V*b.Q = (b.U*b.D+b.V*b.R)+(b.U*b.D+b.V*b.R) := by
  have top : z.b.T=z.b.Q+z.b.R := by
    ext i
    rw [coeff_add,z.tail,z.q,z.r,T]
    change _ + 1 * _ = _
    rw [one_mul]
  have rr := z.b.r
  rw [top] at rr
  dsimp only [twice]
  linear_combination rr - 2*z.b.q

theorem one_after (z : Four) (rel : Cubic row04 a) (c : Fits row04 a A B)
    (la : ∀ i, A.coeff i = WeightA a (z.L i))
    (lb : ∀ i, B.coeff i = WeightB a (z.L i))
    (n : ℕ) (vn : z.b.V.coeff n = 1) : (z.b.V*z.b.Q).coeff (n+z.p+z.p) ≤ 1 := by
  have u : NN z.b.U := fun i => (z.bounds (.inl rfl) i).1
  have v : NN z.b.V := fun i => (z.bounds (.inl rfl) i).2.2.1
  obtain ⟨nn,ev⟩ := lowFour z
  have cost := (u.add v).cell nn n (z.p+z.p)
  rw [coeff_add,vn,ev,mul_one,←Nat.add_assoc] at cost
  have f := congrArg (fun P : ZP => P.coeff (n+z.p+z.p)) (twice_formula z)
  simp only [coeff_add] at f
  have := constant_coordinate (e:=false) (.inl ⟨rfl,rfl⟩) rel c z la lb (n+z.p+z.p)
  simp only [coeff_add] at this
  have := u n
  omega

/-- At least one positive slot in the old row is absent after translation. -/
theorem lost_slot (z : Four) {n : ℕ} (two : 2 ≤ (z.b.U*z.b.Q).coeff (n+z.p))
    (one : (z.b.V*z.b.Q).coeff (n+z.p+z.p) ≤ 1) :
    ∃ i j, i+j=n+z.p ∧ z.b.U.coeff i=1 ∧ z.b.Q.coeff j=1 ∧ z.b.V.coeff (i+z.p)=0 := by
  by_contra no
  let E := X^z.p * (z.b.U*z.b.Q)
  have low : 2≤E.coeff (n+z.p+z.p) := by
    simpa only [E,coeff_X_pow_mul] using two
  have le : E.coeff (n+z.p+z.p) ≤ (z.b.V*z.b.Q).coeff (n+z.p+z.p) := by
    dsimp only [E]
    rw [←mul_assoc,coeff_mul,coeff_mul]
    apply sum_le_sum
    rintro ⟨x,y⟩ h
    have eq : x+y=n+z.p+z.p := mem_antidiagonal.mp h
    dsimp only
    have v := (z.bounds (.inl rfl) x).2.2.1
    have q := (z.bounds (.inl rfl) y).2.2.2
    rw [coeff_X_pow_mul']
    split
    · rename_i hi
      obtain ⟨u,u1,_⟩ := z.bounds (.inl rfl) (x-z.p)
      by_cases zero : z.b.Q.coeff y=0
      · rw [zero,mul_zero,mul_zero]
      apply mul_le_mul_of_nonneg_right _ q.1
      by_contra hlt
      exact no ⟨x-z.p,y,by omega,by omega,by omega,by rw [Nat.sub_add_cancel hi];omega⟩
    · exact mul_le_mul_of_nonneg_right v q.1
  omega

end Green28R38
