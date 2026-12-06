import TrinomialCoordinates25
import Directional25

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R24
namespace Green28R25.Trio
variable {A B : Poly} {r d j : ℕ} (H : Trio A B r d)

structure Index (A B:Poly) (r d j:ℕ) : Prop where
  cap : j≤3
  entry : 0<j → j*r<2*d ∧ f A B (2*(d:ℤ)-(j:ℤ)*r)=1
  higher : ∀h:ℕ,j<h → h≤3 → f A B (2*(d:ℤ)-(h:ℤ)*r)=0

variable (L:Index A B r d j)
include H L

theorem trimmed (k:ℕ) :
    ∃P:ℤ[X],P.natDegree≤k+j ∧ aeval (A.coeff r) P=B.coeff (k*r+2*d) ∧
      P.coeff k=(-1:ℤ)^k*(f A B (2*(d:ℤ))+((k+1).choose 2:ℤ)) ∧
      (0<j → P.coeff (k+j)=(-1:ℤ)^(k+j)) := by
  obtain ⟨P,deg,ev,lo,cs⟩:=H.column_polynomial k
  refine ⟨P,natDegree_le_iff_coeff_eq_zero.mpr ?_,ev,lo,?_⟩
  · intro i hi
    by_cases fit:i≤k+3
    · have row:=cs (i-k) (by omega) (by omega)
      rw [show k+(i-k)=i by omega,L.higher (i-k) (by omega) (by omega),mul_zero] at row
      exact row
    exact coeff_eq_zero_of_natDegree_lt (by omega)
  · intro jp;rw [cs j jp L.cap,(L.entry jp).2,mul_one]

theorem column_rep (jp:0<j) (k:ℕ) :
    Rep (A.coeff r) (k+j) ((-1:ℤ)^(k+j)) (B.coeff (k*r+2*d)) :=by
  obtain ⟨P,deg,ev,_,top⟩:=H.trimmed L k
  exact ⟨P,deg,top jp,ev⟩

omit L in
theorem positive_row {k:ℕ} (kp:0<k) (kn:k<(minpoly ℤ (A.coeff r)).natDegree) :
    f A B ((k:ℤ)*r)=1 :=by
  have live:=mem_fracs.mp (fractional_rep H.S kp kn (pow_ne_zero _ (by decide)) (first_tower H.S k))
  apply H.full_at
  rw [b,←Nat.cast_mul,atZ_nat]
  exact lt_of_le_of_ne (H.S.hb _) (Ne.symm live.1)

theorem noninteger_difference (jp:0<j) {k:ℕ} (kp:0<k)
    (kn:k+j<(minpoly ℤ (A.coeff r)).natDegree) (z:ℤ) :
    B.coeff (k*r+2*d)≠B.coeff ((k+j)*r)+(z:ℝ) := by
  have hi:=factor_integral H.S.ma H.S.mb H.S.bits r
  have js:=L.cap
  have small:=(L.entry jp).1
  obtain ⟨P,dp,ep,cp,_⟩:=H.trimmed L k
  obtain ⟨U,du,eu,cu⟩:=H.actual_polynomial ((k+j)*r) (k+j) (by have :=H.S.ends.1;rw [Nat.succ_mul];omega)
  have e:=cu k (by omega) ((j:ℤ)*r) (by push_cast;ring) (by exact_mod_cast (show j*r<3*d by omega))
  have fj:=H.positive_row jp (by omega : j<(minpoly ℤ (A.coeff r)).natDegree)
  have neg : f A B ((j:ℤ)*r-2*d)=0:=atZ_neg _ (sub_neg.mpr (by exact_mod_cast small))
  rw [fj,H.offset_holes.2 j (by omega) js small,neg,mul_zero,mul_zero,sub_zero,add_zero,mul_one] at e
  have base:=H.column_rep L jp 0
  have live:=fractional_rep H.S (show 0<0+j by omega) (by omega) (pow_ne_zero _ (by decide)) base
  simp only [Nat.zero_mul,zero_add] at live
  have full:f A B (2*(d:ℤ))=1:=by
    apply H.full_at
    have nn:=lt_of_le_of_ne (H.S.hb _) (Ne.symm (mem_fracs.mp live).1)
    rw [b,show 2*(d:ℤ)=((2*d:ℕ):ℤ) by push_cast;ring,atZ_nat];exact nn
  intro eq
  have same:=polynomial_unique hi (dp.trans_lt kn)
    ((natDegree_add_le_of_degree_le du (show (C z).natDegree≤k+j by simp)).trans_lt kn)
    (show aeval (A.coeff r) P=aeval (A.coeff r) (U+C z) by simp [ep,eu,eq])
  have l:=congrArg (fun Q:ℤ[X]=>Q.coeff k) same
  change P.coeff k=(U+C z).coeff k at l
  rw [cp,full,coeff_add,e,coeff_C,if_neg (by omega),add_zero] at l
  have nz:(-1:ℤ)^k≠0:=pow_ne_zero _ (by decide)
  have pos:0<(k+1).choose 2:=Nat.choose_pos (by omega)
  have falseeq:1+((k+1).choose 2:ℤ)=1:=mul_left_cancel₀ nz (by simpa only [mul_one] using l)
  omega

