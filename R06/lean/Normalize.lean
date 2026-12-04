import RealEncoding

noncomputable section
open Polynomial Green28 Green28R02 Green28R03 Green28R04 Std.Sat

namespace Green28R06

def Solves (m n : Nat) : Prop :=
  ∀ A B : Poly, Normalized A B → A.natDegree=m → B.natDegree=n → Binary A ∧ Binary B

theorem solves_empty {m n : Nat} (u : (specification m n []).Unsat) : Solves m n := by
  intro A B c da db
  exact normalized_fair_pair c da db [] (by simp) u

theorem strip_trailing (P : Poly) :
    X^P.natTrailingDegree * down P P.natTrailingDegree = P := by
  rw [raise_down]
  ext i
  by_cases hi : P.natTrailingDegree≤i
  · simp [hi]
  · simp [hi,coeff_eq_zero_of_lt_natTrailingDegree (p:=P) (by omega : i<P.natTrailingDegree)]

theorem shifted_binary {P Q : Poly} {t : Nat} (eq : X^t*Q=P) (bits : Binary Q) : Binary P := by
  subst P
  intro i
  rw [coeff_X_pow_mul']
  split
  · exact bits _
  · exact Or.inl rfl

/-- Strip each lowest monomial separately, then orient by the two remaining degrees. -/
theorem finite_of_pairs (K : Nat)
    (covered : ∀ m n : Nat, 0<m → m≤n → m+n≤K → Solves m n) : FairThrough K := by
  intro F bf df A B ma mb ha hb product
  subst F
  let a := A.natTrailingDegree
  let b := B.natTrailingDegree
  let U := down A a
  let V := down B b
  have su : X^a*U=A := strip_trailing A
  have sv : X^b*V=B := strip_trailing B
  have prod : X^(a+b)*(U*V)=A*B := by
    calc
      _ = (X^a*U)*(X^b*V) := by rw [pow_add]; ac_rfl
      _ = _ := by rw [su,sv]
  have buv : Binary (U*V) := by
    intro i
    have bit := bf (a+b+i)
    rw [←prod,coeff_X_pow_mul',if_pos (by omega),show a+b+i-(a+b)=i by omega] at bit
    exact bit
  have um := suffix_degree_monic A ma a A.natTrailingDegree_le_natDegree
  have vm := suffix_degree_monic B mb b B.natTrailingDegree_le_natDegree
  have mu : U.Monic := um.2
  have mv : V.Monic := vm.2
  have hu : Nonneg U := fun i => (coeff_down A a i).symm ▸ ha _
  have hv : Nonneg V := fun i => (coeff_down B b i).symm ▸ hb _
  have u0 : U.coeff 0≠0 := by
    simpa only [U,a,coeff_down,Nat.zero_add] using coeff_natTrailingDegree_ne_zero.mpr ma.ne_zero
  have v0 : V.coeff 0≠0 := by
    simpa only [V,b,coeff_down,Nat.zero_add] using coeff_natTrailingDegree_ne_zero.mpr mb.ne_zero
  have unit := buv 0
  rw [mul_coeff_zero] at unit
  have swap : Binary (V*U) := by rwa [mul_comm]
  have units := one_pair (hu 0) (hv 0) (coeff_bound U V mv hu hv buv 0)
    (coeff_bound V U mu hv hu swap 0) (unit.resolve_left (mul_ne_zero u0 v0))
  have du : U.natDegree=A.natDegree-a := um.1
  have dv : V.natDegree=B.natDegree-b := vm.1
  rw [ma.natDegree_mul mb] at df
  have size : U.natDegree+V.natDegree≤K := by omega
  have order (P Q : Poly) (ctx : Normalized P Q) (le : P.natDegree≤Q.natDegree)
      (cap : P.natDegree+Q.natDegree≤K) : Binary P ∧ Binary Q := by
    by_cases constant : P.natDegree=0
    · have bit := small_factor_binary_any P Q ctx.ma ctx.mb ctx.ha ctx.hb ctx.bits (by omega)
      exact ⟨bit,binary_cofactor Q P ctx.ma bit ctx.hb ctx.ha (by rw [mul_comm]; exact ctx.bits)⟩
    exact covered _ _ (by omega) le cap P Q ctx rfl rfl
  have result : Binary U ∧ Binary V := by
    by_cases le : U.natDegree≤V.natDegree
    · exact order _ _ ⟨mu,mv,hu,hv,buv,units.1,units.2⟩ le size
    · exact (order _ _ ⟨mv,mu,hv,hu,swap,units.2,units.1⟩ (by omega) (by omega)).symm
  exact ⟨shifted_binary su result.1,shifted_binary sv result.2⟩

end Green28R06
