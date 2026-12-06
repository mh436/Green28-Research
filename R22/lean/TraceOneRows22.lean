import SignedPrefix22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21
namespace Green28R22

theorem signed_round {b u : ℝ} {m e : ℤ} (lo : 0≤b) (hi : b≤1)
    (pos : 0<u) (small : u<1) (signed : -1≤e ∧ e≤1) (eq : b=(m:ℝ)+(1-u)*(e:ℝ)) :
    IsBit m ∧ IsBit (m+e) ∧ (m=1 → 0<b) := by
  rcases (show e= -1 ∨ e=0 ∨ e=1 by omega) with h|h|h
  · rw [h] at eq ⊢;push_cast at eq
    have bot : (0:ℝ)<m:=by linarith only [eq,lo,small]
    have top : (m:ℝ)<2:=by linarith only [eq,hi,pos]
    have b' : (0:ℤ)<m:=by exact_mod_cast bot
    have t' : m<(2:ℤ):=by exact_mod_cast top
    have z : m=1:=by omega
    rw [z] at eq ⊢;push_cast at eq
    exact ⟨Or.inr rfl,Or.inl (by decide),fun _=>by linarith only [eq,pos]⟩
  · rw [h] at eq ⊢;simp only [Int.cast_zero,mul_zero,add_zero] at eq ⊢
    have z:=integral_bit eq lo hi
    rw [eq] at z
    have zz : IsBit m:=by change m=0 ∨ m=1;exact_mod_cast z
    exact ⟨zz,zz,fun v=>by rw [eq,v];norm_num⟩
  · rw [h] at eq ⊢;push_cast at eq
    have bot : (-1:ℝ)<m:=by linarith only [eq,lo,pos]
    have top : (m:ℝ)<1:=by linarith only [eq,hi,small]
    have b' : (-1:ℤ)<m:=by exact_mod_cast bot
    have t' : m<(1:ℤ):=by exact_mod_cast top
    have z : m=0:=by omega
    rw [z];exact ⟨Or.inl rfl,Or.inr (by decide),fun h=>(zero_ne_one h).elim⟩

theorem signed_shift {N : ℤ[X]} {v j : ℕ} (h : v≤j → -1≤N.coeff (j-v) ∧ N.coeff (j-v)≤1) :
    -1≤shifted N v j ∧ shifted N v j≤1:=by
  by_cases fit : v≤j
  · simpa only [shifted,if_pos fit] using h fit
  · simp [shifted,fit]

theorem trace_one_rows {A B : Poly} {k t a : ℕ} {D : ℤ[X]} (S : Single A B t)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i) (near : t<2*a)
    (H : ThirdData (minpoly ℤ (A.coeff t)) (unitMask A) D k t (A.natDegree-t))
    (e : intMask (A*B).support=mix (minpoly ℤ (A.coeff t)) (unitMask A) (-X^t) (k+4)*D)
    (tr : (minpoly ℤ (A.coeff t)).coeff (k+3)= -1) :
    let P:=unitMask A
    let M:=P^(k+3)*D
    let N:=P^(k+2)*D
    (∀i<2*t,IsBit (M.coeff i) ∧ IsBit (M.coeff i+shifted N t i) ∧ (M.coeff i=1 → 0<B.coeff i)) ∧
    (∀i<t,(-1≤N.coeff i ∧ N.coeff i≤1) ∧ (N.coeff i=1 → B.coeff i=1)) ∧
    N.coeff t=0 ∧ M.coeff (2*t)=1-(minpoly ℤ (A.coeff t)).coeff (k+2) := by
  let m:=minpoly ℤ (A.coeff t)
  let P:=unitMask A
  let M:=P^(k+3)*D
  let N:=P^(k+2)*D
  let u:=A.coeff t
  let Q:=m.coeff (k+2)
  obtain ⟨_,_,_,ae⟩:=mask_data S
  have be : A*B=asReal (mix m P (-X^t) (k+4)*D):=by rw [←e];exact (binary_lift S.bits).symm
  obtain ⟨low,mt,_⟩:=actual_low (k:=k+1) S H.mon H.p0 H.d0 ae be
  have mt' : M.coeff t=0:=by change M.coeff t=1+m.coeff (k+3) at mt;rw [show m.coeff (k+3)= -1 from tr] at mt;omega
  obtain ⟨signed,nt⟩:=signed_prefix S least near H.d0 (fun i hi=>(low i hi).1) mt'
  have realrow (i) (lt : i<3*t) : B.coeff i=(M.coeff i:ℝ)+(1-u)*(shifted N t i:ℝ)+
      ((Q:ℝ)-u*(1-u))*(shifted (P^(k+1)*D) (2*t) i:ℝ):=by
    have r:=cofactor_prefix (k:=k+1) H.mon S.a0 ae be i lt
    simp only [coeff_add,coeff_C_mul,coeff_X_pow_mul',as_real_coeff] at r
    simpa [M,N,P,m,u,Q,shifted,tr,Int.cast_ite] using r
  have pt:=S.ends.1
  refine ⟨?_,signed,nt,?_⟩
  · intro i it
    have r:=realrow i (by omega)
    rw [show shifted (P^(k+1)*D) (2*t) i=0 by simp [shifted,not_le_of_gt it],Int.cast_zero,mul_zero,add_zero] at r
    exact signed_round (S.hb _) (S.toNormalized.ub _) S.positive S.below
      (signed_shift (fun _=>(signed _ (by omega)).1)) r
  · have r:=realrow (2*t) (by omega)
    have double:=(near_double S au ap least near).1
    change B.coeff (2*t)=1-u*(1-u) at double
    rw [double,show shifted N t (2*t)=0 by simpa [N,shifted,show t≤2*t by omega,show 2*t-t=t by omega] using nt,
      show shifted (P^(k+1)*D) (2*t) (2*t)=1 by simp [shifted,mul_coeff_zero,zero_pow_coeff P H.p0,H.d0]] at r
    push_cast at r
    change M.coeff (2*t)=1-Q
    exact_mod_cast (show (M.coeff (2*t):ℝ)=1-(Q:ℝ) by linarith only [r])

end Green28R22
