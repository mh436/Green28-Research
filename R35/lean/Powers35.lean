import Ends35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

def powers (a : ℝ) (d : ℕ) : Space :=
  Submodule.span ℚ (↑((range d).image fun i => a^i) : Set ℝ)

theorem inPowers {a : ℝ} {i d : ℕ} (hi : i<d) : a^i ∈ powers a d :=
  Submodule.subset_span (mem_image.mpr ⟨i,mem_range.mpr hi,rfl⟩)

variable {A B U V : Poly} {p h : ℕ}

theorem nextPower (H : Normalized A B) (L : Line A U V p)
    (lt : h < finrank ℚ (coeffField A)) :
    A.coeff p ^ h ∉ powers (A.coeff p) h := by
  let a := A.coeff p
  let W := powers a h
  intro dep
  have one : (1:ℝ)∈W := by
    by_cases z : h = 0
    · simpa [W,a,z] using dep
    simpa only [pow_zero] using inPowers (a:=a) (show 0<h by omega)
  have step (y : ℝ) (hy : y∈W) : a*y∈W := by
    refine Submodule.span_induction (p:=fun z => a*z∈W) hy ?_ ?_ ?_ ?_
    · intro z hz
      obtain ⟨i,hi,rfl⟩ := mem_image.mp hz
      have ih := mem_range.mp hi
      rw [←pow_succ']
      rcases (Nat.succ_le_of_lt ih).eq_or_lt with e|hh
      · rw [show i+1=h from e]; exact dep
      exact inPowers hh
    · simp
    · intro x z hx hz; rw [mul_add]; exact W.add_mem hx hz
    intro r x hx; rw [mul_smul_comm]; exact W.smul_mem r hx
  have sub : coeffSpan A*W ≤ W := by
    apply Submodule.mul_le.mpr
    intro x hx y hy
    refine Submodule.span_induction (p:=fun z => z*y∈W) hx ?_ ?_ ?_ ?_
    · rintro _ ⟨i,rfl⟩
      obtain ⟨r,s,_,_,e⟩ := L.split i
      rw [e,add_mul,smul_mul_assoc,one_mul,smul_mul_assoc]
      exact W.add_mem (W.smul_mem r hy) (W.smul_mem s (step y hy))
    · simp
    · intro z w hz hw; rw [add_mul]; exact W.add_mem hz hw
    intro r z hz; rw [smul_mul_assoc]; exact W.smul_mem r hz
  have le := field_le_stable H.ma H.mb H.bits one sub
  have bd : finrank ℚ (asSpace (coeffField A)) ≤ h :=
    (rank_le_card (S:=(range h).image fun i => a^i) le).trans
      (card_image_le.trans (card_range h).le)
  exact lt.not_le bd

structure Top (a : ℝ) (h : ℕ) (φ : ℝ →ₗ[ℚ] ℚ) : Prop where
  last : φ (a^h) = 1
  pre : ∀ i<h, φ (a^i) = 0

theorem makeTop (H : Normalized A B) (L : Line A U V p)
    (dim : finrank ℚ (coeffField A) = h+1) :
    ∃ φ, Top (A.coeff p) h φ := by
  obtain ⟨φ,last,pre⟩ := coordinate (nextPower H L (h:=h) (by omega))
  exact ⟨φ,last,fun i hi => pre _ (inPowers hi)⟩

theorem powersFull (H : Normalized A B) (L : Line A U V p)
    (dim : finrank ℚ (coeffField A) = h+1) :
    powers (A.coeff p) (h+1) = asSpace (coeffField A) := by
  classical
  let a := A.coeff p
  have sub (j : ℕ) : powers a j ≤ asSpace (coeffField A) := by
    apply Submodule.span_le.mpr
    intro z hz
    obtain ⟨i,_,rfl⟩ := mem_image.mp hz
    exact (coeffField A).pow_mem (coeff_in_field A p) i
  letI : FiniteDimensional ℚ (asSpace (coeffField A)) := finite_field H.ma H.mb H.bits
  have big (j : ℕ) (small : j ≤ h+1) : j ≤ finrank ℚ (powers a j) := by
    induction j with
    | zero => exact Nat.zero_le _
    | succ j ih =>
      have less : powers a j < powers a (j+1) := by
        refine lt_of_le_of_ne (Submodule.span_mono ?_) ?_
        · intro z hz
          obtain ⟨i,hi,rfl⟩ := mem_image.mp hz
          exact mem_image.mpr ⟨i,mem_range.mpr (by have := mem_range.mp hi; omega),rfl⟩
        intro eq
        apply nextPower H L (h:=j) (by omega)
        change a^j∈powers a j
        rw [eq]
        exact inPowers (by omega)
      letI := Submodule.finiteDimensional_of_le (sub (j+1))
      exact Nat.succ_le_of_lt (lt_of_le_of_lt (ih (by omega)) (Submodule.finrank_lt_finrank_of_lt less))
  exact eq_of_le_of_finrank_le (sub _) (le_trans dim.le (big _ le_rfl))

theorem detect (H : Normalized A B) (L : Line A U V p)
    (dim : finrank ℚ (coeffField A)=h+1) {φ : ℝ →ₗ[ℚ] ℚ}
    (top : Top (A.coeff p) h φ) {x : ℝ} (mem : x ∈ coeffField A)
    (all : ∀ i≤h, φ (A.coeff p^i*x)=0) : x=0 := by
  by_contra ne
  have z : A.coeff p^h * x⁻¹ ∈ powers (A.coeff p) (h+1) := by
    rw [powersFull H L dim]
    exact (coeffField A).mul_mem ((coeffField A).pow_mem (coeff_in_field A p) h) ((coeffField A).inv_mem mem)
  have vanish (y : ℝ) (hy : y∈powers (A.coeff p) (h+1)) : φ (y*x)=0 := by
    refine Submodule.span_induction (p:=fun t => φ (t*x)=0) hy ?_ ?_ ?_ ?_
    · intro t ht
      obtain ⟨i,hi,rfl⟩ := mem_image.mp ht
      exact all i (Nat.le_of_lt_succ (mem_range.mp hi))
    · simp
    · intro u v hu hv; rw [add_mul,map_add,hu,hv,zero_add]
    intro r u hu; rw [smul_mul_assoc,map_smul,hu,smul_zero]
  have g := vanish _ z
  rw [mul_assoc,inv_mul_cancel₀ ne,mul_one,top.last] at g
  exact one_ne_zero g

end Green28R35
