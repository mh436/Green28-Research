import RealEncoding

noncomputable section
open Polynomial Green28 Green28R03 Green28R06

namespace Green28R16

/-- Two occupied diagonals with exactly the indicated weights cannot both have mass one. -/
theorem two_class_contradiction {x y u v : ℝ} (hx : 0<x) (hy : 0<y)
    (hu : u<1) (hv : v<1) (first : x+y=1) (second : x*v+u*y=1) : False := by
  have h₁ := mul_lt_mul_of_pos_left hv hx
  have h₂ := mul_lt_mul_of_pos_right hu hy
  linarith

/-- Read a full two-cell convolution class, at its original exponent. -/
theorem coeff_two_cells (A B : Poly) (n i j k l : ℕ) (ij : i+j=n) (kl : k+l=n) (ik : i≠k)
    (only : ∀ a b, a+b=n → A.coeff a≠0 → B.coeff b≠0 → a=i ∨ a=k) :
    (A*B).coeff n=A.coeff i*B.coeff j+A.coeff k*B.coeff l := by
  classical
  let S := Finset.antidiagonal n
  let cell := fun t : ℕ × ℕ => A.coeff t.1 * B.coeff t.2
  have h₁ : (i,j)∈S := Finset.mem_antidiagonal.mpr ij
  have h₂ : (k,l)∈S.erase (i,j) := Finset.mem_erase.mpr
    ⟨fun e => ik (congrArg Prod.fst e.symm),Finset.mem_antidiagonal.mpr kl⟩
  have gone : ∑ z ∈ (S.erase (i,j)).erase (k,l), cell z=0 := by
    apply Finset.sum_eq_zero
    rintro ⟨a,b⟩ h
    obtain ⟨hk,h⟩ := Finset.mem_erase.mp h
    obtain ⟨hi,h⟩ := Finset.mem_erase.mp h
    have sum := Finset.mem_antidiagonal.mp h
    by_cases az : A.coeff a=0
    · simp [cell,az]
    by_cases bz : B.coeff b=0
    · simp [cell,bz]
    rcases only a b sum az bz with e|e
    · exact (hi (Prod.ext e (by change b=j; omega))).elim
    · exact (hk (Prod.ext e (by change b=l; omega))).elim
  have h := Finset.sum_erase_add S cell h₁
  have h' := Finset.sum_erase_add (S.erase (i,j)) cell h₂
  rw [gone,zero_add] at h'
  rw [←h'] at h
  rw [coeff_mul]
  exact h.symm.trans (add_comm _ _)

/-- A real two-class exclusion. Indices may be any natural numbers. -/
theorem two_actual_classes {A B : Poly} (c : Normalized A B)
    (i j r s u v : Nat)
    (ai : 0<A.coeff i) (bj : 0<B.coeff j) (au : A.coeff u<1) (bv : B.coeff v<1)
    (a1 : A.coeff r=1) (b1 : B.coeff s=1) (neq₁ : i≠r) (neq₂ : i≠u)
    (h₁ : r+j=i+s) (h₂ : u+j=i+v)
    (first : ∀ a b, a+b=i+s → A.coeff a≠0 → B.coeff b≠0 → a=i ∨ a=r)
    (second : ∀ a b, a+b=i+v → A.coeff a≠0 → B.coeff b≠0 → a=i ∨ a=u)
    (vp : B.coeff v≠0) : False := by
  have lo := coeff_two_cells A B _ i s r j rfl h₁ neq₁ first
  have hi := coeff_two_cells A B _ i v u j rfl h₂ neq₂ second
  have bLo := (c.bits (i+s)).resolve_left (nonzero_sum A B c.ha c.hb (ne_of_gt ai) (b1 ▸ one_ne_zero))
  have bHi := (c.bits (i+v)).resolve_left (nonzero_sum A B c.ha c.hb (ne_of_gt ai) vp)
  rw [a1,b1,one_mul,mul_one] at lo
  exact two_class_contradiction ai bj au bv (lo.symm.trans bLo) (hi.symm.trans bHi)

end Green28R16
