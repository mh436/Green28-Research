import Split36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {g P S U V A B : Poly} {p t h d k : ℕ} {φ : Form}

/-- Reconstruct the identity map on each initial segment of the power basis. -/
theorem fit (top : Top (A.coeff p) h φ)
    (div : ∀ k≤h, S ∣ track B (A.coeff p) h φ k) (small : k≤h+1) :
    ∃ f : ℝ →ₗ[ℚ] ℝ, S ∣ remap B f (map_zero f) ∧
      ∀ i<k, f (A.coeff p^i)=A.coeff p^i := by
  induction k with
  | zero =>
    refine ⟨0,?_,fun i hi => (Nat.not_lt_zero i hi).elim⟩
    have e : remap B (0 : ℝ →ₗ[ℚ] ℝ) (map_zero _) = 0 := by ext i;rw [read_remap];simp
    rw [e]
    exact dvd_zero _
  | succ k ih =>
    obtain ⟨f,sd,ok⟩ := ih (by omega)
    let a := A.coeff p
    let u : ℝ →ₗ[ℚ] ℝ := (Algebra.linearMap ℚ ℝ).comp (φ.comp (LinearMap.mulLeft ℚ (a^(h-k))))
    let c := a^k-f (a^k)
    let F := f+c • u
    have val (x : ℝ) : F x=f x+c*(φ (a^(h-k)*x):ℝ) := rfl
    refine ⟨F,?_,?_⟩
    · have e : remap B F (map_zero F) =
          remap B f (map_zero f) + C c*track B a h φ k := by
        ext i
        rw [read_remap,val,coeff_add,read_remap,coeff_C_mul]
        rfl
      rw [e]
      exact dvd_add sd (dvd_mul_of_dvd_right (div k (by omega)) _)
    intro i hi
    change F (a^i) = a^i
    rw [val,←pow_add]
    change Top a h φ at top
    rcases (Nat.le_of_lt_succ hi).eq_or_lt with e|l
    · rw [e,Nat.sub_add_cancel (by omega : k≤h),top.last,Rat.cast_one,mul_one]
      dsimp only [c];ring
    rw [top.pre _ (by omega),Rat.cast_zero,mul_zero,add_zero]
    exact ok _ l

theorem recapture (H : Normalized A B) (L : Ends A U V p t)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    (div : ∀ k≤h, S ∣ track B (A.coeff p) h φ k) : S ∣ B := by
  obtain ⟨f,sd,ok⟩ := fit top div (k:=h+1) le_rfl
  have eq : remap B f (map_zero f)=B := by
    ext i
    rw [read_remap]
    have mem : B.coeff i∈powers (A.coeff p) (h+1) := by
      rw [powersFull H L.toLine degree,common_field H.ma H.mb H.bits]
      exact coeff_in_field _ _
    refine Submodule.span_induction (p:=fun x => f x=x) mem ?_ (map_zero _) ?_ ?_
    · intro y hy
      obtain ⟨j,hj,rfl⟩ := mem_image.mp hy
      exact ok j (mem_range.mp hj)
    · intro x y hx hy;rw [map_add,hx,hy]
    intro r x hx;rw [map_smul,hx]
  rwa [eq] at sd

theorem Split.factorB (s : Split A B U V p t h d φ g P S)
    (H : Normalized A B) (L : Ends A U V p t)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ) : S ∣ B := by
  apply recapture H L degree top
  intro k hk
  rw [s.rows k hk]
  exact dvd_mul_left _ _

end Green28R36
