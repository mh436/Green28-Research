import Ratio38

noncomputable section
open Polynomial Green28 Green28R34
namespace Green28R38
variable {a : ℝ} {A B : Poly}

/-- Count the actual 1's and a's in the left polynomial of palette 4. -/
theorem mass04 (rel : Cubic row04 a) (c : Fits row04 a A B) :
    number A a < number A 1 ∧ number A 1 < 2*number A a := by
  let e := false
  have pick : Pick e row04 := .inl ⟨rfl,rfl⟩
  obtain ⟨tr,la,lb⟩ := c.trace rel (independent_of_check (t:=row04) (by rfl) rel)
  obtain ⟨n,_,_,_,_,_,_,dn⟩ := tr.next_joint local_laws.1
  have ⟨uc,vc⟩ := tr_counts tr c la
  -- Keep projections from this specific trace in order to read their masses.
  obtain ⟨_,m,k⟩ := signs pick
  obtain ⟨J,js⟩ := realize (fun i => if (tr.L i).r=2 then (1:ℤ) else 0)
    (N:=tr.b.R.natDegree+1) (by
      intro i hi
      dsimp only
      rw [←tr.r,coeff_eq_zero_of_natDegree_lt (by omega)]
      rfl)
  let K := tr.b.R-J-J
  let H := tr.b.Q
  let Y := tr.b.D-tr.b.Q+J
  have fields (i : ℕ) : 0≤tr.b.U.coeff i ∧ 0≤tr.b.V.coeff i ∧ 0≤Y.coeff i ∧
      0≤H.coeff i ∧ 0≤J.coeff i ∧ 0≤K.coeff i := by
    have f := code pick (z:=tr.L i) (by
      by_cases hi : i=0
      · exact .inl (hi ▸ tr.start)
      · exact .inr (tr.legal i (Nat.pos_of_ne_zero hi)))
    simp only [Y,H,K,coeff_add,coeff_sub,tr.u,tr.v,tr.q,tr.r,tr.data,D,m,zero_mul,sub_zero,js]
    simp [e,coeff_sub,tr.q,tr.r,js] at f ⊢
    exact f
  have Q : mid e H K = tr.b.Q := rfl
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
  let d : Frame false := ⟨tr.b.U,tr.b.V,Y,H,J,K,fun i=>(fields i).1,fun i=>(fields i).2.1,
    fun i=>(fields i).2.2.1,fun i=>(fields i).2.2.2.1,fun i=>(fields i).2.2.2.2.1,
    fun i=>(fields i).2.2.2.2.2,tr.p,vp,kp,by rw [P,Q];exact tr.b.q,
    by rw [R,Q,←T'];exact tr.b.r,by rw [P,R];exact constant_coordinate pick rel c tr la lb⟩
  have h : 0 < d.H.eval 1 := by
    have line : d.H.coeff tr.p = 1 := by
      change tr.b.Q.coeff tr.p=1
      rw [tr.q,tr.first];rfl
    exact lt_of_lt_of_le (by rw [line];decide) (d.h.atMost tr.p)
  have j : 0 < d.J.eval 1 := by
    simp only [doubled,Bool.and_eq_true,beq_iff_eq] at dn
    have line : d.J.coeff (n+tr.p) = 1 := by
      change J.coeff _ = _
      rw [js, if_pos dn.2]
    exact lt_of_lt_of_le (by rw [line];decide) (d.j.atMost (n+tr.p))
  have w := ratio d h j
  change tr.b.V.eval 1 < tr.b.U.eval 1 ∧ tr.b.U.eval 1 < 2*tr.b.V.eval 1 at w
  rw [uc,vc] at w
  exact_mod_cast w

end Green28R38
