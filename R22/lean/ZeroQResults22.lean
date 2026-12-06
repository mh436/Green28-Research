import ZeroQContact22
import SevenResults22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21
namespace Green28R22

theorem full_from_prefix {P : ℤ[X]} {j : ℕ} (bound : P.natDegree≤j)
    (same : ∀i≤j,P.coeff i=P.reverse.coeff i) : P=P.reverse := by
  ext i
  by_cases hi : i≤j
  · exact same i hi
  · rw [coeff_eq_zero_of_natDegree_lt (bound.trans_lt (lt_of_not_ge hi)),
      coeff_eq_zero_of_natDegree_lt ((reverse_natDegree_le P).trans_lt (bound.trans_lt (lt_of_not_ge hi)))]

theorem short_zero_q {A B : Poly} {t k : ℕ} (S : Single A B t) (orient : t<A.natDegree-t)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=k+4) (tr : (minpoly ℤ (A.coeff t)).coeff (k+3)= -1)
    (sec : (minpoly ℤ (A.coeff t)).coeff (k+2)=0) :
    let c:= -(minpoly ℤ (A.coeff t)).coeff (k+1);
    (-1:ℤ)≤c ∧ c≤1 := by
  let P:=unitMask A
  let m:=minpoly ℤ (A.coeff t)
  let s:=A.natDegree-t
  let c:= -m.coeff (k+1)
  have pt:=S.ends.1
  have td:=S.ends.2
  have ts : t<s:=orient
  have d : s+t=A.natDegree:=by dsimp [s];omega
  have dp : P.natDegree=A.natDegree:=(mask_data S).2.1
  have raw:=mask_agreement_zero_q S orient deg tr sec
  have same (i) (le : i≤3*t) : P.coeff i=P.reverse.coeff i:=raw i le
  obtain ⟨D,H⟩:=side_exists S deg
  change Side A B t s k m P D at H
  obtain ⟨E,K⟩:=back_side S deg
  change Side A.reverse B.reverse s t k m P.reverse E at K
  have rr : P.reverse.reverse=P:=reverse_again H.p0
  have back (i) (le : i≤3*t) : P.reverse.coeff i=P.reverse.reverse.coeff i:=by rw [rr];exact (same i le).symm
  have bits:=H.front_bits ts tr sec same
  let M:=firstPart P D k
  have mid : M.coeff (2*t)≤1:=H.upper_from_previous tr sec (by omega) (fun i lt=>(bit_bounds (bits i lt)).1)
  have pad : 0≤shifted M s (3*t):=shifted_nonneg_if (fun _=>(bit_bounds (bits _ (by omega))).1)
  have front:=H.front_endpoint ts tr sec same
  change c=1-(word m P.reverse D k s).coeff (3*t)+shifted M s (3*t)-M.coeff (2*t) at front
  have flip:=(bit_bounds (H.flip (3*t))).2
  change -1≤c ∧ c≤1
  refine ⟨by omega,?_⟩
  have up:=K.back_ceiling ts pt tr sec back
  change c≤1-(firstPart P.reverse E k).coeff (2*t) at up
  rcases lt_trichotomy s (2*t) with l|equal|gt
  · have recip : P=P.reverse:=full_from_prefix (by omega) same
    obtain ⟨a,au,ap,least⟩:=least_positive_unit S
    by_cases al : s-t<a
    · have gap (i) (le : i≤s-t) : P.reverse.coeff i=(1:ℤ[X]).coeff i:=by
        rw [←recip];exact mask_prefix_one S.a0 least al i le
      have endp : A.reverse.coeff (s+t)=1:=by rw [d,coeff_reverse,revAt_le le_rfl,Nat.sub_self,S.a0]
      exact K.close_back_gap ts l (by rw [rr,←recip]) gap endp tr sec
    · have ub:=H.paired_upper ts l (by omega) recip au ap least tr sec
      change c≤0 at ub
      omega
  · have nz:=(mem_fracs.mp (fractional_rep S (by decide : 0<2)
        (by have :=normalized_degree_ge_four S;omega) (by decide) (first_tower S 2))).1
    have empty:=occupied_unit_zero S nz
    rw [show t+2*t=A.natDegree by omega,unitMask_coeff,if_pos S.ma.coeff_natDegree] at empty
    contradiction
  · have eq:=(K.low (2*t) gt).1
    have non:=S.reflected.hb (2*t);rw [eq] at non
    have z : 0≤(firstPart P.reverse E k).coeff (2*t):=by exact_mod_cast non
    omega

