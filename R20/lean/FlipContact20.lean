import Occurrences

noncomputable section
open Polynomial Finset Green28 Green28R02 Green28R03 Green28R06 Green28R17
namespace Green28R20

/-- If only the right endpoint of a binary row can supply a nonbinary entry,
    an interior unit pair would already rule out its positive contribution. -/
private theorem single_endpoint_bit {A B : Poly} (P : Normalized A B) {n : ℕ} (a0 : A.coeff n=0)
    (earlier : ∀ i<n, Bit (A.coeff i) ∧ Bit (B.coeff i)) : Bit (B.coeff n) := by
  by_cases nz : B.coeff n=0
  · exact Or.inl nz
  have single := coeff_single_pair A B 0 n (by
    intro i j e ai bj
    by_contra non
    have il : i<n:=by by_contra! high;exact ai (by rwa [show i=n by omega])
    have jl : j<n:=by omega
    have clash:=unit_pair_unique A B P.ha P.hb P.bits i j 0 n
      (((earlier i il).1).resolve_left ai) (((earlier j jl).2).resolve_left bj)
      (P.a0 ▸ one_ne_zero) nz e.symm
    omega)
  have bit:=P.bits (0+n)
  rw [single,P.a0,one_mul] at bit
  exact bit

theorem binary_disjoint_pair {A B : Poly} (P : Normalized A B)
    (separate : ∀ n,0<n → A.coeff n=0 ∨ B.coeff n=0) : Binary A ∧ Binary B := by
  have R : Normalized B A:=⟨P.mb,P.ma,P.hb,P.ha,by simpa only [mul_comm B A] using P.bits,P.b0,P.a0⟩
  have both (n : ℕ) : Bit (A.coeff n) ∧ Bit (B.coeff n) := by
    induction n using Nat.strong_induction_on with
    | h n ih =>
      by_cases z : n=0
      · rw [z,P.a0,P.b0];exact ⟨Or.inr rfl,Or.inr rfl⟩
      rcases separate n (by omega) with a|b
      · exact ⟨Or.inl a,single_endpoint_bit P a ih⟩
      · exact ⟨single_endpoint_bit R b (fun i l=>(ih i l).symm),Or.inl b⟩
  exact ⟨fun n=>(both n).1,fun n=>(both n).2⟩

theorem binary_of_binary_flip {A B : Poly} (P : Normalized A B) (flip : Binary (A.reverse*B)) :
    Binary A ∧ Binary B := by
  have R : Normalized A.reverse B:=
    ⟨monic_reflect_unit A _ le_rfl P.a0,P.mb,(fun n=>(coeff_reverse A n).symm ▸ P.ha _),P.hb,flip,
      by simpa only [coeff_zero_reverse] using P.ma,P.b0⟩
  have sep (n : ℕ) (pn : 0<n) : A.reverse.coeff n=0 ∨ B.coeff n=0 := by
    by_cases nle : n≤A.natDegree
    · by_contra! both
      rw [coeff_reverse,revAt_le nle] at both
      have clash:=unit_pair_unique A B P.ha P.hb P.bits A.natDegree 0 (A.natDegree-n) n
        P.ma.coeff_natDegree P.b0 both.1 both.2 (by omega)
      omega
    · exact Or.inl (coeff_eq_zero_of_natDegree_lt (lt_of_le_of_lt (reverse_natDegree_le A) (by omega)))
  obtain ⟨_,bb⟩:=binary_disjoint_pair R sep
  exact ⟨binary_cofactor A B P.mb bb P.ha P.hb P.bits,bb⟩

end Green28R20
