import GapSemantics
import FourthLocal

noncomputable section
open Polynomial Green28 Green28R03 Green28R06

namespace Green28R15

theorem short_quartic {A B : Poly} (c : Normalized A B) (h : A.natDegree≤4) :
    Binary A ∧ Binary B := by
  have swap : Normalized B A := ⟨c.mb,c.ma,c.hb,c.ha,by rw [mul_comm]; exact c.bits,c.b0,c.a0⟩
  have a := Green28R08.quartic_factor swap h
  exact ⟨a,binary_cofactor B A c.ma a c.hb c.ha swap.bits⟩

theorem short_avoids_holes {A B : Poly} (c : Normalized A B) {hs : List Nat}
    (zero : ∀ z ∈ hs, (A*B).coeff z=0) : A.natDegree ∉ hs := by
  intro mem
  have pos := nonzero_sum A B c.ha c.hb (c.ma.coeff_natDegree ▸ one_ne_zero) (c.b0 ▸ one_ne_zero)
  exact pos (by simpa only [Nat.add_zero] using zero _ mem)

theorem fair_of_ordered {N : Nat} {hs : List Nat}
    (cases : ∀ {A B : Poly}, Normalized A B → A.natDegree≤B.natDegree →
      A.natDegree+B.natDegree=N → (∀ z ∈ hs, (A*B).coeff z=0) → Binary A ∧ Binary B)
    (F : Poly) (bf : Binary F) (unit : F.coeff 0=1) (degree : F.natDegree=N)
    (zeros : ∀ z ∈ hs, F.coeff z=0) : Fair F := by
  intro A B ma mb ha hb ab
  subst F
  rw [mul_coeff_zero] at unit
  have sw : Binary (B*A) := by rwa [mul_comm]
  have units := one_pair (ha 0) (hb 0) (coeff_bound A B mb ha hb bf 0)
    (coeff_bound B A ma hb ha sw 0) unit
  rw [ma.natDegree_mul mb] at degree
  rcases le_total A.natDegree B.natDegree with ord | ord
  · exact cases ⟨ma,mb,ha,hb,bf,units.1,units.2⟩ ord degree zeros
  · exact (cases ⟨mb,ma,hb,ha,sw,units.2,units.1⟩ ord (by omega) (by rwa [mul_comm B A])).symm

/-- A fixed-degree zero pattern can equally be imposed at the reflected indices. -/
theorem reflected_gap {F : Poly} {N : Nat} {hs : List Nat} (bf : Binary F) (unit : F.coeff 0=1)
    (degF : F.natDegree=N) (range : ∀ z ∈ hs, z≤N) (zeros : ∀ z ∈ hs, F.coeff (N-z)=0)
    (rule : ∀ G : Poly, Binary G → G.coeff 0=1 → G.natDegree=N →
      (∀ z ∈ hs, G.coeff z=0) → Fair G) : Fair F := by
  have nz : F≠0 := by intro e; simp [e] at unit
  have mon : F.Monic := (bf _).resolve_left (by rw [coeff_natDegree]; exact leadingCoeff_ne_zero.mpr nz)
  apply (Green28R02.fairness_reversal F bf unit).1
  apply rule F.reverse ((bit_reflect F _).2 bf) (by simpa only [coeff_zero_reverse] using mon)
    ((degree_reflect_unit F _ le_rfl unit).trans degF)
  intro z hz
  rw [coeff_reverse,revAt_le (by rw [degF]; exact range z hz),degF]
  exact zeros z hz

end Green28R15
