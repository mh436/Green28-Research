import TwoTowers22

noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R21
namespace Green28R22

def towerLead (k : ℕ) (right : Bool) : ℤ :=
  if right then -((k:ℤ)*(-1:ℤ)^k) else (-1:ℤ)^k

theorem lead_nonzero {k : ℕ} (pos : 0<k) (side : Bool) : towerLead k side≠0 := by
  have h : (k:ℤ)≠0:=by exact_mod_cast pos.ne'
  cases side <;> simp [towerLead,h]

theorem lead_injective (k : ℕ) : Function.Injective (towerLead k) := by
  have nz : ((k:ℤ)+1)*(-1:ℤ)^k≠0:=mul_ne_zero (by omega) (pow_ne_zero _ (by decide))
  have diff : -((k:ℤ)*(-1:ℤ)^k)≠(-1:ℤ)^k:=by
    intro e;apply nz;rw [add_mul,one_mul];linarith only [e]
  intro a b eq
  cases a <;> cases b <;> simp_all [towerLead,Ne.symm diff]

theorem normalized_spectrum {A B : Poly} {t : ℕ} (S : Single A B t) :
    2*((minpoly ℤ (A.coeff t)).natDegree-1)≤(weightValues B).card := by
  classical
  let n:=(minpoly ℤ (A.coeff t)).natDegree
  have hi:=factor_integral S.ma S.mb S.bits t
  have dg : 4≤n:=normalized_degree_ge_four S
  let J:=(units A).erase 0
  have ends:=S.ends
  have occ : A.natDegree∈J:=mem_erase.mpr ⟨by omega,mem_units.mpr S.ma.coeff_natDegree⟩
  let a:=J.min' ⟨_,occ⟩
  obtain ⟨ap,au⟩:=mem_erase.mp (show a∈J from min'_mem _ _)
  have least (i) (h : i∈units A) (nz : i≠0) : a≤i:=min'_le _ i (mem_erase.mpr ⟨nz,h⟩)
  let I:=Fin (n-1) × Bool
  let layer (i:I):=i.1.val+1
  let loc (i:I):=layer i*t+(if i.2 then a else 0)
  have pos (i:I) : 0<layer i:=Nat.succ_pos _
  have small (i:I) : layer i<n:=by have :=i.1.isLt;dsimp [layer];omega
  have term (i:I) : Rep (A.coeff t) (layer i) (towerLead (layer i) i.2) (B.coeff (loc i)):=by
    cases e : i.2
    · simpa only [towerLead,loc,e,Bool.false_eq_true,if_false,add_zero] using first_tower S (layer i)
    · simpa only [towerLead,loc,e,if_true] using second_tower S au ap least (layer i)
  let value (i:I) : ↥(weightValues B):=⟨B.coeff (loc i),mem_image_of_mem _
    (fractional_rep S (pos i) (small i) (lead_nonzero (pos i) _) (term i))⟩
  have no_ascent (i j:I) (asc : layer i<layer j) (eq : value i=value j) : False:=by
    have ev : B.coeff (loc i)=B.coeff (loc j):=congrArg Subtype.val eq
    have r:=rep_lift (term i) asc
    rw [ev] at r
    exact lead_nonzero (pos j) _ (rep_unique hi (small j) (term j) r)
  have inj : Function.Injective value:=by
    intro i j equal
    have same : layer i=layer j:=by
      rcases lt_trichotomy (layer i) (layer j) with h|h|h
      · exact (no_ascent _ _ h equal).elim
      · exact h
      · exact (no_ascent _ _ h equal.symm).elim
    have ri:=term i
    have ev : B.coeff (loc i)=B.coeff (loc j):=congrArg Subtype.val equal
    rw [ev,same] at ri
    have side:=lead_injective (layer j) (rep_unique hi (small j) ri (term j))
    apply Prod.ext
    · apply Fin.ext;exact Nat.add_right_cancel same
    · exact side
  have bound:=Fintype.card_le_of_injective value inj
  simpa [I,Fintype.card_prod,Nat.mul_comm,n] using bound

/-- Distinct real fractional values on the opposite side of an arbitrary monic,
    nonnegative binary factorization with one fractional position. -/
theorem single_fraction_spectrum {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t}) :
    2*((minpoly ℚ (A.coeff t)).natDegree-1)≤(weightValues B).card := by
  obtain ⟨U,V,j,S,c,w⟩:=normalize_single ma mb ha hb bits sole
  rw [rational_min_degree (factor_integral ma mb bits t),←c,←w]
  exact normalized_spectrum S

theorem six_fractional_values {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (one : (fracs A).card=1) :
    6≤(weightValues B).card := by
  obtain ⟨t,sole⟩:=card_eq_one.mp one
  have cap:=single_fraction_spectrum ma mb ha hb bits sole
  have dg:=(single_fraction_degree ma mb ha hb bits sole).1
  omega

end Green28R22
