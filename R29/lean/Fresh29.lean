import Length29

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17 Green28R21 Green28R22 Green28R27
namespace Green28R29

/-- A fractional cell at p+z outside the translate of the entire support of B. -/
def Fresh (A B : Poly) (p z : ℕ) : Prop :=
  B.coeff z=0 ∧ ∃ a∈units A, ∃ j∈fracs B, a+j=p+z

variable {A B : Poly} {p : ℕ} (S : Single A B p)
include S

theorem off_unit {a j : ℕ} (au : a∈units A) (jf : j∈fracs B) :
    a+j∈(A*B).support ∧ a+j∉unitsums A B := by
  have ua:=mem_units.mp au
  obtain ⟨jn,ju⟩:=mem_fracs.mp jf
  refine ⟨mem_support_iff.mpr (nonzero_sum A B S.ha S.hb (ua ▸ one_ne_zero) jn),?_⟩
  intro h
  obtain ⟨⟨x,y⟩,m,e⟩:=mem_image.mp h
  obtain ⟨hx,hy⟩:=mem_product.mp m
  change x+y=a+j at e
  have hit:=unit_pair_unique A B S.ha S.hb S.bits x y a j (mem_units.mp hx) (mem_units.mp hy)
    (ua ▸ one_ne_zero) jn e.symm
  have jy : j=y:=by omega
  exact ju (jy ▸ mem_units.mp hy)

theorem fresh_unit {i : ℕ} (hi : i∈units A) (pos : 0<i) : Fresh A B p i := by
  refine ⟨?_,i,hi,p,S.first_weight.1,by omega⟩
  by_contra nz
  have :=unit_pair_unique A B S.ha S.hb S.bits i 0 0 i (mem_units.mp hi) S.b0
    (S.a0 ▸ one_ne_zero) nz (by omega)
  omega

theorem fresh_back {z : ℕ} (hz : z≤B.natDegree)
    (e : Fresh A.reverse B.reverse (A.natDegree-p) z) :
    Fresh A B p (B.natDegree-z) := by
  obtain ⟨zero,a,ha,j,hj,eq⟩:=e
  rw [coeff_reverse,revAt_le hz] at zero
  have da:=reverse_degree_eq S.a0
  have db:=reverse_degree_eq S.b0
  have ax:=mem_units.mp ha
  have la:=le_natDegree_of_ne_zero (show A.reverse.coeff a≠0 from ax ▸ one_ne_zero)
  have lj:=le_natDegree_of_ne_zero (mem_fracs.mp hj).1
  rw [mem_units,coeff_reverse,revAt_le (by omega)] at ha
  rw [mem_fracs,coeff_reverse,revAt_le (by omega)] at hj
  have en:=S.ends
  exact ⟨zero,_,mem_units.mpr ha,_,mem_fracs.mpr hj,by omega⟩

theorem fresh_count (Z : Finset ℕ) (valid : ∀z∈Z,Fresh A B p z) :
    (units A).card*(units B).card+B.support.card+Z.card ≤ (A*B).support.card := by
  obtain ⟨sub,size⟩:=counted_size S
  have entry (z) (h : z∈Z) : p+z∈(A*B).support ∧ p+z∉counted A B p:=by
    obtain ⟨hole,i,hi,j,hj,eq⟩:=valid z h
    obtain ⟨mem,off⟩:=off_unit S hi hj
    rw [eq] at mem off
    refine ⟨mem,fun h'=>?_⟩
    obtain ⟨k,hk,e⟩:=mem_image.mp ((mem_union.mp h').resolve_left off)
    exact (mem_support_iff.mp hk) ((Nat.add_left_cancel e) ▸ hole)
  have dj : Disjoint (counted A B p) (Z.image (p+·)):=by
    apply disjoint_left.mpr
    intro i h hi
    obtain ⟨z,hz,rfl⟩:=mem_image.mp hi
    exact (entry z hz).2 h
  have sub' : Z.image (p+·)⊆(A*B).support:=by
    intro i hi; obtain ⟨z,hz,rfl⟩:=mem_image.mp hi;exact (entry z hz).1
  have le:=card_le_card (union_subset sub sub')
  rw [card_union_of_disjoint dj,size,card_image_of_injective _ (show Function.Injective (p+·) from
    fun _ _ h=>Nat.add_left_cancel h)] at le
  exact le

omit S in
theorem repeats (B : Poly) (W : Finset ℕ) (sub : W⊆fracs B) :
    (weightValues B).card+W.card ≤ (fracs B).card+(W.image B.coeff).card := by
  classical
  have h : weightValues B ⊆ W.image B.coeff ∪ ((fracs B) \ W).image B.coeff:=by
    intro v hv
    obtain ⟨i,hi,rfl⟩:=mem_image.mp hv
    by_cases m : i∈W
    · exact mem_union_left _ (mem_image_of_mem _ m)
    exact mem_union_right _ (mem_image_of_mem _ (mem_sdiff.mpr ⟨hi,m⟩))
  have c:=(card_le_card h).trans (card_union_le _ _)
  have t:=card_image_le (s:=(fracs B) \ W) (f:=B.coeff)
  have :=card_sdiff_add_card_eq_card sub
  omega

theorem two_B : 2≤(units B).card := by
  have :=length_bounds S
  have :=S.ends
  exact one_lt_card.mpr ⟨0,mem_units.mpr S.b0,B.natDegree,mem_units.mpr S.mb.coeff_natDegree,by omega⟩

end Green28R29
