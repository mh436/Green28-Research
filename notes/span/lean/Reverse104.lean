import Oriented104
import Final103
noncomputable section
open Polynomial Finset G103.Poly
namespace G104

variable {a : ℝ} {U V : ZP} {B : RP}

theorem nz0 {R : Type} [CommRing R] [Nontrivial R] {A : R[X]} (h : A.coeff 0=1) : A≠0 := by
  intro e;rw [e,coeff_zero] at h;exact zero_ne_one h

theorem act_degree (a : ℝ) (u : Bits U) (u0 : U.coeff 0=1)
    (dv : V.natDegree<U.natDegree) :
    (act a U V).natDegree=U.natDegree ∧ (act a U V).Monic := by
  have hh : (act a U V).natDegree≤U.natDegree := by
    apply (natDegree_add_le _ _).trans
    exact max_le (natDegree_map_le _ _) ((natDegree_C_mul_le _ _).trans ((natDegree_map_le _ _).trans dv.le))
  have v : (act a U V).coeff U.natDegree=1 := by
    rw [realAct,coeff_eq_zero_of_natDegree_lt dv,(mono_of_bit u (nz0 u0)).coeff_natDegree]
    simp
  exact ⟨le_antisymm hh (le_natDegree_of_ne_zero (v.trans_ne one_ne_zero)),
    monic_of_natDegree_le_of_coeff_eq_one _ hh v⟩

theorem flip_act (a : ℝ) (D : ℕ) (U V : ZP) :
    act a (reflect D U) (reflect D V) = reflect D (act a U V) := by
  ext i
  rw [realAct,coeff_reflect,coeff_reflect,coeff_reflect,realAct]

theorem nonzero_reverse {V : ZP} (nv : V ≠ 0) (D : ℕ) : reflect D V≠0 := by
  intro h
  have f := twice D V
  rw [h,reflect_zero] at f
  exact nv f.symm

theorem ends {V : ZP} (u : Bits U) (u0 : U.coeff 0=1)
    (dv : V.natDegree<U.natDegree) (v0 : V.coeff 0=0) :
    (reflect U.natDegree U).natDegree=U.natDegree ∧
    (reflect U.natDegree U).coeff 0=1 ∧ (reflect U.natDegree V).coeff 0=0 ∧
    (reflect U.natDegree V).natDegree < (reflect U.natDegree U).natDegree := by
  have d : (reflect U.natDegree U).natDegree=U.natDegree := by
    apply le_antisymm (reflected_le le_rfl)
    apply le_natDegree_of_ne_zero
    rw [coeff_reflect,revAt_le le_rfl,Nat.sub_self,u0];exact one_ne_zero
  rw [d,coeff_reflect,coeff_reflect,revAt_zero,(mono_of_bit u (nz0 u0)).coeff_natDegree,
      coeff_eq_zero_of_natDegree_lt dv]
  refine ⟨rfl,rfl,rfl,lt_of_le_of_ne (reflected_le dv.le) ?_⟩
  intro he
  have h : (reflect U.natDegree V).leadingCoeff=0 := by
    rw [leadingCoeff,he,coeff_reflect,revAt_le le_rfl,Nat.sub_self,v0]
  have hn := leadingCoeff_eq_zero.mp h
  rw [hn,natDegree_zero] at he
  omega

theorem Input.reverse (c : Input a U V B) :
    Input a (reflect U.natDegree U) (reflect U.natDegree V) B.reverse := by
  obtain ⟨d,o,z,l⟩ := ends c.hu c.u c.dv c.v
  obtain ⟨ad,ma⟩ := act_degree a c.hu c.u c.dv
  have lead := c.bin (act a U V*B).natDegree
  rw [←leadingCoeff,leadingCoeff_mul,ma.leadingCoeff,one_mul] at lead
  have mb : B.leadingCoeff=1 := lead.resolve_left (leadingCoeff_ne_zero.mpr (nz0 c.b))
  refine ⟨c.pos,c.lt,?_,?_,nonzero_reverse c.nv _,l,o,z,?_,?_,?_⟩
  · intro i;rw [coeff_reflect];apply c.hu
  · intro i;rw [coeff_reflect];apply c.hv
  · intro i;rw [coeff_reverse];apply c.hb
  · rw [coeff_reverse,revAt_zero];exact mb
  · rw [flip_act,←ad,←Polynomial.reverse,←reverse_mul_of_domain]
    intro i;rw [coeff_reverse];apply c.bin

theorem first_one (b : Bits V) (nv : V≠0) : ∃ p, V.coeff p=1 ∧ Low p V := by
  have h : V.support.Nonempty := support_nonempty.mpr nv
  refine ⟨V.support.min' h, (b _).resolve_left (mem_support_iff.mp (min'_mem _ _)),?_⟩
  intro i hi
  by_contra ne
  exact not_le.mpr hi (min'_le _ _ (mem_support_iff.mpr ne))

theorem from_relation (c : Input a U V B) {t m l : ℤ}
    (rel : a^3-t*a^2+m*a+l=0) (ind : Indep a) : a^3+a=1 := by
  obtain ⟨p,vp,hp⟩ := first_one c.hv c.nv
  obtain ⟨q,vq,hq⟩ := first_one c.reverse.hv c.reverse.nv
  rcases le_total p q with le|le
  · exact oriented c rel ind (as_int c.bin) (mask_bits _) vp hp (hq.mono le)
  apply oriented c.reverse rel ind (as_int c.reverse.bin) (mask_bits _) vq hq
  rw [(ends c.hu c.u c.dv c.v).1,twice]
  exact hp.mono le
end G104
