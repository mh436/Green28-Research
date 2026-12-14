import SingleSupport27

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17
namespace Green28R27

def unitsums (A B : Poly) := (units A ×ˢ units B).image (fun p=>p.1+p.2)

def counted (A B : Poly) (t : ℕ) := unitsums A B ∪ B.support.image (t+·)

variable {A B : Poly} {t : ℕ} (S : Single A B t)
include S

theorem counted_size :
    counted A B t⊆(A*B).support ∧
    (counted A B t).card=(units A).card*(units B).card+B.support.card := by
  have inject : Set.InjOn (fun p : ℕ×ℕ=>p.1+p.2) ↑(units A ×ˢ units B):=by
    rintro ⟨i,j⟩ hi ⟨a,b⟩ ha e
    obtain ⟨u,v⟩:=mem_product.mp hi
    obtain ⟨r,w⟩:=mem_product.mp ha
    change i+j=a+b at e
    have eq:=unit_pair_unique A B S.ha S.hb S.bits i j a b (mem_units.mp u) (mem_units.mp v)
      (mem_units.mp r ▸ one_ne_zero) (mem_units.mp w ▸ one_ne_zero) e.symm
    exact Prod.ext eq.symm (by change j=b;omega)
  have sep : Disjoint (unitsums A B) (B.support.image (t+·)):=by
    apply disjoint_left.mpr
    intro z h1 h2
    obtain ⟨⟨a,b⟩,h,e⟩:=mem_image.mp h1
    obtain ⟨i,hi,f⟩:=mem_image.mp h2
    obtain ⟨u,v⟩:=mem_product.mp h
    change a+b=z at e
    have eq:=unit_pair_unique A B S.ha S.hb S.bits a b t i (mem_units.mp u) (mem_units.mp v)
      S.fraction.1 (mem_support_iff.mp hi) (f.trans e.symm)
    exact S.fraction.2 (eq.symm ▸ mem_units.mp u)
  constructor
  · intro z hz
    apply mem_support_iff.mpr
    rcases mem_union.mp hz with h|h
    · obtain ⟨⟨i,j⟩,hi,rfl⟩:=mem_image.mp h
      obtain ⟨u,v⟩:=mem_product.mp hi
      exact nonzero_sum A B S.ha S.hb (mem_units.mp u ▸ one_ne_zero) (mem_units.mp v ▸ one_ne_zero)
    obtain ⟨i,hi,rfl⟩:=mem_image.mp h
    exact nonzero_sum A B S.ha S.hb S.fraction.1 (mem_support_iff.mp hi)
  rw [counted,card_union_of_disjoint sep,unitsums,card_image_iff.mpr inject,card_product,
    card_image_of_injective _ (show Function.Injective (t+·) from fun _ _ e=>Nat.add_left_cancel e)]

private theorem nonunit_entry {a j : Nat} (au : a∈units A) (jf : j∈fracs B) :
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

/-- Every positive unit gives an additional sum, disjoint from all the unit pairs
    and the entire fractional translate. -/
theorem extra_unit_entry {a : Nat} (au : a∈units A) (nz : a≠0) :
    a+t∈(A*B).support ∧ a+t∉counted A B t := by
  obtain ⟨mem,dis⟩:=nonunit_entry S au S.first_weight.1
  refine ⟨mem,?_⟩
  intro h
  obtain ⟨i,hi,e⟩:=mem_image.mp ((mem_union.mp h).resolve_left dis)
  have hit:=unit_pair_unique A B S.ha S.hb S.bits a 0 0 i (mem_units.mp au) S.b0
    (S.a0 ▸ one_ne_zero) (mem_support_iff.mp hi) (by omega)
  omega

/-- The last complementary weight is a further sum outside the same two sets. -/
theorem opposite_entry :
    ∃ z∈(A*B).support, z∉counted A B t ∧ B.coeff z=1-A.coeff t := by
  obtain ⟨h,w,_⟩:=S.reflected.first_weight
  rw [fracs_reverse,mem_map] at h
  obtain ⟨z,hz,e⟩:=h
  rw [Green28R25.reversed_weight S,coeff_reverse,←e,revAt_invol] at w
  rw [revAt_le (le_natDegree_of_ne_zero (mem_fracs.mp hz).1)] at e
  have en:=S.ends
  have ez:=le_natDegree_of_ne_zero (mem_fracs.mp hz).1
  obtain ⟨mem,dis⟩:=nonunit_entry S (mem_units.mpr S.a0) hz
  rw [Nat.zero_add] at mem dis
  refine ⟨z,mem,?_,w⟩
  intro h'
  obtain ⟨i,hi,f⟩:=mem_image.mp ((mem_union.mp h').resolve_left dis)
  have hit:=unit_pair_unique A B S.ha S.hb S.bits 0 B.natDegree A.natDegree i S.a0
    S.mb.coeff_natDegree (S.ma.coeff_natDegree ▸ one_ne_zero) (mem_support_iff.mp hi) (by omega)
  omega

end Green28R27
