import AllCubic39

noncomputable section
open Polynomial Finset Green28 Green28R34 Green28R38 Green28R39
namespace Green28R40

def Rep (a x : ℝ) := ∃ w q r : ℤ, x=(w:ℝ)-a*q+a^2*r
variable {a x y : ℝ} {A B : Poly} {k m l : ℤ}

theorem Rep.of_bit (bit : x=0 ∨ x=1) : Rep a x := by
  rcases bit with rfl|rfl
  · exact ⟨0,0,0,by norm_num⟩
  · exact ⟨1,0,0,by norm_num⟩

theorem Rep.add (s : Rep a x) (t : Rep a y) : Rep a (x+y) := by
  obtain ⟨w,q,r,e⟩ := s
  obtain ⟨u,v,h,d⟩ := t
  exact ⟨w+u,q+v,r+h,by rw [e,d];push_cast;ring⟩

theorem Rep.sub (s : Rep a x) (t : Rep a y) : Rep a (x-y) := by
  obtain ⟨w,q,r,e⟩ := s
  obtain ⟨u,v,h,d⟩ := t
  exact ⟨w-u,q-v,r-h,by rw [e,d];push_cast;ring⟩

theorem Rep.sum {ι : Type*} (S : Finset ι) (f : ι → ℝ) (e : ∀ i∈S, Rep a (f i)) :
    Rep a (∑ i∈S, f i) := by
  classical
  induction S using Finset.induction_on with
  | empty => rw [sum_empty];exact Rep.of_bit (.inl rfl)
  | @insert i s out ih =>
    rw [sum_insert out]
    exact (e i (mem_insert_self _ _)).add (ih (fun j h => e j (mem_insert_of_mem h)))

theorem Rep.scale (rel : a^3+k*a^2+m*a+l=0) (left : LeftSet a x) (t : Rep a y) :
    Rep a (x*y) := by
  rcases left with rfl|rfl|e
  · rw [zero_mul];exact Rep.of_bit (.inl rfl)
  · rw [one_mul];exact t
  obtain ⟨w,q,r,d⟩ := t
  refine ⟨-l*r,m*r-w,-q-k*r,?_⟩
  rw [e,d]
  push_cast
  linear_combination (r:ℝ)*rel

theorem normalized_rep (rel : a^3+k*a^2+m*a+l=0) (a0 : A.coeff 0=1)
    (bits : Binary (A*B)) (left : ∀ j, LeftSet a (A.coeff j)) (n : ℕ) :
    Rep a (B.coeff n) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    let T := Finset.antidiagonal n
    let f := fun z : ℕ×ℕ => A.coeff z.1 * B.coeff z.2
    have mem : (0,n)∈T := mem_antidiagonal.mpr (zero_add _)
    have part : Rep a (∑ i∈T.erase (0,n), f i) := by
      apply Rep.sum
      rintro ⟨i,j⟩ h
      obtain ⟨ne,t⟩ := mem_erase.mp h
      have eq : i+j=n := mem_antidiagonal.mp t
      have lt : j<n := by
        by_contra bad
        exact ne (Prod.ext (by dsimp;omega) (by dsimp;omega))
      exact Rep.scale rel (left i) (ih j lt)
    have full : Rep a (∑ i∈T, f i) := by
      have b := bits n
      rw [coeff_mul] at b
      exact Rep.of_bit b
    have z := full.sub part
    rw [←sum_erase_add T f mem,add_sub_cancel_left] at z
    simpa only [f,a0,one_mul] using z

theorem automatic_rep (rel : a^3+k*a^2+m*a+l=0)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ j, LeftSet a (A.coeff j)) (n : ℕ) :
    Rep a (B.coeff n) := by
  let x := A.natTrailingDegree
  let y := B.natTrailingDegree
  let P := down A x
  let S := down B y
  have bs : Binary (P*S) := shiftedProduct bits
  have hp : Nonneg P := fun j => by simp only [P,coeff_down]; exact ha _
  have hs : Nonneg S := fun j => by simp only [S,coeff_down]; exact hb _
  have swap : Binary (B*A) := by rwa [mul_comm]
  have h0 : P.coeff 0 ≠ 0 := by
    simpa only [P,x,coeff_down,Nat.zero_add] using coeff_natTrailingDegree_ne_zero.mpr ma.ne_zero
  have g0 : S.coeff 0 ≠ 0 := by
    simpa only [S,y,coeff_down,Nat.zero_add] using coeff_natTrailingDegree_ne_zero.mpr mb.ne_zero
  have r0 := bs 0
  rw [mul_coeff_zero] at r0
  have up : P.coeff 0 ≤ 1 := by simp only [P,coeff_down]; exact coeff_bound A B mb ha hb bits _
  have us : S.coeff 0 ≤ 1 := by simp only [S,coeff_down]; exact coeff_bound B A ma hb ha swap _
  have p0 := (one_pair (hp 0) (hs 0) up us (r0.resolve_left (mul_ne_zero h0 g0))).1
  by_cases hn : y≤n
  · have h := normalized_rep rel p0 bs (fun j => by simp only [P,coeff_down];exact left _) (n-y)
    simpa only [S,coeff_down,Nat.sub_add_cancel hn] using h
  exact Rep.of_bit (.inl (coeff_eq_zero_of_lt_natTrailingDegree (not_le.mp hn)))

end Green28R40