omit L in
theorem unit_inputs :
    d∈units A ∧ d≠0 ∧ ∀i∈units A,i≠0 → d≤i :=by
  refine ⟨mem_units.mpr (H.dim ▸ H.S.ma.coeff_natDegree),by have:=H.rd;omega,?_⟩
  intro i iu ip
  by_contra! lt
  have v:=congrArg (fun P:ℤ[X]=>P.coeff i) H.mask
  change (unitMask A).coeff i=(1+X^d:ℤ[X]).coeff i at v
  simp [unitMask_coeff,mem_units.mp iu,coeff_one,coeff_X_pow,ip,show i≠d by omega,show d≠i by omega] at v

theorem labelled_extra (jp:0<j) {k:ℕ} (kp:0<k)
    (kn:k+j<(minpoly ℤ (A.coeff r)).natDegree) :
    Extra A B r d (k+j) := by
  obtain ⟨du,dp,dl⟩:=H.unit_inputs
  apply extra_at H.S du dp dl (by omega) kn (pow_ne_zero _ (by decide)) (H.column_rep L jp k)
  intro s eq
  have same:towerLead (k+j) false=towerLead (k+j) s:=eq
  have side:=lead_injective (k+j) same
  subst s
  simpa [loc] using H.noninteger_difference L jp kp kn 0

theorem empty_bound (zero:j=0) :
    3*(minpoly ℤ (A.coeff r)).natDegree-4≤(weightValues B).card :=by
  subst j
  obtain ⟨du,dp,dl⟩:=H.unit_inputs
  have extra (k) (kp:2≤k) (kn:k<(minpoly ℤ (A.coeff r)).natDegree):Extra A B r d k:=by
    obtain ⟨P,deg,ev,lo,_⟩:=H.trimmed L k
    have large:(2:ℕ).choose 2 < (k+1).choose 2 := by
      calc
        _ < (3:ℕ).choose 2 := by decide
        _ ≤ _ := Nat.choose_le_choose _ (by omega)
    have non:0≤f A B (2*(d:ℤ)):=by rcases H.fbit (2*(d:ℤ)) with e|e <;> omega
    have more:1<(k+1).choose 2:=by simpa using large
    exact big_lead H.S du dp dl (by omega) kn (by omega) ⟨P,by simpa using deg,lo,ev⟩
  have bnd:=interval_count H.S du dp dl (by decide : 0<2) extra
  have dg:=normalized_degree_ge_four H.S
  dsimp only at bnd;omega

end Green28R25.Trio
