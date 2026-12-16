import Projection32

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29 Green28R30
open FiniteDimensional
namespace Green28R32

structure Reading (B J : Poly) (j : ℕ) : Prop where
  early : Below J j
  top : J.coeff j=1
  empty : ∀ i, B.coeff i=0 → J.coeff i=0
  constant : ∀ i r, B.coeff i=B.coeff r → J.coeff i=J.coeff r

theorem previous {A B U V : Poly} {p k : ℕ} (H : Normalized A B)
    (L : Line A U V p) (tight : Tight B) (fk : Fresh B k) (pos : 0<k) :
    p≤k ∧ Fresh B (k-p) ∧ ∃ J, U*band B k=V*J ∧ Reading B J (k-p) := by
  obtain ⟨J,eq,empty,constant⟩:=project_class H L tight fk pos
  obtain ⟨lo,one,_⟩:=band_first fk
  have top : (V*J).coeff k=1:=by rw [←eq,at_unit L.u0 lo,one]
  have le : p≤k:=by
    by_contra! lt
    exact one_ne_zero (top.symm.trans (below_mul L.early (below_zero J) k (by omega)))
  have prev : Below J (k-p):=by
    apply below_cancel L.early (by rw [L.vp];exact one_ne_zero)
    rw [←eq,Nat.add_sub_of_le le]
    simpa only [zero_add] using below_mul (below_zero U) lo
  have atj : J.coeff (k-p)=1:=by
    have val:=first_mul L.early prev
    rw [Nat.add_sub_of_le le,top,L.vp,one_mul] at val
    exact val.symm
  refine ⟨le,⟨fun h=>one_ne_zero (atj.symm.trans (empty _ h)),?_⟩,J,eq,prev,atj,empty,constant⟩
  intro i hi e
  exact zero_ne_one ((prev i hi).symm.trans ((constant _ _ e).trans atj))

theorem fresh_chain {A B U V : Poly} {p k : ℕ} (H : Normalized A B)
    (L : Line A U V p) (tight : Tight B) (fk : Fresh B k) :
    p ∣ k ∧ (0<k → Fresh B p) := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    by_cases pos : 0<k
    · have mp:=L.pos
      obtain ⟨le,prev,_⟩:=previous H L tight fk pos
      obtain ⟨dvd,atp⟩:=ih (k-p) (by omega) prev
      refine ⟨?_,fun _=>?_⟩
      · simpa only [Nat.sub_add_cancel le] using dvd_add dvd (dvd_refl p)
      rcases le.eq_or_lt with e|e
      · exact e.symm ▸ fk
      exact atp (by omega)
    rw [show k=0 by omega]
    exact ⟨dvd_zero _,by omega⟩

theorem latest {A B U V : Poly} {p : ℕ} (H : Normalized A B)
    (L : Line A U V p) (tight : Tight B) (many : 2≤(weightValues B).card) :
    ∃ k, Fresh B k ∧ p<k ∧ ∀ i, Fresh B i → i≤k := by
  classical
  let S:=B.support.filter (Fresh B)
  have f0 : Fresh B 0:=⟨by rw [H.b0];exact one_ne_zero,fun i h=>by omega⟩
  have nn : S.Nonempty:=⟨0,mem_filter.mpr ⟨mem_support_iff.mpr f0.1,f0⟩⟩
  let k:=S.max' nn
  have le (i) (f : Fresh B i) : i≤k:=Finset.le_max' _ _ (mem_filter.mpr ⟨mem_support_iff.mpr f.1,f⟩)
  refine ⟨k,(mem_filter.mp (S.max'_mem nn)).2,?_,le⟩
  by_contra! small
  have sub : weightValues B⊆{B.coeff p}:=by
    intro x hx
    obtain ⟨i,hi,rfl⟩:=mem_image.mp hx
    obtain ⟨ne,no⟩:=mem_fracs.mp hi
    obtain ⟨j,_,fj,e⟩:=first_index ne
    have pos : 0<j:=by
      by_contra! h
      rw [show j=0 by omega,H.b0] at e
      exact no e.symm
    have eq : j=p:=le_antisymm ((le _ fj).trans small) (previous H L tight fj pos).1
    rw [mem_singleton,←eq];exact e.symm
  have bound:=card_le_card sub
  rw [card_singleton] at bound
  omega

theorem consecutive {p i j : ℕ} (di : p ∣ i) (dj : p ∣ j) (lt : i<j) : i+p≤j := by
  have bound:=Nat.le_of_dvd (Nat.sub_pos_of_lt lt) (Nat.dvd_sub lt.le dj di)
  omega

theorem separate_bands {B : Poly} {i j : ℕ} (fi : Fresh B i) (fj : Fresh B j) (lt : i<j) :
    ∀ n, (band B i).coeff n=0 ∨ (band B j).coeff n=0 := by
  intro n
  rw [band_read fi,band_read fj]
  by_cases e : B.coeff n=B.coeff i
  · exact Or.inr (if_neg (fun z=>fj.2 _ lt (e.symm.trans z)))
  exact Or.inl (if_neg e)

end Green28R32
