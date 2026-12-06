import ActualTrace21
import CubicPrefix21
import LeastUnit21
import WeightDegree21

noncomputable section
open Polynomial Finset Green28 Green28R17
namespace Green28R21

theorem cubic_coefficients {m : ℤ[X]} {u : ℝ} (deg : m.natDegree=3)
    (mon : m.Monic) (root : aeval u m=0) (pos : 0<u) (small : u<1)
    (tr : -m.coeff 2=0 ∨ -m.coeff 2=1) (sq : m.coeff 1=0 ∨ m.coeff 1=1) :
    m.coeff 0= -1 ∧ m.coeff 1=1 ∧ m.coeff 2=0 ∧ u^3+u=1 ∧ 1/2<u := by
  have top : m.coeff 3=1:=deg ▸ mon.coeff_natDegree
  rw [aeval_eq_sum_range' (show m.natDegree<4 by omega) u] at root
  simp only [sum_range_succ,sum_range_zero,top,zsmul_eq_mul,Int.cast_one,one_mul,zero_add,pow_zero,mul_one,pow_one] at root
  have two : u^2<u:=by nlinarith only [mul_pos pos (sub_pos.mpr small)]
  have thr : u^3<u^2:=by nlinarith only [mul_pos (sq_pos_of_pos pos) (sub_pos.mpr small)]
  have plus : 0<u^3:=pow_pos pos _
  have bounds : -2<(m.coeff 0:ℝ) ∧ (m.coeff 0:ℝ)<1:=by
    rcases tr with a|a <;> rcases sq with b|b <;>
      have aa := (show m.coeff 2=0 ∨ m.coeff 2= -1 by omega) <;>
      rcases aa with aa|aa <;> rw [aa,b] at root <;> push_cast at root <;> constructor <;> linarith
  have bd : (-2:ℤ)<m.coeff 0 ∧ m.coeff 0<1:=by exact_mod_cast bounds
  have z : m.coeff 0= -1 ∧ m.coeff 1=1 ∧ m.coeff 2=0:=by
    have alt : m.coeff 2=0 ∨ m.coeff 2= -1:=by omega
    rcases alt with a|a <;> rcases sq with b|b <;>
      rcases (show m.coeff 0= -1 ∨ m.coeff 0=0 by omega) with c|c <;>
      rw [a,b,c] at root <;> push_cast at root <;> first | exact ⟨c,b,a⟩ | exfalso;linarith
  rw [z.1,z.2.1,z.2.2] at root
  push_cast at root
  have eq : u^3+u=1:=by linarith
  exact ⟨z.1,z.2.1,z.2.2,eq,by linarith⟩

theorem norm_of_plastic {m : ℤ[X]} (deg : m.natDegree=3) (mon : m.Monic)
    (m0 : m.coeff 0= -1) (m1 : m.coeff 1=1) (m2 : m.coeff 2=0) (P : ℤ[X]) (t : ℕ) :
    maskNorm m P t=plasticMask P t:=by
  have m3 : m.coeff 3=1:=deg ▸ mon.coeff_natDegree
  rw [maskNorm,deg]
  simp only [mix,m3,m2,m1,m0,map_neg,C_0,C_1,zero_mul,zero_add,one_mul]
  simp only [plasticMask,show 2*t=t*2 by omega,show 3*t=t*3 by omega,pow_mul]
  ring

theorem short_no_cubic {A B : Poly} {t : ℕ} (S : Single A B t) (orient : t<A.natDegree-t)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=3) : False := by
  let u:=A.coeff t
  let m:=minpoly ℤ u
  let P:=unitMask A
  let F:=intMask (A*B).support
  have mon : m.Monic:=minpoly.monic (factor_integral S.ma S.mb S.bits t)
  obtain ⟨m0,m1,m2,_,big⟩:=cubic_coefficients deg mon (minpoly.aeval ℤ u) S.positive S.below
    (short_actual_trace S (k:=1) deg orient) (short_actual_second S (k:=0) deg orient)
  obtain ⟨pm,_,p0,_⟩:=mask_data S
  obtain ⟨D,e,d0,fb,gb⟩:=normalized_masks S
  have form:=norm_of_plastic deg mon m0 m1 m2
  change F=maskNorm m P t*D at e
  rw [form] at e
  change bitZ (maskNorm m P.reverse (A.natDegree-t)*D) at gb
  rw [form] at gb
  let Q:=(units A).erase 0
  have endp:=S.ends
  have occ : A.natDegree∈Q:=mem_erase.mpr ⟨by omega,mem_units.mpr S.ma.coeff_natDegree⟩
  let a:=Q.min' ⟨_,occ⟩
  have ⟨ap,au⟩:=mem_erase.mp (show a∈Q from min'_mem _ _)
  have least (i) (h : i∈units A) (nz : i≠0) : a≤i:=min'_le _ i (mem_erase.mpr ⟨nz,h⟩)
  have uone:=mem_units.mp au
  have ne : a≠t:=by intro eq;exact S.fraction.2 (eq ▸ uone)
  by_cases shallow : t<a
  · have bound:=(long_first_unit S au shallow least).2
    linarith only [bound,big]
  have early (i) (pos : 0<i) (lt : i<a) : P.coeff i=0:=by
    change (unitMask A).coeff _=0
    rw [unitMask_coeff,if_neg]
    intro one;have :=least i (mem_units.mpr one) pos.ne';omega
  have at_a : (A*B).coeff a=1:=by
    have nz:=nonzero_sum A B S.ha S.hb (uone ▸ one_ne_zero) (S.b0 ▸ one_ne_zero)
    exact (S.bits a).resolve_left (by simpa using nz)
  have copy:=(S.least_unit_contact au ap least).2
  have nz : B.coeff (a+t)≠0:=copy ▸ S.fraction.1
  have jj : 2*t+a=t+(a+t):=by omega
  have xbit:=S.live (mem_support_iff.mpr nz)
  have fill (i) (val : (A*B).coeff i=1) : (plasticMask P t*D).coeff i=1:=by rw [←e];simp [F,mask_coeff,mem_support_iff,val]
  exact plastic_early_impossible orient (Nat.pos_of_ne_zero ap) (by omega) p0
    (by simpa only [coeff_zero_reverse] using pm) d0 (by simp [P,unitMask_coeff,uone]) early
    (unitMask_bits _) (reverse_bitZ (unitMask_bits _)) (e ▸ fb) gb (fill _ at_a)
    (fill _ (jj ▸ xbit)) (jj ▸ occupied_unit_zero S nz)

theorem normalized_degree_ge_four {A B : Poly} {t : ℕ} (S : Single A B t) :
    4≤(minpoly ℤ (A.coeff t)).natDegree := by
  obtain ⟨U,V,j,H,short,c⟩:=orient_single S
  rw [←c]
  have low:=single_degree_ge_three H
  by_contra! fail
  exact short_no_cubic H short (by omega)

end Green28R21
