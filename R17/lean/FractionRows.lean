import PositiveControl
import Mathlib.Algebra.BigOperators.NatAntidiagonal

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R13.Examples
namespace Green28R17

def units (P : Poly) : Finset Nat := P.support.filter (fun i=>P.coeff i=1)
def fracs (P : Poly) : Finset Nat := P.support.filter (fun i=>P.coeff i≠1)
def fiber (U S : Finset Nat) (n : Nat) := S.filter (fun j=>j≤n ∧ n-j∈U)

theorem mem_units {P : Poly} {i} : i∈units P ↔ P.coeff i=1 := by
  simp only [units,mem_filter,mem_support_iff]
  exact ⟨And.right,fun e=>⟨by rw [e]; exact one_ne_zero,e⟩⟩

theorem mem_fracs {P : Poly} {i} : i∈fracs P ↔ P.coeff i≠0 ∧ P.coeff i≠1 := by
  simp [fracs,mem_support_iff]

theorem parts (P : Poly) : units P∪fracs P=P.support := by
  ext i; simp [units,fracs]; tauto

theorem parts_disjoint (P : Poly) : Disjoint (units P) (fracs P) :=
  disjoint_left.mpr (fun _ h k=>(mem_fracs.mp k).2 (mem_units.mp h))

theorem eval_weights (P : Poly) : P.eval 1=(units P).card+∑ j∈fracs P,P.coeff j := by
  classical
  rw [Polynomial.eval_eq_sum,Polynomial.sum_def,←parts P,Finset.sum_union (parts_disjoint P)]
  simp only [one_pow,mul_one]
  congr 1
  calc
    _=∑ _i∈units P,(1:ℝ) := sum_congr rfl (fun _ h=>mem_units.mp h)
    _=_ := by simp

theorem binary_mass {P : Poly} (h : Binary P) : (P.support.card:ℝ)=P.eval 1 := by
  rw [Polynomial.eval_eq_sum,Polynomial.sum_def]
  simp only [one_pow,mul_one]
  symm
  calc
    _=∑ _i∈P.support,(1:ℝ) := sum_congr rfl (fun i hi=>(h i).resolve_left (mem_support_iff.mp hi))
    _=_ := by simp

theorem mem_fiber {U S : Finset Nat} {n j} : j∈fiber U S n ↔ j∈S ∧ ∃ a∈U,a+j=n := by
  simp only [fiber,mem_filter]
  constructor
  · rintro ⟨h,le,atU⟩; exact ⟨h,_,atU,by omega⟩
  · rintro ⟨h,a,hu,e⟩; exact ⟨h,by omega,by rwa [show n-j=a by omega]⟩

private theorem columns (A B : Poly) (n : Nat) :
    (A*B).coeff n=∑ j∈B.support,if j≤n then B.coeff j*A.coeff (n-j) else 0 := by
  classical
  rw [mul_comm A B,coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j=>B.coeff i*A.coeff j)]
  rw [←Finset.sum_filter]
  apply (sum_subset (s₁:=(B.support.filter (fun j=>j≤n))) (s₂:=range (n+1))
    (fun j h=>mem_range.mpr (by have := (mem_filter.mp h).2; omega)) ?_).symm
  intro j hj miss
  have notmem : j∉B.support := fun h=>miss (mem_filter.mpr ⟨h,by have := mem_range.mp hj; omega⟩)
  have z : B.coeff j=0 := not_ne_iff.mp (fun h=>notmem (mem_support_iff.mpr h))
  simp [z]

structure Single (A B : Poly) (t : Nat) extends Normalized A B : Prop where
  sole : fracs A={t}

namespace Single
variable {A B : Poly} {t : Nat} (H : Single A B t)
include H

theorem fraction : A.coeff t≠0 ∧ A.coeff t≠1 := mem_fracs.mp (by rw [H.sole];simp)
theorem positive : 0<A.coeff t := lt_of_le_of_ne (H.ha _) H.fraction.1.symm
theorem below : A.coeff t<1 := lt_of_le_of_ne (H.toNormalized.ua _) H.fraction.2
theorem away {a : Nat} (ne : a≠t) (nz : A.coeff a≠0) : A.coeff a=1 := by
  by_contra h
  have m:=mem_fracs.mpr (And.intro nz h)
  rw [H.sole,mem_singleton] at m
  exact ne m
theorem decomposition : A=ofSet (units A)+monomial t (A.coeff t) := by
  ext i; rw [coeff_add,ofSet_coeff,coeff_monomial]
  by_cases e : i=t
  · subst i; simp [mem_units,H.fraction.2]
  · by_cases nz : A.coeff i=0
    · simp [mem_units,nz,Ne.symm e]
    · simp [mem_units,H.away e nz,Ne.symm e]

theorem read_class (n : Nat) :
    (A*B).coeff n=(∑ j∈fiber (units A) B.support n,B.coeff j)+
        (if t≤n then A.coeff t*B.coeff (n-t) else 0) := by
  classical
  conv_lhs => rw [H.decomposition,add_mul,coeff_add,columns,← C_mul_X_pow_eq_monomial,
    mul_assoc,coeff_C_mul,coeff_X_pow_mul']
  rw [fiber,Finset.sum_filter]
  congr 1
  · apply sum_congr rfl
    intro j _
    rw [ofSet_coeff]; split_ifs <;> simp_all
  · split_ifs <;> simp_all

theorem live {j} (hj : j∈B.support) : (A*B).coeff (t+j)=1 :=
  (H.bits _).resolve_left (nonzero_sum A B H.ha H.hb H.fraction.1 (mem_support_iff.mp hj))

theorem contact_set {z} (hz : z∈B.support) :
    fiber (units A) B.support (t+z)=fiber (units A) (fracs B) (t+z) := by
  ext j; rw [mem_fiber,mem_fiber]
  constructor
  · rintro ⟨hb,a,ha,eq⟩
    refine ⟨mem_fracs.mpr ⟨mem_support_iff.mp hb,?_⟩,_,ha,eq⟩
    intro unit
    have u:=unit_pair_unique A B H.ha H.hb H.bits a j t z (mem_units.mp ha) unit H.fraction.1 (mem_support_iff.mp hz) eq.symm
    exact H.fraction.2 (u ▸ mem_units.mp ha)
  · rintro ⟨hf,h⟩;exact ⟨mem_support_iff.mpr (mem_fracs.mp hf).1,h⟩

theorem equation {z} (hz : z∈B.support) :
    (∑ j∈fiber (units A) (fracs B) (t+z),B.coeff j)+A.coeff t*B.coeff z=1 := by
  have eq:=H.read_class (t+z)
  rw [H.live hz,H.contact_set hz,if_pos (by omega),show t+z-t=z by omega] at eq
  exact eq.symm

theorem groups_disjoint {z w} (hz : z∈units B) (hw : w∈units B) (ne : z≠w) :
    Disjoint (fiber (units A) (fracs B) (t+z)) (fiber (units A) (fracs B) (t+w)) := by
  apply disjoint_left.mpr
  intro j hj hj'
  obtain ⟨_,a,ha,e⟩:=mem_fiber.mp hj
  obtain ⟨_,b,hb,f⟩:=mem_fiber.mp hj'
  have same:=unit_pair_unique A B H.ha H.hb H.bits a w b z (mem_units.mp ha) (mem_units.mp hw)
    (mem_support_iff.mp (mem_filter.mp hb).1) (mem_support_iff.mp (mem_filter.mp hz).1) (by omega)
  omega
end Single
end Green28R17
