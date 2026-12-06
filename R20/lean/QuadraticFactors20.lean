import QuadraticExclusion20
import FlipContact20

noncomputable section
open Finset Polynomial Green28 Green28R06 Green28R17 Green28R18
namespace Green28R20

theorem binary_flip_of_quadratic_order {A B : Poly} (P : Normalized A B) {u : ℝ} (irr : NoRat u)
    {T N : ℤ} (q : u^2=(T:ℝ)*u-N)
    (inside : ∀ i,A.coeff i∈quadraticOrder u T N q) : Binary (A.reverse*B) := by
  let S:=quadraticOrder u T N q
  have b:=cofactor_in_subring A B S P.a0 inside (fun i=>by
    rcases P.bits i with h|h
    · exact h ▸ S.zero_mem
    · exact h ▸ S.one_mem)
  let G:=A.reverse*B
  let n:=A.natDegree+B.natDegree+1
  have gm (j : ℕ) : G.coeff j∈S:=by
    change (A.reverse*B).coeff j∈S
    rw [coeff_mul]
    apply S.sum_mem
    intro i _
    exact S.mul_mem (by rw [coeff_reverse];exact inside _) (b _)
  have eng:=flip_energy_zero A B P.bits
  have defect : (∑ i∈range n,G.coeff i*(G.coeff i-1))=0:=by
    convert eng using 1
    apply sum_congr rfl
    intro i _
    dsimp [G]
    ring
  have all:=quadratic_trace_rigid (range n) G.coeff irr q (real_discriminant irr q) (fun i _=>gm i) defect
  intro j
  by_cases low : j<n
  · exact all j (mem_range.mpr low)
  · left
    apply coeff_eq_zero_of_natDegree_lt
    have :=natDegree_mul_le (p:=A.reverse) (q:=B)
    have :=reverse_natDegree_le A
    dsimp [n] at low
    omega

/-- One factor may have arbitrarily many fractional positions. -/
theorem binary_factors_of_quadratic_order {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) {u : ℝ} (irr : NoRat u)
    {T N : ℤ} (q : u^2=(T:ℝ)*u-N)
    (inside : ∀ i, ∃ a b : ℤ,A.coeff i=(a:ℝ)+(b:ℝ)*u) : Binary A ∧ Binary B := by
  obtain ⟨a,b,U,V,su,sv,N'⟩:=split_lowest ma mb ha hb bits
  have iu (i : ℕ) : U.coeff i∈quadraticOrder u T N q:=by
    have eq : A.coeff (a+i)=U.coeff i:=by rw [←su,coeff_X_pow_mul',if_pos (by omega),show a+i-a=i by omega]
    rw [←eq];exact inside _
  obtain ⟨x,y⟩:=binary_of_binary_flip N' (binary_flip_of_quadratic_order N' irr q iu)
  exact ⟨shifted_binary su x,shifted_binary sv y⟩
end Green28R20
