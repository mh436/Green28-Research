import CubicTables34
import Cross38

noncomputable section
open Polynomial Finset Green28 Green28R34
namespace Green28R38

def Pick (e : Bool) (t : Row) : Prop :=
  (e=false ∧ t=row04) ∨ (e=true ∧ t=row05)

def mid (e : Bool) (H K : ZP) := if e then H+K else H

structure Frame (e : Bool) where
  U : ZP
  V : ZP
  Y : ZP
  H : ZP
  J : ZP
  K : ZP
  u : NN U
  v : NN V
  y : NN Y
  h : NN H
  j : NN J
  k : NN K
  p : ℕ
  vp : V.coeff p = 1
  kp : K.coeff (p+p) = 1
  eqQ : U*mid e H K = V*(Y+mid e H K-J)
  eqR : U*(J+J+K) = V*(mid e H K+(J+J+K))
  bound : ∀ n, (U*(Y+mid e H K-J)+V*(J+J+K)).coeff n ≤ 1

variable {e : Bool} {t : Row} {A B : Poly} {a : ℝ}

theorem signs (pick : Pick e t) : t.l = -1 ∧ t.m = 0 ∧ t.k = 1 := by
  rcases pick with ⟨_,rfl⟩|⟨_,rfl⟩ <;> exact ⟨rfl,rfl,rfl⟩

theorem code (pick : Pick e t) {z : Letter} (hz : z = origin ∨ z ∈ alphabet t) :
    let j : ℤ := if z.r = 2 then 1 else 0
    let k := z.r-j-j
    0≤z.u ∧ 0≤z.v ∧ 0≤z.w-z.q+j ∧ 0≤(if e then z.q-k else z.q) ∧
      0≤j ∧ 0≤k := by
  rcases pick with ⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;>
    simp only [alphabet, List.mem_cons,List.not_mem_nil,or_false] at hz <;>
    rcases hz with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide

theorem constant_coordinate (pick : Pick e t) (rel : Cubic t a) (c : Fits t a A B)
    (tr : Trace t) (la : ∀ i, A.coeff i = WeightA a (tr.L i))
    (lb : ∀ i, B.coeff i = WeightB a (tr.L i)) (n : ℕ) :
    (tr.b.U*tr.b.D + tr.b.V*tr.b.R).coeff n ≤ 1 := by
  obtain ⟨_,m,_⟩ := signs pick
  have key : (A*B).coeff n =
      (((tr.b.U*tr.b.D - C t.l * (tr.b.V*tr.b.R)).coeff n : ℤ) : ℝ) +
      a * ((tr.b.V*tr.b.D - tr.b.U*tr.b.Q).coeff n : ℝ) +
      a^2 * ((tr.b.U*tr.b.R - tr.b.V*tr.b.T).coeff n : ℝ) := by
    simp only [coeff_sub, coeff_C_mul]
    simp only [coeff_mul]
    push_cast
    simp only [mul_sum, ← sum_sub_distrib, ← sum_add_distrib]
    apply sum_congr rfl
    intro z _
    rw [la, lb, tr.u, tr.data, tr.v, tr.q, tr.r, tr.tail]
    simp only [WeightA, WeightB, D, T, m, zero_mul, sub_zero]
    push_cast
    unfold Cubic at rel
    rw [m] at rel
    push_cast at rel
    linear_combination ((tr.L z.1).v : ℝ) * (tr.L z.2).r * rel
  rw [tr.b.q,tr.b.r,sub_self,sub_self,(signs pick).1] at key
  simp only [map_neg,map_one,neg_mul,one_mul,sub_neg_eq_add,coeff_zero,
    Int.cast_zero,mul_zero,add_zero] at key
  have h : (A*B).coeff n ≤ 1 := by rcases c.bits n with u|u <;> simp [u]
  rw [key] at h
  exact_mod_cast h

theorem frame_of_fits (pick : Pick e t) (rel : Cubic t a) (c : Fits t a A B) :
    Nonempty (Frame e) := by
  have root : rootCheck t = true := by rcases pick with ⟨_,rfl⟩|⟨_,rfl⟩ <;> rfl
  obtain ⟨tr,la,lb⟩ := c.trace rel (independent_of_check root rel)
  obtain ⟨_,m,k⟩ := signs pick
  obtain ⟨J,js⟩ := realize (fun i => if (tr.L i).r=2 then (1:ℤ) else 0)
    (N:=tr.b.R.natDegree+1) (by
      intro i hi
      dsimp only
      rw [←tr.r,coeff_eq_zero_of_natDegree_lt (by omega)]
      rfl)
  let K := tr.b.R-J-J
  let H := if e then tr.b.Q-K else tr.b.Q
  let Y := tr.b.D-tr.b.Q+J
  have fields (i : ℕ) : 0≤tr.b.U.coeff i ∧ 0≤tr.b.V.coeff i ∧ 0≤Y.coeff i ∧
      0≤H.coeff i ∧ 0≤J.coeff i ∧ 0≤K.coeff i := by
    have f := code pick (z:=tr.L i) (by
      by_cases hi : i=0
      · exact .inl (hi ▸ tr.start)
      · exact .inr (tr.legal i (Nat.pos_of_ne_zero hi)))
    simp only [Y,H,K,coeff_add,coeff_sub,tr.u,tr.v,tr.q,tr.r,tr.data,D,m,zero_mul,sub_zero,js]
    cases he : e <;> simp [he,coeff_sub,tr.q,tr.r,js] at f ⊢ <;> exact f
  have Q : mid e H K = tr.b.Q := by cases he : e <;> simp [mid,H,he]
  have R : J+J+K = tr.b.R := by dsimp only [K];ring
  have P : Y+mid e H K-J = tr.b.D := by rw [Q];dsimp only [Y];ring
  have T' : tr.b.T=tr.b.Q+tr.b.R := by
    ext i
    rw [coeff_add,tr.tail,tr.q,tr.r,T,k,one_mul]
  have vp : tr.b.V.coeff tr.p=1 := by rw [tr.v,tr.first];rfl
  have tp : tr.b.T.coeff tr.p=1 := by rw [tr.tail,tr.first,T,k];rfl
  have rp := (transmit tr.b.u tr.b.r tr.quiet tr.low).2
  rw [vp,tp,mul_one] at rp
  have kp : K.coeff (tr.p+tr.p)=1 := by
    change (tr.b.R-J-J).coeff _ = _
    simp only [coeff_sub,js,←tr.r,rp];decide
  exact ⟨⟨tr.b.U,tr.b.V,Y,H,J,K,fun i=>(fields i).1,fun i=>(fields i).2.1,
    fun i=>(fields i).2.2.1,fun i=>(fields i).2.2.2.1,fun i=>(fields i).2.2.2.2.1,
    fun i=>(fields i).2.2.2.2.2,tr.p,vp,kp,by rw [P,Q];exact tr.b.q,
    by rw [R,Q,←T'];exact tr.b.r,by rw [P,R];exact constant_coordinate pick rel c tr la lb⟩⟩

end Green28R38
