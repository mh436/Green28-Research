import Gap38

noncomputable section
open Polynomial Finset Green28 Green28R34
namespace Green28R38
variable {a : ℝ} {A B : Poly}

theorem forbid_right (c : Fits row04 a A B) {n : ℕ}
    (an : A.coeff n = a) (bn : B.coeff n = 1-a)
    {x y : ℕ} (ax : A.coeff x = a) (py : 0<y) (wy : B.coeff y=1) : x+y≠n := by
  intro eq
  have px : 0<x := by
    by_contra h
    rw [show x=0 by omega,c.a0] at ax
    exact c.lt.ne' ax
  let S : Finset (ℕ × ℕ) := {(x,y),(n,0),(0,n)}
  have sub : S ⊆ antidiagonal n := by
    intro z hz
    simp only [S,mem_insert,mem_singleton] at hz
    rcases hz with rfl|rfl|rfl <;> simp [eq]
  have le := sum_le_sum_of_subset_of_nonneg
    (f:=fun z : ℕ × ℕ => A.coeff z.1 * B.coeff z.2) sub
    (fun z _ _ => mul_nonneg (c.ha z.1) (c.hb z.2))
  have b : (A*B).coeff n ≤ 1 := by rcases c.bits n with h|h <;> simp [h]
  rw [coeff_mul] at b
  have w := le.trans b
  have hn : 0<n := by omega
  simp [S,py.ne',px.ne',hn.ne',c.a0,c.b0,ax,wy,an,bn] at w
  linarith [c.pos]

theorem spacing {p n u v y : ℕ} (c : Fits row04 a A B)
    (gt : p<n) (ap : A.coeff p=a) (bp : B.coeff p=1-a)
    (an : A.coeff n=a) (bn : B.coeff n=1-a)
    (pu : 0<u) (uv : u<v) (vp : v<p) (au : A.coeff u=1) (av : A.coeff v=1)
    (py : 0<y) (gap : n+y<2*p) (wy : B.coeff y=1) : 6≤p := by
  have pv : 0<v := by omega
  have iz (i : ℕ) (pi : 0<i) (ai : A.coeff i=1) :
      i≠y ∧ i+p≠n ∧ i+y≠p ∧ i+y≠n := by
    refine ⟨?_,?_,?_,?_⟩
    · rintro rfl
      linarith [c.ends pi]
    · intro e
      linarith [c.no_extra an bn e pi ai,c.lt]
    · intro e
      exact one_ne_zero (wy.symm.trans (c.no_extra ap bp e pi ai))
    · intro e
      exact one_ne_zero (wy.symm.trans (c.no_extra an bn e pi ai))
  have uh := iz u pu au
  have vh := iz v pv av
  have yu : u+y≠v := fun e => no_unit_pair c py au wy (by rwa [e])
  have ep := forbid_right c an bn ap py wy
  omega

end Green28R38
