import Gram38
import CubicTables34

noncomputable section
open Polynomial Finset Green28 Green28R34
namespace Green28R38

theorem gram_block {D R P Q : ZP} (eq : D*R=P*Q) (pb : BitsZ P) (qb : BitsZ Q)
    (nonpos : ∀ i,D.coeff i*R.coeff i≤0) {k : ℕ}
    (neg : D.coeff k*R.coeff k<0) : False := by
  have hk : k∈D.support := mem_support_iff.mpr fun h => by rw [h,zero_mul] at neg;omega
  have lt := sum_neg' (s:=D.support) (f:=fun i => D.coeff i*R.coeff i)
    (fun i _ => nonpos i) ⟨k,hk,neg⟩
  exact (not_lt_of_ge (gram_nonneg eq pb qb)) lt

variable {t : Row} {a : ℝ} {A B : Poly}

/-- b.D in R34 denotes the constant coordinate, so the signed input to
    the Gram bound is b.D - b.Q. -/
theorem trace_square (tr : Trace t) (last : LastTwo t) :
    (tr.b.D-tr.b.Q)*tr.b.R=tr.b.Q*tr.b.Q := by
  have top : tr.b.T=tr.b.Q+tr.b.R := by
    ext i
    rw [tr.tail,T,coeff_add,tr.q,tr.r,show t.k=1 by rcases last with rfl|rfl <;> rfl,one_mul]
  have rr := tr.b.r
  rw [top] at rr
  have ne : tr.b.V ≠ 0 := by
    intro h
    have v : tr.b.V.coeff tr.p=1 := by rw [tr.v,tr.first];rfl
    rw [h,coeff_zero] at v
    exact zero_ne_one v
  apply mul_left_cancel₀ ne
  linear_combination rr * tr.b.Q - tr.b.q * tr.b.R

theorem trace_block (tr : Trace t) (last : LastTwo t) {k : ℕ}
    (hit : doubled (tr.L k)=true) : False := by
  have bit : BitsZ tr.b.Q := by
    intro i
    have h := (tr.bounds last i).2.2.2
    omega
  apply gram_block (trace_square tr last) bit bit (k:=k)
  · intro i
    have law : tr.L i=origin ∨ tr.L i ∈ alphabet t := by
      by_cases hi : i=0
      · exact .inl (hi ▸ tr.start)
      · exact .inr (tr.legal i (Nat.pos_of_ne_zero hi))
    rw [coeff_sub,tr.data,tr.q,tr.r]
    generalize tr.L i = l at law ⊢
    simp only [alphabet,List.mem_cons,List.not_mem_nil,or_false] at law
    rcases last with rfl|rfl <;>
      rcases law with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide
  · simp only [doubled,Bool.and_eq_true,beq_iff_eq] at hit
    rw [coeff_sub,tr.data,tr.q,tr.r,D,hit.1.1,hit.1.2,hit.2,
      show t.m=0 by rcases last with rfl|rfl <;> rfl]
    decide

theorem exclude_both (last : LastTwo t) (rel : Cubic t a) (c : Fits t a A B) : False := by
  have chk : rootCheck t=true := by rcases last with rfl|rfl <;> rfl
  obtain ⟨tr,_,_⟩ := c.trace rel (independent_of_check chk rel)
  have law : ∃ b, jumpLaw t b=true := by
    rcases last with rfl|rfl
    · exact ⟨false,local_laws.1⟩
    · exact ⟨true,local_laws.2⟩
  obtain ⟨_,jump⟩ := law
  obtain ⟨_,_,_,_,_,_,_,hit⟩ := tr.next_joint jump
  exact trace_block tr last hit

theorem exclude04 (rel : Cubic row04 a) (c : Fits row04 a A B) : False :=
  exclude_both (.inl rfl) rel c

end Green28R38
