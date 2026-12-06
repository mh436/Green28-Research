import ThirdExclusion20
import RealExclusions20
import GoldenMass20

noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18 Green28R19
namespace Green28R20

theorem normalized_golden {A B : Poly} {t w} (P : Single A B t) (three : (weightValues B).card=3)
    (al : Alphabet (A.coeff t) w) (wt : w∈weightValues B)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w) :
    (A.coeff t)^2+A.coeff t=1 ∧ w=A.coeff t*(1-A.coeff t) := by
  obtain ⟨f,H⟩:=actual_families P three al wt all
  cases f with
  | first K => exact (no_first P three al wt all H).elim
  | golden => exact (no_third P three al wt all H).elim
  | second K =>
    have low:=H.1
    have eq : K=2:=by by_contra bad;exact no_second_large P three al wt all H (by omega)
    subst K
    have q:=H.2.1
    norm_num at q
    exact ⟨by linarith only [q],H.2.2⟩

theorem normalized_consequences {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3) :
    let u:=A.coeff t
    u^2+u=1 ∧ weightValues B={u,1-u,u*(1-u)} ∧ 55≤(A*B).support.card := by
  obtain ⟨w,al,wt,all⟩:=alphabet_of_three P three
  obtain ⟨q,co⟩:=normalized_golden P three al wt all
  have F : Family.Matches (A.coeff t) w (.second 2):=⟨by decide,by norm_num;linarith only [q],co⟩
  obtain ⟨l,r⟩:=normalized_sides P three al wt all F
  have total:=unit_sides_sum (show t∉units A from fun h=>P.fraction.2 (mem_units.mp h))
  change 3≤_ at l r
  obtain ⟨C⟩:=actual_mass P three al wt all
  have bound:=(golden_counts C al q co (by omega)).2.2.1
  obtain ⟨j,fj,ej⟩:=P.compensating
  have e1 : A.coeff t∈weightValues B:=mem_image.mpr ⟨j,fj,ej⟩
  have e2 : 1-A.coeff t∈weightValues B:=mem_image.mpr ⟨t,P.first_weight.1,P.first_weight.2.1⟩
  refine ⟨q,?_,by exact_mod_cast bound⟩
  ext x
  simp only [mem_insert,mem_singleton]
  rw [←co]
  exact ⟨all x,fun hx=>by rcases hx with rfl|rfl|rfl <;> assumption⟩

theorem unique_golden_spectrum {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (sole : fracs A={t}) (three : (weightValues B).card=3) :
    let u:=A.coeff t
    u^2+u=1 ∧ weightValues B={u,1-u,u*(1-u)} ∧ 55≤(A*B).support.card := by
  obtain ⟨a,b,U,V,su,sv,N⟩:=split_lowest ma mb ha hb bits
  have inj : Function.Injective (a+·):=fun _ _ e=>Nat.add_left_cancel e
  have one : (fracs A).card=1:=by rw [sole,card_singleton]
  rw [←su,fracs_shift,card_image_of_injective _ inj] at one
  obtain ⟨k,only⟩:=card_eq_one.mp one
  have et : a+k=t:=by simpa [←su,fracs_shift,only] using sole
  have ca : A.coeff t=U.coeff k:=by
    rw [←su,←et,coeff_X_pow_mul',if_pos (by omega),show a+k-a=k by omega]
  have prod : X^(a+b)*(U*V)=A*B:=by rw [←su,←sv,pow_add];ac_rfl
  rw [←sv,weightValues_shift] at three
  dsimp only
  rw [ca,←prod,Green28R16.card_support_shift,←sv,weightValues_shift]
  exact normalized_consequences (show Single U V k from ⟨N,only⟩) three

theorem four_values_through_54 {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (one : (fracs A).card=1) (small : (A*B).support.card≤54) : 4≤(weightValues B).card := by
  have three:=(single_fraction_obstructions ma mb ha hb bits one).2.1
  obtain ⟨t,ht⟩:=card_eq_one.mp one
  by_contra! few
  have big:=(unique_golden_spectrum ma mb ha hb bits ht (by omega)).2.2
  omega
end Green28R20
