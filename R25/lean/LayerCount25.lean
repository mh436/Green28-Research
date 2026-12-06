import ValueCatalogue24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R24
namespace Green28R25

/-- A value of degree k, distinct from both actual basic values in that layer. -/
def ExtraIn (A B : Poly) (r a k : ℕ) (T : Finset ℝ) : Prop :=
  ∃v∈T, ∃c:ℤ,c≠0 ∧ Rep (A.coeff r) k c v ∧
    ∀s:Bool,v≠B.coeff (loc r a k s)

abbrev Extra (A B : Poly) (r a k : ℕ) := ExtraIn A B r a k (weightValues B)

theorem count_in {A B : Poly} {r a : ℕ} (S : Single A B r) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (J : Finset ℕ)
    (rangeJ : ∀k∈J,0<k ∧ k<(minpoly ℤ (A.coeff r)).natDegree)
    (T : Finset ℝ) (included : ∀k,0<k → k<(minpoly ℤ (A.coeff r)).natDegree → ∀s:Bool,B.coeff (loc r a k s)∈T)
    (extra : ∀k∈J,ExtraIn A B r a k T) :
    2*((minpoly ℤ (A.coeff r)).natDegree-1)+J.card≤T.card := by
  classical
  let n:=(minpoly ℤ (A.coeff r)).natDegree
  let u:=A.coeff r
  let old:=Fin (n-1) × Bool
  let k (i:old):=i.1.val+1
  have pos (i:old):0<k i:=Nat.succ_pos _
  have low (i:old):k i<n:=by have :=i.1.isLt;dsimp [k];omega
  let base (i:old):ℝ:=B.coeff (loc r a (k i) i.2)
  have rep (i:old):Rep u (k i) (towerLead (k i) i.2) (base i):=tower_rep S au ap least _ _
  let v (j:↥J):=Classical.choose (extra j j.property)
  have sv (j:↥J):=Classical.choose_spec (extra j j.property)
  let c (j:↥J):=Classical.choose (sv j).2
  have sc (j:↥J):=Classical.choose_spec (sv j).2
  let target : old ⊕ ↥J → ↥T := Sum.elim
    (fun i=>⟨base i,included _ (pos i) (low i) _⟩)
    (fun j=>⟨v j,(sv j).1⟩)
  have hi:=factor_integral S.ma S.mb S.bits r
  have mixed (i:old) (j:↥J) : base i≠v j:=by
    intro e
    have rr:=rep i
    rw [e] at rr
    have tag:=degrees_and_leads hi (low i) (rangeJ j j.property).2 (lead_nonzero (pos i) _) (sc j).1 rr (sc j).2.1
    have same:k i=j.val:=congrArg Prod.fst tag
    apply (sc j).2.2 i.2
    change v j=B.coeff (loc r a j.val i.2)
    rw [←same];exact e.symm
  have inj:Function.Injective target:=by
    intro x y eq
    have ev:=congrArg Subtype.val eq
    cases x with
    | inl i =>
      cases y with
      | inl j =>
        change base i=base j at ev
        have rr:=rep i
        rw [ev] at rr
        have tags:=degrees_and_leads hi (low i) (low j) (lead_nonzero (pos i) _) (lead_nonzero (pos j) _) rr (rep j)
        have same:k i=k j:=congrArg Prod.fst tags
        have coef:towerLead (k i) i.2=towerLead (k j) j.2:=congrArg Prod.snd tags
        rw [same] at coef
        exact congrArg Sum.inl (Prod.ext (Fin.ext (Nat.add_right_cancel same)) (lead_injective _ coef))
      | inr j => exact (mixed i j ev).elim
    | inr i =>
      cases y with
      | inl j => exact (mixed j i ev.symm).elim
      | inr j =>
        change v i=v j at ev
        have rr:Rep u i.val (c i) (v i):=(sc i).2.1
        rw [ev] at rr
        have tags:=degrees_and_leads hi (rangeJ i i.property).2 (rangeJ j j.property).2
          (sc i).1 (sc j).1 rr (sc j).2.1
        exact congrArg Sum.inr (Subtype.ext (congrArg Prod.fst tags))
  simpa [old,n,Fintype.card_prod,Nat.mul_comm] using Fintype.card_le_of_injective target inj

theorem extra_count {A B : Poly} {r a : ℕ} (S : Single A B r) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (J : Finset ℕ)
    (rangeJ : ∀k∈J,0<k ∧ k<(minpoly ℤ (A.coeff r)).natDegree)
    (extra : ∀k∈J,Extra A B r a k) :
    2*((minpoly ℤ (A.coeff r)).natDegree-1)+J.card≤(weightValues B).card :=
  count_in S au ap least J rangeJ _ (fun k kp kn s=>mem_image_of_mem _
    (fractional_rep S kp kn (lead_nonzero kp _) (tower_rep S au ap least k s))) extra

theorem extra_at {A B : Poly} {r a k i : ℕ} {c : ℤ} (S : Single A B r)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (kp : 0<k) (kn : k<(minpoly ℤ (A.coeff r)).natDegree) (nz : c≠0)
    (rep : Rep (A.coeff r) k c (B.coeff i))
    (different : ∀s:Bool,c=towerLead k s → B.coeff i≠B.coeff (loc r a k s)) :
    Extra A B r a k := by
  refine ⟨_,mem_image_of_mem _ (fractional_rep S kp kn nz rep),c,nz,rep,?_⟩
  intro s eq
  have other:=tower_rep S au ap least k s
  rw [←eq] at other
  exact different s (rep_unique (factor_integral S.ma S.mb S.bits r) kn rep other) eq

theorem big_lead {A B : Poly} {r a k i : ℕ} {c : ℤ} (S : Single A B r)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (kp : 0<k) (kn : k<(minpoly ℤ (A.coeff r)).natDegree) (big : 1<c)
    (rep : Rep (A.coeff r) k ((-1:ℤ)^k*c) (B.coeff i)) : Extra A B r a k := by
  have sign : (-1:ℤ)^k≠0:=pow_ne_zero _ (by decide)
  apply extra_at S au ap least kp kn (mul_ne_zero sign (by omega)) rep
  intro s eq
  cases s
  · change (-1:ℤ)^k*c=(-1:ℤ)^k at eq
    have : c=1:=mul_left_cancel₀ sign (by simpa using eq)
    omega
  · change (-1:ℤ)^k*c= -((k:ℤ)*(-1:ℤ)^k) at eq
    have : c= -(k:ℤ):=mul_left_cancel₀ sign (by rw [eq];ring)
    omega

end Green28R25
