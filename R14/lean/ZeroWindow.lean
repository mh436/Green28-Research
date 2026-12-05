import FifthBlocks

noncomputable section
open Polynomial Green28 Green28R03
namespace Green28R14

private theorem power_factor (A B : Poly) (n : Nat) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (eq : A*B=X^n) : Binary A := by
  have d : A.natDegree+B.natDegree=n := by rw [← ma.natDegree_mul mb,eq,natDegree_X_pow]
  intro i
  by_cases zero : A.coeff i=0
  · exact Or.inl zero
  have nz := nonzero_sum A B ha hb zero (mb.coeff_natDegree ▸ one_ne_zero)
  rw [eq,coeff_X_pow] at nz
  have atTop : i+B.natDegree=n := by by_contra h; simp [h] at nz
  exact Or.inr ((show i=A.natDegree by omega) ▸ ma.coeff_natDegree)

theorem power_fair (n : Nat) : Fair ((X:Poly)^n) := by
  intro A B ma mb ha hb eq
  exact ⟨power_factor A B n ma mb ha hb eq,power_factor B A n mb ma hb ha (by rwa [mul_comm])⟩

abbrev endpointBlock (d : Nat) : Poly := 1+X^d

theorem endpoint_data {d : Nat} (hd : 0<d) :
    Binary (endpointBlock d) ∧ (endpointBlock d).natDegree=d ∧ (endpointBlock d).coeff 0=1 := by
  refine ⟨?_,?_,?_⟩
  · intro i
    by_cases zero : i=0
    · exact Or.inr (by simp [endpointBlock,zero,coeff_X_pow,show 0≠d by omega])
    by_cases top : i=d
    · exact Or.inr (by simp [endpointBlock,coeff_one,coeff_X_pow,zero,top,show d≠0 by omega])
    · exact Or.inl (by simp [endpointBlock,coeff_one,coeff_X_pow,zero,top])
  · change ((1:Poly)+X^d).natDegree=d
    rw [natDegree_add_eq_right_of_natDegree_lt (by simp only [natDegree_one,natDegree_X_pow]; exact hd),natDegree_X_pow]
  · simp [endpointBlock,coeff_X_pow,show 0≠d by omega]

theorem endpoint_fair {d : Nat} (hd : 0<d) : Fair (endpointBlock d) := by
  obtain ⟨bits,deg,unit⟩ := endpoint_data hd
  intro A B ma mb ha hb eq
  have degrees : A.natDegree+B.natDegree=d := by rw [←ma.natDegree_mul mb,eq,deg]
  have prod0 : A.coeff 0*B.coeff 0=1 := by rwa [←mul_coeff_zero,eq]
  have b0 : B.coeff 0≠0 := by intro h; simp [h] at prod0
  have nz := nonzero_sum A B ha hb (ma.coeff_natDegree ▸ one_ne_zero) b0
  rw [Nat.add_zero,eq] at nz
  have endDeg : A.natDegree=0 ∨ A.natDegree=d := by
    by_contra! neither
    exact nz (by simp [endpointBlock,coeff_one,coeff_X_pow,neither.1,neither.2])
  have one (P : Poly) (m : P.Monic) (size : P.natDegree=0) : P=1 := by
    have u : P.coeff 0=1 := size ▸ m.coeff_natDegree
    rw [zero_degree_constant P size,u,C_1]
  have onebit : Binary (1:Poly) := by intro i; by_cases h : i=0 <;> simp [coeff_one,h]
  rcases endDeg with left | right
  · have oa := one A ma left
    rw [oa,one_mul] at eq
    exact ⟨oa ▸ onebit,eq ▸ bits⟩
  · have ob := one B mb (by omega)
    rw [ob,mul_one] at eq
    exact ⟨eq ▸ bits,ob ▸ onebit⟩

/-- In every admissible k, including 11, the high original window can start
with a zero. Its k-th coefficient is one. -/
theorem zero_window_family (k : Nat) (hk : 11≤k) :
    let V := endpointBlock (2*k-5)
    cut V (·≤k)=1 ∧ down V (k-5)=(X:Poly)^k ∧ (down V (k-5)).coeff 0=0 ∧
    Fair (V+X^(3*k-10)*V) := by
  let V := endpointBlock (2*k-5)
  change cut V (·≤k)=1 ∧ down V (k-5)=(X:Poly)^k ∧ (down V (k-5)).coeff 0=0 ∧ Fair (V+X^(3*k-10)*V)
  have lo : cut V (·≤k)=1 := by
    ext i
    by_cases keep : i≤k
    · simp [V,endpointBlock,keep,coeff_X_pow,show i≠2*k-5 by omega]
    · simp [keep,coeff_one,show i≠0 by omega]
  have hi : down V (k-5)=(X:Poly)^k := by
    ext i
    have z : i+(k-5)≠0 := by omega
    have atTop : i+(k-5)=2*k-5 ↔ i=k := by omega
    simp [V,endpointBlock,coeff_down,coeff_one,coeff_X_pow,z,atTop]
  have data := endpoint_data (by omega : 0<2*k-5)
  refine ⟨lo,hi,by rw [hi,coeff_X_pow,if_neg (by omega)],?_⟩
  apply fifth_two_blocks_k V V k hk data.2.1 data.2.1 data.1 data.1 data.2.2 data.2.2
    (Or.inl (endpoint_fair (by omega)))
  · rw [lo]
    simpa only [pow_zero] using power_fair 0
  · rw [hi]
    exact power_fair k

end Green28R14
