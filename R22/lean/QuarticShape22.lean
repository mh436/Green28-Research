import JetFar22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21
namespace Green28R22

theorem min_at_one {u : ℝ} (hu : IsIntegral ℤ u) (un : u≠1) : ¬IsRoot (minpoly ℤ u) 1 := by
  intro root
  obtain ⟨g,eg⟩:=dvd_iff_isRoot.mpr root
  have nz : g≠0:=by intro z;rw [z,mul_zero] at eg;exact minpoly.ne_zero hu eg
  have at_u:=minpoly.aeval ℤ u
  rw [eg,map_mul,map_sub,aeval_X,aeval_C] at at_u
  have van : aeval u g=0:=(mul_eq_zero.mp at_u).resolve_left (by simpa only [map_one,sub_ne_zero] using un)
  have d:=natDegree_le_of_dvd (minpoly.isIntegrallyClosed_dvd hu van) nz
  have non : (X-C (1:ℤ))≠0:=(monic_X_sub_C (1:ℤ)).ne_zero
  rw [eg,natDegree_mul non nz,natDegree_X_sub_C] at d;omega

theorem quartic_last_small {u : ℝ} (hu : IsIntegral ℤ u) (pos : 0<u) (below : u<1)
    (deg : (minpoly ℤ u).natDegree=4) (tr : (minpoly ℤ u).coeff 3= -1)
    (sec : (minpoly ℤ u).coeff 2=1) (lo : 0≤ -(minpoly ℤ u).coeff 1)
    (up : -(minpoly ℤ u).coeff 1≤2) : False:=by
  let m:=minpoly ℤ u
  have root:=quartic_constant deg (minpoly.monic hu) (minpoly.aeval ℤ u)
  rw [tr,sec] at root;push_cast at root
  let f:=u^2-u^3+u^4
  have fpos : 0<f:=by
    dsimp [f];nlinarith only [mul_pos (sq_pos_of_pos pos) (sub_pos.mpr below),pow_pos pos 4]
  have flt : f<u:=by
    dsimp [f];nlinarith only [mul_pos (show 0<u+u^3 from add_pos pos (pow_pos pos _)) (sub_pos.mpr below)]
  have ct : (m.coeff 0:ℝ)= -(m.coeff 1:ℝ)*u-f:=by dsimp [m,f];linarith only [root]
  have lb : (0:ℝ)≤ -(m.coeff 1:ℝ)*u:=mul_nonneg (by exact_mod_cast lo) pos.le
  have ub : -(m.coeff 1:ℝ)*u≤2*u:=mul_le_mul_of_nonneg_right (by exact_mod_cast up) pos.le
  have nr : (-1:ℝ)<(m.coeff 0:ℝ) ∧ (m.coeff 0:ℝ)<2:=by constructor <;> linarith only [ct,lb,ub,fpos,flt,below]
  have n : (-1:ℤ)<m.coeff 0 ∧ m.coeff 0<2:=by exact_mod_cast nr
  have nz : m.coeff 0≠0:=min_constant_nonzero hu pos.ne'
  have one : m.coeff 0=1:=by omega
  have c : m.coeff 1= -2:=by
    change -m.coeff 1≤2 at up
    by_contra bad
    have bound : -(m.coeff 1:ℝ)*u≤1*u:=mul_le_mul_of_nonneg_right (by exact_mod_cast (show -m.coeff 1≤1 by omega)) pos.le
    rw [one,Int.cast_one] at ct
    linarith only [bound,ct,below,fpos]
  apply min_at_one hu below.ne
  have top : m.coeff 4=1:=deg ▸ (minpoly.monic hu).coeff_natDegree
  have eval1 : aeval (1:ℤ) m=0:=by
    rw [aeval_eq_sum_range' (show m.natDegree<5 by change m.natDegree=4 at deg;omega) (1:ℤ)]
    simp [sum_range_succ,top,show m.coeff 3= -1 from tr,show m.coeff 2=1 from sec,c,one]
  simpa [IsRoot] using eval1

theorem Side.two_prefix {A B : Poly} {t s} {m P D : ℤ[X]} (H : Side A B t s 0 m P D)
    (ts : t<s) (tr : m.coeff 3= -1) (sec : m.coeff 2=1) :
    ∀j<2*t,P.coeff j=P.reverse.coeff j := by
  have masks : bitZ P:=H.mask ▸ unitMask_bits A
  have pt:=H.real_factor.ends.1
  let M:=P^3*D
  have early (i) (it : i<t) : IsBit (M.coeff i):=by
    obtain ⟨e,b⟩:=H.low i it;rw [e] at b
    change M.coeff i=0 ∨ M.coeff i=1;exact_mod_cast b
  have row (R : ℤ[X]) (v j) (lj : j<2*v) :
      (word m R D 0 v).coeff j=(R^4*D).coeff j+shifted (R^3*D) v j:=by
    have z:=third_row m R D 0 v j H.top (by omega)
    rw [tr,sec,neg_neg,one_mul,one_mul] at z
    simpa [shifted,not_le_of_gt lj,show ¬3*v≤j by omega] using z
  intro j
  induction j using Nat.strong_induction_on with
  | h j ih =>
    intro jt
    have same (i) (ij : i<j):=ih i ij (ij.trans jt)
    have dif:=power_gap P P.reverse D j 4 H.p0 H.r0 H.d0 same
    norm_num at dif
    have fr:=row P t j jt
    have rr:=row P.reverse s j (by omega)
    rw [shift_agree 3 H.p0 H.r0 H.d0 (by omega : 0<s) same] at rr
    have f:=bit_bounds (H.bits j)
    have g:=bit_bounds (H.flip j)
    have left:=bit_bounds (shifted_bit (P:=M) (v:=t) (j:=j) (fun _=>early _ (by omega)))
    have right:=bit_bounds (shifted_bit (P:=M) (v:=s) (j:=j) (fun _=>early _ (by omega)))
    change _=(P^4*D).coeff j+shifted M t j at fr
    change _=(P.reverse^4*D).coeff j+shifted M s j at rr
    rcases masks j with p|p <;> rcases reverse_bitZ masks j with r|r <;> rw [p,r] at dif ⊢ <;> omega

/-- Necessary geometry of every normalized, short-oriented actual quartic. -/
theorem short_quartic_shape {A B : Poly} {t a : ℕ} (S : Single A B t) (short : t<A.natDegree-t)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=4) :
    2*a≤t ∧ A.natDegree-t<2*t+a ∧ unitMask A=(unitMask A).reverse := by
  let P:=unitMask A
  let m:=minpoly ℤ (A.coeff t)
  let s:=A.natDegree-t
  have deep:=quartic_needs_early_unit S short au ap least deg
  have at' : a<t:=by omega
  have hi:=factor_integral S.ma S.mb S.bits t
  obtain ⟨tr,sec⟩:=quartic_trace_and_second S.ma S.mb S.ha S.hb S.bits S.sole ((rational_min_degree hi).trans deg)
  have tr' : m.coeff 3= -1:=by change -m.coeff 3=1 at tr;omega
  obtain ⟨D,H⟩:=side_exists (k:=0) S deg
  change Side A B t s 0 m P D at H
  have td:=S.ends.2
  have d : t+s=A.natDegree:=by dsimp [s];omega
  have strict : s<2*t+a:=by
    rcases lt_trichotomy s (2*t+a) with lt|equal|far
    · exact lt
    · have nz : B.coeff (2*t+a)≠0:=(mem_fracs.mp (fractional_rep S (by decide : 0<2)
        (by have :=normalized_degree_ge_four S;omega) (by decide) (second_tower S au ap least 2))).1
      have zero:=occupied_unit_zero S nz
      rw [←equal,d,unitMask_coeff,if_pos S.ma.coeff_natDegree] at zero
      contradiction
    · obtain ⟨_,endp,_⟩:=actual_third_data (k:=0) S short deg
      have bound:=H.far_bounds at' far au ap least tr' sec endp.ends_eq
      exact (quartic_last_small hi S.positive S.below deg tr' sec bound.1 bound.2).elim
  refine ⟨deep,strict,?_⟩
  have dp : P.natDegree=A.natDegree:=(mask_data S).2.1
  have agree:=H.two_prefix short tr' sec
  ext i
  by_cases small : i<2*t
  · exact agree i small
  by_cases fit : i≤P.natDegree
  · have lt : P.natDegree-i<2*t:=by omega
    have z:=agree _ lt
    change P.coeff (P.natDegree-i)=P.reverse.coeff (P.natDegree-i) at z
    rw [coeff_reverse,revAt_le (by omega),show P.natDegree-(P.natDegree-i)=i by omega] at z
    change P.coeff i=P.reverse.coeff i
    rw [coeff_reverse,revAt_le fit];exact z.symm
  · change P.coeff i=P.reverse.coeff i
    rw [coeff_eq_zero_of_natDegree_lt (lt_of_not_ge fit),
      coeff_eq_zero_of_natDegree_lt ((reverse_natDegree_le P).trans_lt (lt_of_not_ge fit))]

end Green28R22
