import Split110
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit
namespace G110
variable {U V W : ZP} {p q n d i j S : ℕ}

def Heavy (U : ZP) (c m : ℕ) : Prop :=
  0<c ∧ c<m ∧ U.natDegree=2*m ∧
    (∀ t, U.coeff t=1 ↔ t=0 ∨ t=c ∨ t=m ∨ t=2*m-c ∨ t=2*m)

theorem heavy (sym : U=reflect U.natDegree U) (bits : Bits U) (one : U.coeff 0=1)
    (five : U.support.card=5) : ∃ c m, Heavy U c m := by
  let D := U.natDegree
  have rev (t : ℕ) (v : U.coeff t=1) : U.coeff (D-t)=1 := by
    have le : t≤D := le_natDegree_of_ne_zero (v.trans_ne one_ne_zero)
    have z := congrArg (fun P : ZP => P.coeff (D-t)) sym
    change U.coeff (D-t)=(reflect D U).coeff (D-t) at z
    rw [coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self le] at z
    exact z.trans v
  have mid (t : ℕ) (v : t∈U.support) : U.coeff t=1 ∧ t≤D :=
    ⟨(bits _).resolve_left (mem_support_iff.mp v),le_natDegree_of_ne_zero (mem_support_iff.mp v)⟩
  obtain ⟨c,cp,cs,hc⟩ : ∃ c, 0<c ∧ 2*c<D ∧ U.coeff c=1 := by
    by_contra! z
    have sub : U.support ⊆ ({0,D/2,D} : Finset ℕ) := by
      intro t h
      obtain ⟨v,l⟩ := mid t h
      have h1 := z t
      have h2 := z (D-t)
      have := rev t v
      simp only [mem_insert,mem_singleton]
      by_cases lt : 0<t ∧ 2*t<D
      · exact False.elim (h1 lt.1 lt.2 v)
      by_cases rt : 0<D-t ∧ 2*(D-t)<D
      · exact False.elim (h2 rt.1 rt.2 this)
      omega
    have h := card_le_card sub
    have a := card_insert_le 0 ({D/2,D} : Finset ℕ)
    have b := card_insert_le (D/2) ({D} : Finset ℕ)
    rw [card_singleton] at b
    omega
  have side (t : ℕ) (v : U.coeff t=1) (l : 2*t<D) : t=0 ∨ t=c := by
    by_contra! z
    rcases lt_or_gt_of_ne z.2 with lt|gt
    · exact sole sym five.le one (by omega) lt cs v hc
    exact sole sym five.le one cp gt l hc v
  have all (t : ℕ) (v : U.coeff t=1) : t=0 ∨ t=c ∨ 2*t=D ∨ t=D-c ∨ t=D := by
    have le : t≤D := le_natDegree_of_ne_zero (v.trans_ne one_ne_zero)
    rcases lt_trichotomy (2*t) D with l|l|l
    · have := side t v l;omega
    · omega
    have := side (D-t) (rev t v) (by omega)
    omega
  obtain ⟨m,me,hm⟩ : ∃ m, 2*m=D ∧ U.coeff m=1 := by
    by_contra! z
    have sub : U.support ⊆ ({0,c,D-c,D} : Finset ℕ) := by
      intro t h
      have v := (mid t h).1
      have q := all t v
      have ne : 2*t≠D := fun he => z t he v
      simp only [mem_insert,mem_singleton];omega
    have h := card_le_card sub
    have a := card_insert_le 0 ({c,D-c,D} : Finset ℕ)
    have b := card_insert_le c ({D-c,D} : Finset ℕ)
    have y := card_insert_le (D-c) ({D} : Finset ℕ)
    rw [card_singleton] at y
    omega
  refine ⟨c,m,cp,by omega,me.symm,fun t => ⟨fun v => ?_,?_⟩⟩
  · have := all t v;omega
  rw [me]
  rintro (rfl|rfl|rfl|rfl|rfl)
  · exact one
  · exact hc
  · exact hm
  · exact rev _ hc
  · simpa using rev _ one
end G110
#check G110.heavy
#print axioms G110.heavy