/-- All-degree third-coefficient restrictions in the three branches where the
    short and long endpoint comparisons close without a gap condition. -/
theorem single_third_coefficients {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t}) :
    let m:=minpoly ℤ (A.coeff t)
    let n:=m.natDegree
    let c:= -m.coeff (n-3)
    (m.coeff (n-1)=0 → m.coeff (n-2)=0 → IsBit c) ∧
    (m.coeff (n-1)=0 → m.coeff (n-2)=1 → -1≤c ∧ c≤1) ∧
    (m.coeff (n-1)= -1 → m.coeff (n-2)=0 → -1≤c ∧ c≤1) := by
  obtain ⟨U,V,j,S,cu,_⟩:=normalize_single ma mb ha hb bits sole
  obtain ⟨J,K,i,H,short,cv⟩:=orient_single S
  rw [←cu,←cv]
  let m:=minpoly ℤ (J.coeff i)
  let k:=m.natDegree-4
  have low : 4≤m.natDegree:=normalized_degree_ge_four H
  have deg : m.natDegree=k+4:=by dsimp [k];omega
  dsimp only
  change (m.coeff (m.natDegree-1)=0 → m.coeff (m.natDegree-2)=0 → IsBit (-m.coeff (m.natDegree-3))) ∧ _
  rw [show m.natDegree-1=k+3 by omega,show m.natDegree-2=k+2 by omega,show m.natDegree-3=k+1 by omega]
  exact ⟨fun tr=>(short_zero_third H short deg tr).1,fun tr=>(short_zero_third H short deg tr).2,
    fun tr sec=>short_zero_q H short deg tr sec⟩

theorem quartic_trace_and_second {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t})
    (deg : (minpoly ℚ (A.coeff t)).natDegree=4) :
    -(minpoly ℤ (A.coeff t)).coeff 3=1 ∧ (minpoly ℤ (A.coeff t)).coeff 2=1 := by
  let m:=minpoly ℤ (A.coeff t)
  let u:=A.coeff t
  have tr:=quartic_trace_one ma mb ha hb bits sole deg
  refine ⟨tr,?_⟩
  have hi:=factor_integral ma mb bits t
  have d : m.natDegree=4:= (rational_min_degree hi).symm.trans deg
  have q:= (single_fraction_trace_coefficients ma mb ha hb bits sole).2
  change m.coeff (m.natDegree-2)=0 ∨ m.coeff (m.natDegree-2)=1 at q
  rw [d] at q
  rcases q with q|q
  · have hh:=(single_third_coefficients ma mb ha hb bits sole).2.2
    change (m.coeff (m.natDegree-1)= -1 → m.coeff (m.natDegree-2)=0 → -1≤ -m.coeff (m.natDegree-3) ∧ -m.coeff (m.natDegree-3)≤1) at hh
    rw [d] at hh
    change -m.coeff 3=1 at tr
    have tr' : m.coeff 3= -1:=by omega
    obtain ⟨lo,up⟩:=hh tr' q
    obtain ⟨U,V,j,H,cu,_⟩:=normalize_single ma mb ha hb bits sole
    have pos : 0<u:=by dsimp [u];rw [←cu];exact H.positive
    have small : u<1:=by dsimp [u];rw [←cu];exact H.below
    have root:=quartic_constant d (minpoly.monic hi) (minpoly.aeval ℤ (A.coeff t))
    change (m.coeff 0:ℝ)=-(m.coeff 1:ℝ)*u-(m.coeff 2:ℝ)*u^2-(m.coeff 3:ℝ)*u^3-u^4 at root
    rw [tr',show m.coeff 2=0 from q] at root
    push_cast at root
    have cb : (-1:ℝ)*u≤ -(m.coeff 1:ℝ)*u:=mul_le_mul_of_nonneg_right (by exact_mod_cast lo) pos.le
    have ct : -(m.coeff 1:ℝ)*u≤(1:ℝ)*u:=mul_le_mul_of_nonneg_right (by exact_mod_cast up) pos.le
    have extra : 0<u^3*(1-u):=mul_pos (pow_pos pos _) (by linarith only [small])
    have extra' : u^3*(1-u)<1-u:=by
      have pow1 : u^3<1:=pow_lt_one pos.le small (by decide)
      nlinarith only [mul_pos (sub_pos.mpr pow1) (sub_pos.mpr small)]
    exact (tiny_constant (min_constant_nonzero hi pos.ne') (by nlinarith only [root,cb,extra,small])
      (by nlinarith only [root,ct,extra'])).elim
  · exact q

end Green28R22
