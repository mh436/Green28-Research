import Edge39

noncomputable section
open Polynomial Finset Green28 Green28R34 Green28R38
namespace Green28R39

variable {U V W Q R : ZP} {a : ℝ}

theorem edge_mask (pos : 0<a) (lt : a<1) (hi : 2-a<1+a^2)
    (u0 : U.coeff 0=1) (v0 : V.coeff 0=0) (w0 : W.coeff 0=1) (q0 : Q.coeff 0=0)
    (bu : BitsZ U) (bv : BitsZ V) (ex : ∃ i, V.coeff i≠0) (bq : BitsZ Q)
    (box : ∀ i, 0≤(W.coeff i:ℝ)-a*Q.coeff i+a^2*R.coeff i ∧
      (W.coeff i:ℝ)-a*Q.coeff i+a^2*R.coeff i≤1)
    (uq : U*Q=V*W) (ur : U*R=V*(Q+R+R))
    (cap : ∀ i, (U*W).coeff i + 2*(V*R).coeff i ≤ 1) : False := by
  classical
  let p := Nat.find ex
  have nz : V.coeff p≠0 := Nat.find_spec ex
  have quiet : Low V p := fun i hi => by
    by_contra h
    exact (Nat.not_le_of_lt hi) (Nat.find_min' ex h)
  have vp := (bv p).resolve_left nz
  obtain ⟨lq,q⟩ := transmit u0 uq quiet (s:=0) (fun i hi => by omega)
  rw [w0,mul_one,vp] at q
  let D := W-Q-Q
  have d0 : D.coeff 0=1 := by simp [D,w0,q0]
  have eq : D*R=Q*Q := by
    apply mul_left_cancel₀ (show V≠0 from fun h => nz (by rw [h,coeff_zero]))
    dsimp only [D]
    linear_combination ur*Q-uq*R
  have hit := (transmit d0 eq lq lq).2
  rw [q,one_mul] at hit
  have np (i : ℕ) : D.coeff i*R.coeff i≤0 := by
    apply edge_sign pos lt hi (bq i)
    simp only [D,coeff_sub]
    push_cast
    constructor <;> linarith [box i]
  have zero (i : ℕ) : D.coeff i*R.coeff i=0 :=
    le_antisymm (np i) (le_of_not_gt fun h => gram_block eq bq bq np h)
  have spec (i : ℕ) : 0≤W.coeff i ∧ (R.coeff i<0 → W.coeff i=2) := by
    apply edge_weights pos (bq i) (box i).1
    have z := zero i
    simp only [D,coeff_sub] at z
    linear_combination z
  have u : NN U := fun i => by have := bu i; omega
  have v : NN V := fun i => by have := bv i; omega
  have w : NN W := fun i => (spec i).1
  have r := delayed_nonneg u v u0 v0 spec cap
  simp only [Nat.add_zero] at hit
  have cell := v.cell r p (p+p)
  rw [vp,hit,one_mul] at cell
  linarith [cap (p+(p+p)),u.mul w (p+(p+p))]

theorem edge_cap {A B : Poly} {L : ℕ → Letter} (rel : a^3+2*a^2-2=0)
    (bits : Binary (A*B)) (la : ∀ i, A.coeff i=WeightA a (L i))
    (lb : ∀ i, B.coeff i=WeightB a (L i))
    (u : ∀ i, U.coeff i=(L i).u) (v : ∀ i,V.coeff i=(L i).v)
    (w : ∀ i, W.coeff i=(L i).w) (q : ∀ i,Q.coeff i=(L i).q)
    (r : ∀ i, R.coeff i=(L i).r)
    (uq : U*Q=V*W) (ur : U*R=V*(Q+R+R)) (i : ℕ) :
    (U*W).coeff i + 2*(V*R).coeff i ≤ 1 := by
  have key : (A*B).coeff i =
      ((U*W).coeff i : ℝ) + 2*((V*R).coeff i : ℝ) +
      a*((V*W-U*Q).coeff i : ℝ) + a^2*((U*R-V*(Q+R+R)).coeff i : ℝ) := by
    simp only [coeff_sub,coeff_mul]
    push_cast
    simp only [mul_sum, ← sum_sub_distrib, ← sum_add_distrib]
    apply sum_congr rfl
    intro z _
    simp only [la,lb,coeff_add,u,w,v,q,r,WeightA,WeightB]
    push_cast
    linear_combination ((L z.1).v:ℝ)*(L z.2).r*rel
  rw [uq,ur,sub_self,sub_self] at key
  simp only [coeff_zero,Int.cast_zero,mul_zero,add_zero] at key
  have bound : (A*B).coeff i≤1 := by rcases bits i with h|h <;> simp [h]
  rw [key] at bound
  exact_mod_cast bound

end Green28R39
