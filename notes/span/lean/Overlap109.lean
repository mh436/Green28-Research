import Cross109
noncomputable section
open Polynomial Finset G103.Poly G104 G105
namespace G109
variable {U V W : ZP} {s t i : ℕ}

/-- Reverse the two interacting products, exchanging which light mask
    supplies the actual row. No reversal of a common factor is assumed. -/
theorem both (d : Bridge U V U W) (hs : First s V) (_ht : First t W)
    (v : V.coeff i=1) (w : W.coeff i=1) : 3*s ≤ i ∧ i+3*s≤U.natDegree := by
  refine ⟨cross d.f.raw d.f.ind d.f.cubic hs d.h.raw.hv d.h.raw.dv.le d.f.flip v w,?_⟩
  let D := U.natDegree
  have iw : i≤D := (le_natDegree_of_ne_zero (w.trans_ne one_ne_zero)).trans d.h.raw.dv.le
  obtain ⟨dr,or',ow,dw'⟩ := ends d.h.raw.hu d.h.raw.u d.h.raw.dv d.h.raw.v
  have l : Input d.f.a (reflect D U) (reflect D W) d.f.B :=
    ⟨d.f.raw.pos,d.f.raw.lt,revbits d.h.raw.hu _,revbits d.h.raw.hv _,
      nonzero_reverse d.h.raw.nv _,dw',or',ow,d.f.raw.hb,d.f.raw.b,d.f.flip⟩
  obtain ⟨j,hj⟩ := existsFirst l.hv l.v l.nv
  have f := gapTop d.h.raw.hv d.h.raw.nv d.h.raw.dv.le hj
  have k := d.rev.width hs
  have j0 : j=s := by omega
  subst j
  have flip : Bin (act d.f.a (reflect (reflect D U).natDegree (reflect D U))
       (reflect (reflect D U).natDegree (reflect D V))*d.f.B) := by
    dsimp only [D];rw [dr,twice,twice];exact d.f.raw.bin
  have bv : (reflect D V).natDegree ≤ (reflect D U).natDegree :=
    (ends d.f.raw.hu d.f.raw.u d.f.raw.dv d.f.raw.v).2.2.2.le
  have h := cross (i:=D-i) l d.f.ind d.f.cubic hj (revbits d.f.raw.hv D) bv flip
    (by rw [coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self iw,w])
    (by rw [coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self iw,v])
  omega

theorem zone (d : Bridge U V U W) (hs : First s V) (ht : First t W)
    (v : i∈V.support) (w : i∈W.support) :
    3*max s t≤i ∧ i+3*max s t≤U.natDegree := by
  have c := (d.f.raw.hv i).resolve_left (mem_support_iff.mp v)
  have e := (d.h.raw.hv i).resolve_left (mem_support_iff.mp w)
  have h := both d hs ht c e
  have k := both d.rev ht hs e c
  omega

def middle (U : ZP) (p : ℕ) :=
  U.support.filter (fun i => p≤i ∧ i+p≤U.natDegree)

def Packed (U V : ZP) (p : ℕ) : Prop :=
  2*V.support.card + max U.support.card (2*p+(middle U p).card) ≤ U.natDegree+1

theorem packing (d : Bridge U V U W) (hs : First s V) (ht : First t W)
    (lt : U.natDegree<6*max s t) : Packed U V (min s t) := by
  have dis : Disjoint V.support W.support := by
    apply Finset.disjoint_left.mpr
    intro i v w
    have := zone d hs ht v w
    omega
  let p := min s t
  let N := V.support ∪ W.support
  have e : N.card=2*V.support.card := by
    change (V.support ∪ W.support).card=2*V.support.card
    rw [card_union_of_disjoint dis,d.size];omega
  have heavy : Disjoint N U.support := by
    apply Finset.disjoint_left.mpr
    intro i z u
    have h := (d.f.raw.hu i).resolve_left (mem_support_iff.mp u)
    rcases mem_union.mp z with l|r
    · exact mem_support_iff.mp l (heavyOnly d.f.raw h)
    · exact mem_support_iff.mp r (heavyOnly d.h.raw h)
  have lo : ∀ i∈N, p≤i ∧ i+p≤U.natDegree := by
    intro i hi
    have f := d.width ht
    have g := d.rev.width hs
    rcases mem_union.mp hi with l|r
    · have n := mem_support_iff.mp l
      have ll : s≤i := le_of_not_gt (fun h => n (hs.low i h))
      have := le_natDegree_of_ne_zero n
      omega
    · have n := mem_support_iff.mp r
      have ll : t≤i := le_of_not_gt (fun h => n (ht.low i h))
      have := le_natDegree_of_ne_zero n
      omega
  have z := lo s (mem_union.mpr (Or.inl (mem_support_iff.mpr (hs.at_s.trans_ne one_ne_zero))))
  have all : N ∪ U.support ⊆ range (U.natDegree+1) := by
    intro i hi
    apply mem_range.mpr
    rcases mem_union.mp hi with l|r
    · have := lo i l;omega
    · exact Nat.lt_succ_of_le (le_natDegree_of_ne_zero (mem_support_iff.mp r))
  have f := card_le_card all
  rw [card_union_of_disjoint heavy,e,card_range] at f
  have small : Disjoint N (middle U p) := disjoint_of_subset_right (filter_subset _ _) heavy
  let M := N ∪ middle U p
  have hi : ∀ i∈M, p≤i ∧ i+p≤U.natDegree := by
    intro i h
    rcases mem_union.mp h with l|r
    · exact lo i l
    · exact (mem_filter.mp r).2
  have top : M ∪ range p ⊆ range (U.natDegree+1-p) := by
    intro i h
    apply mem_range.mpr
    rcases mem_union.mp h with l|r
    · have := hi i l;omega
    · have := mem_range.mp r;omega
  have empty : Disjoint M (range p) := by
    apply Finset.disjoint_left.mpr
    intro i h r
    exact not_lt.mpr (hi i h).1 (mem_range.mp r)
  have b := card_le_card top
  rw [card_union_of_disjoint empty,card_range,card_range] at b
  change (N ∪ middle U p).card+p ≤ U.natDegree+1-p at b
  rw [card_union_of_disjoint small,e] at b
  change 2*V.support.card + max U.support.card (2*p+(middle U p).card) ≤ U.natDegree+1
  omega
end G109
#check G109.zone
#print axioms G109.zone
#check G109.packing
#print axioms G109.packing
