import RealNormTest20
import FlipContact20
import FlipEnergy20
import Coordinates19

noncomputable section
open Finset Polynomial Green28 Green28R06 Green28R17 Green28R18
namespace Green28R20

/-- A finite family of real embeddings with the integral norm bound forces fairness.
The order and its containing real subfield can have arbitrary degree. -/
theorem binary_factors_of_real_norm {σ K : Type*} [Fintype σ] [Field K] (v : σ)
    (ι : K →+* ℝ) (S : Subring ℝ) (sub : ∀ x∈S, ∃y,ι y=x) (φ : σ → K →+* ℝ)
    (bound : ∀ x : K, ι x∈S → 1 ≤ ∏ j,(2*φ j x-1)^2)
    {A B : Poly} (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (inside : ∀i,A.coeff i∈S) : Binary A ∧ Binary B := by
  classical
  obtain ⟨a,b,U,V,su,sv,P⟩:=split_lowest ma mb ha hb bits
  have iu (i : ℕ) : U.coeff i∈S:=by
    have e : A.coeff (a+i)=U.coeff i:=by
      rw [←su,coeff_X_pow_mul',if_pos (by omega),show a+i-a=i by omega]
    exact e ▸ inside (a+i)
  have iv:=cofactor_in_subring U V S P.a0 iu (fun i=>by
    rcases P.bits i with h|h
    · exact h ▸ S.zero_mem
    · exact h ▸ S.one_mem)
  let G:=U.reverse*V
  let n:=U.natDegree+V.natDegree+1
  have gs (i : ℕ) : G.coeff i∈S:=by
    change (U.reverse*V).coeff i∈S
    rw [coeff_mul]
    exact S.sum_mem (fun j _=>S.mul_mem (by rw [coeff_reverse];exact iu _) (iv _))
  let g (i : ℕ) : K:=Classical.choose (sub _ (gs i))
  have gg (i : ℕ) : ι (g i)=G.coeff i:=Classical.choose_spec (sub _ (gs i))
  have z : (∑ i∈range n,g i*(g i-1))=0:=by
    apply ι.injective
    simp only [map_sum, map_mul, map_sub, map_one, map_zero, gg]
    convert flip_energy_zero U V P.bits using 1
    apply sum_congr rfl
    intro i _
    change G.coeff i*(G.coeff i-1)=_
    dsimp [G]
    ring
  have all:=real_embedding_norm_test v φ (range n) g (fun i _=>bound (g i) (by rw [gg];exact gs i)) z
  have flip : Binary G:=by
    intro i
    by_cases low : i<n
    · rcases all i (mem_range.mpr low) with h|h
      · exact Or.inl (by rw [←gg,h,map_zero])
      · exact Or.inr (by rw [←gg,h,map_one])
    · left
      apply coeff_eq_zero_of_natDegree_lt
      change (U.reverse*V).natDegree<i
      have :=natDegree_mul_le (p:=U.reverse) (q:=V)
      have :=reverse_natDegree_le U
      dsimp [n] at low
      omega
  obtain ⟨x,y⟩:=binary_of_binary_flip P flip
  exact ⟨shifted_binary su x,shifted_binary sv y⟩

end Green28R20
