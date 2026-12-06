import ZeroThird22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21
namespace Green28R22

theorem min_constant_nonzero {u : ℝ} (hi : IsIntegral ℤ u) (un : u≠0) :
    (minpoly ℤ u).coeff 0≠0 := by
  intro zero
  obtain ⟨g,eg⟩:=X_dvd_iff.mpr zero
  have nz : g≠0:=by intro z;rw [z,mul_zero] at eg;exact minpoly.ne_zero hi eg
  have van:=minpoly.aeval ℤ u
  rw [eg,map_mul,aeval_X] at van
  have d:=natDegree_le_of_dvd (minpoly.isIntegrallyClosed_dvd hi ((mul_eq_zero.mp van).resolve_left un)) nz
  rw [eg,natDegree_mul X_ne_zero nz,natDegree_X] at d
  omega

theorem quartic_constant {u : ℝ} {m : ℤ[X]} (deg : m.natDegree=4) (mon : m.Monic)
    (root : aeval u m=0) :
    (m.coeff 0:ℝ)=-(m.coeff 1:ℝ)*u-(m.coeff 2:ℝ)*u^2-(m.coeff 3:ℝ)*u^3-u^4 := by
  have top : m.coeff 4=1:=deg ▸ mon.coeff_natDegree
  rw [aeval_eq_sum_range' (show m.natDegree<5 by omega) u] at root
  simp only [sum_range_succ,sum_range_zero,top,zsmul_eq_mul,Int.cast_one,one_mul,zero_add,pow_zero,mul_one,pow_one] at root
  linarith only [root]

theorem tiny_constant {z : ℤ} (nz : z≠0) (lo : -1<(z:ℝ)) (hi : (z:ℝ)<1) : False:=by
  have l : (-1:ℤ)<z:=by exact_mod_cast lo
  have h : z<(1:ℤ):=by exact_mod_cast hi
  omega

theorem quartic_small_root {u : ℝ} {m : ℤ[X]} (deg : m.natDegree=4) (mon : m.Monic)
    (root : aeval u m=0) (nz : m.coeff 0≠0) (u0 : 0<u) (half : u<1/2)
    (tr : m.coeff 3=0 ∨ m.coeff 3= -1) (sq : IsBit (m.coeff 2))
    (lo : -1≤ -m.coeff 1) (hi : -m.coeff 1≤1+m.coeff 2) : False:=by
  have ct:=quartic_constant deg mon root
  have lb : (-1:ℝ)*u≤ -(m.coeff 1:ℝ)*u:=mul_le_mul_of_nonneg_right (by exact_mod_cast lo) u0.le
  have ub : -(m.coeff 1:ℝ)*u≤(1+(m.coeff 2:ℝ))*u:=mul_le_mul_of_nonneg_right (by exact_mod_cast hi) u0.le
  have pos2:=sq_pos_of_pos u0
  have pos3:=pow_pos u0 3
  have pos4:=pow_pos u0 4
  have lt2 : u^2<u/2:=by nlinarith only [mul_pos u0 (sub_pos.mpr half)]
  have lt3 : u^3<u^2:=by nlinarith only [mul_pos pos2 (show 0<1-u by linarith only [half])]
  have lt4 : u^4<u^3:=by nlinarith only [mul_pos pos3 (show 0<1-u by linarith only [half])]
  apply tiny_constant nz <;>
    rcases tr with h|h <;> rcases sq with q|q <;> rw [h,q] at ct <;> rw [q] at ub <;>
    push_cast at ct ub <;> linarith only [ct,lb,ub,lt2,lt3,lt4,pos2,pos3,pos4,u0,half]

theorem zero_quartic_impossible {A B : Poly} {t : ℕ} (S : Single A B t)
    (short : t<A.natDegree-t) (deg : (minpoly ℤ (A.coeff t)).natDegree=4)
    (tr : (minpoly ℤ (A.coeff t)).coeff 3=0) : False:=by
  let u:=A.coeff t
  let m:=minpoly ℤ u
  have hi:=factor_integral S.ma S.mb S.bits t
  have mon : m.Monic:=minpoly.monic hi
  have root : aeval u m=0:=minpoly.aeval ℤ u
  have nz:=min_constant_nonzero hi S.fraction.1
  have ⟨z,o⟩:=short_zero_third (k:=0) S short deg tr
  rcases short_actual_second (k:=1) S deg short with q|q
  · have cap : IsBit (-m.coeff 1):=z q
    have c:=quartic_constant deg mon root
    rw [tr,q] at c
    have u0 : 0<u:=S.positive
    have u1 : u<1:=S.below
    have pow1 : u^4<1:=pow_lt_one u0.le u1 (by decide)
    have pow0:=pow_pos u0 4
    have vv : m.coeff 1=0 ∨ m.coeff 1= -1:=by rcases cap with h|h <;> omega
    apply tiny_constant nz <;> rcases vv with v'|v' <;> rw [v'] at c <;> push_cast at c <;> linarith only [c,u0,u1,pow0,pow1]
  · have h:=o q
    have upper : -m.coeff 1≤1:=h.2
    exact quartic_small_root deg mon root nz S.positive (short_zero_trace_bound (k:=1) S short deg tr q)
      (Or.inl tr) (Or.inr q) h.1 (by change -m.coeff 1≤1+m.coeff 2;rw [show m.coeff 2=1 from q];omega)

theorem quartic_trace_one {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t})
    (deg : (minpoly ℚ (A.coeff t)).natDegree=4) : -(minpoly ℤ (A.coeff t)).coeff 3=1 := by
  rw [rational_min_degree (factor_integral ma mb bits t)] at deg
  obtain ⟨U,V,j,S,c,_⟩:=normalize_single ma mb ha hb bits sole
  obtain ⟨J,K,i,H,short,v⟩:=orient_single S
  rw [←c,←v] at deg ⊢
  rcases short_actual_trace (k:=2) H deg short with z|o
  · exact (zero_quartic_impossible H short deg (neg_eq_zero.mp z)).elim
  · exact o

end Green28R22
