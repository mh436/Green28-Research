import DistinctWeights

noncomputable section
open Finset Green28 Polynomial
namespace Green28R17.Single
variable {A B : Poly} {t : Nat} (H : Single A B t)
include H

theorem powers_in_weight_span (n : Nat) :
    ∀ w∈weightValues B,∃ c : ℝ→ℤ,
      (∑ x∈weightValues B,(c x:ℝ)*x)=(A.coeff t)^n*w := by
  classical
  let T:=weightValues B
  induction n with
  | zero =>
    intro w hw
    refine ⟨fun x=>if w=x then 1 else 0,?_⟩
    simp [ite_mul,Finset.sum_ite_eq,hw]
  | succ n ih =>
    intro w hw
    obtain ⟨row,e⟩:=H.integer_weight_rows w hw
    let repr (x : ℝ) : ℝ→ℤ:=if h : x∈T then Classical.choose (ih x h) else fun _=>0
    have valid (x : ℝ) (hx : x∈T) :
        ∑ y∈T,(repr x y:ℝ)*y=A.coeff t^n*x := by
      simpa only [repr,dif_pos hx] using Classical.choose_spec (ih x hx)
    refine ⟨fun y=>∑ x∈T,row x*repr x y,?_⟩
    change (∑ y∈T,((∑ x∈T,row x*repr x y:ℤ):ℝ)*y)=A.coeff t^(n+1)*w
    simp only [Int.cast_sum,Int.cast_mul,Finset.sum_mul,mul_assoc]
    rw [Finset.sum_comm]
    calc
      _=∑ x∈T,(row x:ℝ)*(A.coeff t^n*x) := by
        apply sum_congr rfl
        intro x hx
        rw [←valid x hx,Finset.mul_sum]
      _=(A.coeff t)^n*(∑ x∈T,(row x:ℝ)*x) := by
        rw [Finset.mul_sum]
        apply sum_congr rfl;intro x _;ring
      _=_ := by rw [e,pow_succ];ring

/-- A contraction cannot preserve a nonzero subgroup contained in a discrete lattice. -/
theorem no_common_step (δ : ℝ) (hd : 0<δ) :
    ¬∀ w∈weightValues B,∃ k : ℤ,w=(k:ℝ)*δ := by
  classical
  intro lattice
  let T:=weightValues B
  let k (w : ℝ) : ℤ:=if h : w∈T then Classical.choose (lattice w h) else 0
  have val (w : ℝ) (hw : w∈T) : w=(k w:ℝ)*δ := by
    simpa only [k,dif_pos hw] using Classical.choose_spec (lattice w hw)
  let u:=A.coeff t
  obtain ⟨p,hp,wp⟩:=H.compensating
  have ut : u∈T := mem_image.mpr ⟨p,hp,wp⟩
  have up : 0<u := H.positive
  have below : u<1 := H.below
  have scaled (n : Nat) : ∃ m : Nat,u^n*u=(m:ℝ)*δ := by
    obtain ⟨row,e⟩:=H.powers_in_weight_span n u ut
    let z:=∑ w∈T,row w*k w
    have expand : (∑ w∈T,(row w:ℝ)*w)=(z:ℝ)*δ := by
      simp only [z,Int.cast_sum,Int.cast_mul,Finset.sum_mul,mul_assoc]
      apply sum_congr rfl;intro w hw;rw [←val w hw]
    have m : u^n*u=(z:ℝ)*δ := e.symm.trans expand
    have pos : 0<(z:ℝ) := pos_of_mul_pos_left (m ▸ mul_pos (pow_pos up n) up) hd.le
    have iz : (0:ℤ)≤z := by exact_mod_cast pos.le
    refine ⟨z.toNat,?_⟩
    have zz : (z.toNat:ℝ)=(z:ℝ) := by exact_mod_cast Int.toNat_of_nonneg iz
    rwa [zz]
  let Q (m : Nat) := ∃ n : Nat,u^n*u=(m:ℝ)*δ
  have ex : ∃ m,Q m := by obtain ⟨m,hm⟩:=scaled 0;exact ⟨m,0,hm⟩
  obtain ⟨n,atMin⟩:=Nat.find_spec ex
  obtain ⟨m,next⟩:=scaled (n+1)
  have small : u^(n+1)*u<u^n*u := by
    rw [pow_succ]
    exact mul_lt_of_lt_one_right (mul_pos (pow_pos up n) up) below
  have le:=Nat.find_min' ex (show Q m from ⟨n+1,next⟩)
  have lower : (Nat.find ex:ℝ)*δ≤(m:ℝ)*δ := mul_le_mul_of_nonneg_right (by exact_mod_cast le) hd.le
  rw [next,atMin] at small
  exact (not_lt_of_ge lower) small
end Green28R17.Single
