import Strict29
import Words31

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17 Green28R27 Green28R29
namespace Green28R31

/-- Natural exponents, with neither a degree bound nor a contiguity assumption. -/
def occupied (X Y : Finset ℕ) := (X ×ˢ Y).image (fun p => p.1+p.2)

def cells (X Y : Finset ℕ) (n : ℕ) := (X ×ˢ Y).filter (fun p => p.1+p.2=n)

theorem mem_cells {X Y : Finset ℕ} {i j n : ℕ} :
    (i,j)∈cells X Y n ↔ (i∈X ∧ j∈Y) ∧ i+j=n := by
  rw [cells,mem_filter,mem_product]

theorem cells_sum (A B : Poly) (n : ℕ) :
    ∑ p∈cells A.support B.support n, A.coeff p.1*B.coeff p.2=(A*B).coeff n := by
  rw [coeff_mul]
  apply Finset.sum_subset
  · rintro ⟨i,j⟩ h
    exact Finset.mem_antidiagonal.mpr (mem_cells.mp h).2
  rintro ⟨i,j⟩ h no
  have eq : i+j=n:=Finset.mem_antidiagonal.mp h
  change A.coeff i*B.coeff j=0
  by_contra nz
  exact no (mem_cells.mpr ⟨⟨mem_support_iff.mpr (left_ne_zero_of_mul nz),
    mem_support_iff.mpr (right_ne_zero_of_mul nz)⟩,eq⟩)

theorem occupied_eq {A B : Poly} (ha : Nonneg A) (hb : Nonneg B) :
    occupied A.support B.support=(A*B).support := by
  ext n
  constructor
  · intro h
    obtain ⟨⟨i,j⟩,hij,rfl⟩:=mem_image.mp h
    obtain ⟨hi,hj⟩:=mem_product.mp hij
    exact mem_support_iff.mpr (nonzero_sum _ _ ha hb (mem_support_iff.mp hi) (mem_support_iff.mp hj))
  intro h
  by_contra no
  have nil : cells A.support B.support n=∅:=by
    apply eq_empty_of_forall_not_mem
    rintro ⟨i,j⟩ hij
    exact no (mem_image.mpr ⟨(i,j),(mem_filter.mp hij).1,(mem_cells.mp hij).2⟩)
  have e:=cells_sum A B n
  rw [nil,sum_empty] at e
  exact (mem_support_iff.mp h) e.symm

theorem unit_iff_single {A B : Poly} (H : Normalized A B) {i j : ℕ}
    (hi : i∈A.support) (hj : j∈B.support) :
    (i∈units A ∧ j∈units B) ↔ cells A.support B.support (i+j)={(i,j)} := by
  rw [mem_units,mem_units]
  constructor
  · rintro ⟨ai,bj⟩
    ext ⟨k,l⟩
    rw [mem_singleton]
    constructor
    · intro mem
      obtain ⟨⟨hk,hl⟩,e⟩:=mem_cells.mp mem
      have h:=unit_pair_unique _ _ H.ha H.hb H.bits i j k l ai bj
        (mem_support_iff.mp hk) (mem_support_iff.mp hl) e
      exact Prod.ext h (by change l=j;omega)
    intro h
    rw [h]
    exact mem_cells.mpr ⟨⟨hi,hj⟩,rfl⟩
  intro only
  have eq:=cells_sum A B (i+j)
  rw [only,sum_singleton] at eq
  have nz:=nonzero_sum _ _ H.ha H.hb (mem_support_iff.mp hi) (mem_support_iff.mp hj)
  exact one_pair (H.ha i) (H.hb j) (H.ua i) (H.ub j) (eq.trans ((H.bits _).resolve_left nz))

abbrev Letter := Sum ℕ ℕ

def letters (X Y U V : Finset ℕ) : Finset Letter :=
  (X \ U).image Sum.inl ∪ (Y \ V).image Sum.inr

def tag (U V : Finset ℕ) (p : ℕ×ℕ) : Multiset Letter :=
  (if p.1∈U then 0 else {Sum.inl p.1}) + (if p.2∈V then 0 else {Sum.inr p.2})

def weight (A B : Poly) : Letter → ℝ := Sum.elim A.coeff B.coeff

theorem tag_product (A B : Poly) (p : ℕ×ℕ) :
    ((tag (units A) (units B) p).map (weight A B)).prod=A.coeff p.1*B.coeff p.2 := by
  rw [tag,Multiset.map_add,Multiset.prod_add]
  simp only [mem_units]
  split_ifs <;> simp_all [weight]

theorem strict_weight {A B : Poly} (H : Normalized A B) {i : Letter}
    (hi : i∈letters A.support B.support (units A) (units B)) :
    0<weight A B i ∧ weight A B i<1 := by
  rcases mem_union.mp hi with h|h
  · obtain ⟨j,hj,rfl⟩:=mem_image.mp h
    obtain ⟨yes,no⟩:=mem_sdiff.mp hj
    exact ⟨lt_of_le_of_ne (H.ha j) (mem_support_iff.mp yes).symm,
      lt_of_le_of_ne (H.ua j) (fun e=>no (mem_units.mpr e))⟩
  obtain ⟨j,hj,rfl⟩:=mem_image.mp h
  obtain ⟨yes,no⟩:=mem_sdiff.mp hj
  exact ⟨lt_of_le_of_ne (H.hb j) (mem_support_iff.mp yes).symm,
    lt_of_le_of_ne (H.ub j) (fun e=>no (mem_units.mpr e))⟩

/-- A purely discrete witness. Match whole rows with multiplicity and allow
    arbitrary renaming of the strict fractional letters. -/
def Occurs (X Y U V : Finset ℕ) (P : Pattern) : Prop :=
  ∃ f : ℕ → Letter, (∀ i, f i ∈ letters X Y U V) ∧
    ∀ R∈P, ∃ n∈occupied X Y,
      (R : Multiset (List ℕ)).map (fun m : List ℕ => (m : Multiset ℕ).map f) =
        (cells X Y n).val.map (tag U V)

theorem realize {A B : Poly} (H : Normalized A B) {P : Pattern}
    (atP : Occurs A.support B.support (units A) (units B) P) (bad : Impossible P) : False := by
  obtain ⟨f,hf,rows⟩:=atP
  apply bad (weight A B ∘ f) (fun i=>strict_weight H (hf i))
  apply all_rows
  intro R hR
  obtain ⟨n,hn,eq⟩:=rows R hR
  rw [occupied_eq H.ha H.hb] at hn
  have live:=(H.bits n).resolve_left (mem_support_iff.mp hn)
  have e:=congrArg (fun l : Multiset (Multiset Letter) =>
    (l.map (fun m=>(m.map (weight A B)).prod)).sum) eq
  dsimp only at e
  rw [Multiset.map_map,Multiset.map_map] at e
  simp only [Function.comp,Multiset.map_map,Multiset.map_coe,Multiset.prod_coe,
    Multiset.sum_coe,tag_product,List.map_map] at e
  exact e.trans ((cells_sum A B n).trans live)

end Green28R31
