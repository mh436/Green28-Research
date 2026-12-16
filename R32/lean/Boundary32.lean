import Rigidity32

noncomputable section
open Polynomial Finset Green28
namespace Green28R32

def spike (p : ℕ) : Poly := 1+X^(3*p)

def doubled (p : ℕ) : Poly := 1+X^(3*p)+X^(3*p)+X^(6*p)

theorem spike_shape {p : ℕ} (pos : 0<p) (i : ℕ) :
    (spike p).coeff i=if i=0 ∨ i=3*p then 1 else 0 := by
  rw [spike,coeff_add,coeff_one,coeff_X_pow]
  split_ifs <;> first | omega | norm_num

theorem doubled_shape {p : ℕ} (pos : 0<p) (i : ℕ) :
    (doubled p).coeff i=if i=3*p then 2 else if i=0 ∨ i=6*p then 1 else 0 := by
  simp only [doubled,coeff_add,coeff_one,coeff_X_pow]
  split_ifs <;> first | omega | norm_num

/-- With the leading mask 1, the middle mask 1+X^(3p), and the last
    mask (1+X^(3p))^2, all spacing tests hold but the conclusion fails. -/
theorem third_needed {p : ℕ} (pos : 0<p) :
    Binary (1:Poly) ∧ Binary (spike p) ∧ ¬Binary (doubled p) ∧
    (spike p).coeff 0=1 ∧ (doubled p).coeff 0=1 ∧
    Apart (spike p) (X^p*1) ∧ Apart (doubled p) (X^p*spike p) ∧
    Apart (doubled p) (X^(p+p)*1) ∧
    (spike p)^2=1*doubled p ∧
    ¬∃ e k : ℝ, spike p=1-C e*(X^p*1)+C k*(X^(p+p)*1) := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · intro i;rw [coeff_one];split <;> simp
  · intro i;rw [spike_shape pos];split <;> simp
  · intro b
    have h:=b (3*p)
    rw [doubled_shape pos,if_pos rfl] at h
    norm_num at h
  · rw [spike_shape pos,if_pos (Or.inl rfl)]
  · rw [doubled_shape pos,if_neg (by omega),if_pos (Or.inl rfl)]
  · intro i
    rw [spike_shape pos,mul_one,coeff_X_pow]
    split_ifs <;> first | omega | simp
  · intro i
    rw [doubled_shape pos,coeff_X_pow_mul',spike_shape pos]
    split_ifs <;> first | omega | simp
  · intro i
    rw [doubled_shape pos,mul_one,coeff_X_pow]
    split_ifs <;> first | omega | simp
  · rw [spike,doubled,show 6*p=3*p+3*p by omega,pow_add]
    ring
  rintro ⟨e,k,eq⟩
  have h:=congrArg (fun T : Poly=>T.coeff (3*p)) eq
  dsimp only at h
  rw [spike_shape pos,if_pos (Or.inr rfl),mul_one,mul_one,coeff_add,coeff_sub,coeff_one,
    coeff_C_mul,coeff_C_mul,coeff_X_pow,coeff_X_pow] at h
  split_ifs at h <;> first | omega | norm_num at h

end Green28R32
