import RealEncoding

noncomputable section
open Polynomial Green28 Green28R03 Green28R06 Std.Sat

namespace Green28R15

/-- The extra negative literals describe every pair on a forbidden diagonal. -/
def forbidden (m n : Nat) (holes : List Nat) : CNF Atom :=
  holes.bind fun z => (row m n z).map fun i => [no (.ap i), no (.bp (z-i))]

def gapFormula (m n : Nat) (holes : List Nat) : CNF Atom :=
  specification m n [] ++ forbidden m n holes

theorem forbidden_model {A B : Poly} (c : Normalized A B) (m n : Nat) {hs : List Nat}
    (zero : ∀ z ∈ hs, (A*B).coeff z=0) : FormOK (meaning A B) (forbidden m n hs) := by
  apply form_bind
  intro z hz cl mem
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp mem
  have iz := (mem_row.mp hi).2.1
  simp only [clause_cons,lit_no,meaning,not_not,clause_nil,or_false]
  by_cases az : A.coeff i=0
  · exact Or.inl az
  · right
    by_contra bz
    have nz := nonzero_sum A B c.ha c.hb az bz
    exact nz ((show i+(z-i)=z by omega).symm ▸ zero z hz)

theorem factors_of_certificate {A B : Poly} (c : Normalized A B) {m n : Nat} {hs : List Nat}
    (da : A.natDegree=m) (db : B.natDegree=n) (zero : ∀ z ∈ hs, (A*B).coeff z=0)
    (cert : (gapFormula m n hs).Unsat) : Binary A ∧ Binary B := by
  classical
  have bits : Binary A := by
    by_contra bad
    have model := (form_append _ _ _).2
      ⟨normalized_model c da db bad [] (by simp), forbidden_model c m n zero⟩
    obtain ⟨v, hv⟩ := model_eval model
    have clash := cert v
    change ((specification m n [] ++ forbidden m n hs).eval v)=false at clash
    rw [clash] at hv
    contradiction
  exact ⟨bits,binary_cofactor B A c.ma bits c.hb c.ha (by rw [mul_comm]; exact c.bits)⟩

end Green28R15
