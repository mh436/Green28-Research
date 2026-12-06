import RealFamilies19
import SecondSide19
noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18
namespace Green28R19

def leftUnits (P : Poly) (t : ℕ) := (units P).filter (·<t)
def rightUnits (P : Poly) (t : ℕ) := (units P).filter (t<·)

theorem width_three {f u w} (h : Family.Matches u w f) : 3≤f.width := by
  cases f with
  | first K => have :=h.1;change 3≤K+1;omega
  | second K => have :=h.1;change 3≤K+1;omega
  | golden => exact le_rfl

theorem unit_sides_sum {A : Poly} {t : ℕ} (nt : t∉units A) :
    (leftUnits A t).card+(rightUnits A t).card=(units A).card := by
  have dis : Disjoint (leftUnits A t) (rightUnits A t):=disjoint_left.mpr (fun i a b=>
    (not_lt_of_ge (mem_filter.mp a).2.le) (mem_filter.mp b).2)
  have eq : (leftUnits A t)∪(rightUnits A t)=units A := by
    ext i
    rw [mem_union]
    constructor
    · rintro (l|r)
      · exact (mem_filter.mp l).1
      · exact (mem_filter.mp r).1
    · intro hi
      have diff : i≠t:=fun e=>nt (e ▸ hi)
      rcases lt_or_gt_of_ne diff with l|r
      · exact Or.inl (mem_filter.mpr ⟨hi,l⟩)
      · exact Or.inr (mem_filter.mpr ⟨hi,r⟩)
  rw [←card_union_of_disjoint dis,eq]

theorem left_reflect {A : Poly} {t : ℕ} (ht : t≤A.natDegree) :
    leftUnits A.reverse (A.natDegree-t)=(rightUnits A t).map (revAt A.natDegree) := by
  ext i
  change i∈(units A.reverse).filter _ ↔ _
  rw [mem_filter,mem_units,coeff_reverse,mem_map]
  constructor
  · rintro ⟨e,lt⟩
    refine ⟨revAt A.natDegree i,mem_filter.mpr ⟨mem_units.mpr e,?_⟩,revAt_invol⟩
    rw [revAt_le (by omega)];omega
  · rintro ⟨j,m,rfl⟩
    have e:=mem_units.mp (mem_filter.mp m).1
    have ne : A.coeff j≠0:=by rw [e];exact one_ne_zero
    have jle:=le_natDegree_of_ne_zero ne
    have gt:=(mem_filter.mp m).2
    rw [revAt_invol,revAt_le jle]
    exact ⟨e,by omega⟩

theorem normalized_left {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3)
    {w} (alpha : Alphabet (A.coeff t) w) (wt : w∈weightValues B)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w)
    {f} (match_ : Family.Matches (A.coeff t) w f) : f.width≤(leftUnits A t).card := by
  obtain ⟨W,U,et,_⟩:=actual_word P three alpha wt all
  have side : f.width≤W.low.card:=by
    cases f with
    | first K => exact W.first_side match_
    | second K => exact W.second_side match_
    | golden => exact W.golden_side match_
  simpa only [Word.low,leftUnits,U,et] using side

theorem normalized_sides {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3)
    {w} (alpha : Alphabet (A.coeff t) w) (wt : w∈weightValues B)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w) {f} (match_ : Family.Matches (A.coeff t) w f) :
    f.width≤(leftUnits A t).card ∧ f.width≤(rightUnits A t).card := by
  refine ⟨normalized_left P three alpha wt all match_,?_⟩
  have ends:=P.ends
  have u : A.reverse.coeff (A.natDegree-t)=A.coeff t:=by rw [coeff_reverse,revAt_le (by omega),show A.natDegree-(A.natDegree-t)=t by omega]
  have values:=reverse_values B
  have h:=normalized_left P.reflected (by rwa [values]) (w:=w) (by rwa [u]) (by rwa [values])
    (by rwa [u,values]) (f:=f) (by rwa [u])
  rwa [left_reflect ends.2.le,card_map] at h

theorem shift_sides (A : Poly) (t a : ℕ) :
    (leftUnits (X^a*A) (a+t)).card=(leftUnits A t).card ∧ (rightUnits (X^a*A) (a+t)).card=(rightUnits A t).card := by
  have inj : Function.Injective (a+·):=fun _ _ e=>Nat.add_left_cancel e
  have l : leftUnits (X^a*A) (a+t)=(leftUnits A t).image (a+·) := by
    ext j;simp only [leftUnits,units_shift,mem_filter,mem_image]
    constructor
    · rintro ⟨⟨i,m,rfl⟩,h⟩;exact ⟨_,⟨m,by omega⟩,rfl⟩
    · rintro ⟨i,⟨m,h⟩,rfl⟩;exact ⟨⟨_,m,rfl⟩,by omega⟩
  have r : rightUnits (X^a*A) (a+t)=(rightUnits A t).image (a+·) := by
    ext j;simp only [rightUnits,units_shift,mem_filter,mem_image]
    constructor
    · rintro ⟨⟨i,m,rfl⟩,h⟩;exact ⟨_,⟨m,by omega⟩,rfl⟩
    · rintro ⟨i,⟨m,h⟩,rfl⟩;exact ⟨⟨_,m,rfl⟩,by omega⟩
  simp [l,r,card_image_of_injective _ inj]

theorem three_spectrum_and_sides {A B : Poly} {t} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (sole : fracs A={t}) (three : (weightValues B).card=3) :
    ∃ w f, w∈weightValues B ∧ Alphabet (A.coeff t) w ∧
      (∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w) ∧ Family.Matches (A.coeff t) w f ∧
      f.width≤(leftUnits A t).card ∧ f.width≤(rightUnits A t).card := by
  obtain ⟨a,b,U,V,su,sv,N⟩:=split_lowest ma mb ha hb bits
  have inj : Function.Injective (a+·):=fun _ _ e=>Nat.add_left_cancel e
  have one : (fracs A).card=1:=by rw [sole,card_singleton]
  rw [←su,fracs_shift,card_image_of_injective _ inj] at one
  obtain ⟨k,only⟩:=card_eq_one.mp one
  let _P : Single U V k:=⟨N,only⟩
  have et : a+k=t:=by simpa [←su,fracs_shift,only] using sole
  have coeff : A.coeff t=U.coeff k:=by rw [←su,←et,coeff_X_pow_mul',if_pos (by omega),show a+k-a=k by omega]
  rw [←sv,weightValues_shift] at three ⊢
  obtain ⟨w,alpha,wt,all⟩:=alphabet_of_three _P three
  obtain ⟨f,hf⟩:=actual_families _P three alpha wt all
  obtain ⟨l,r⟩:=normalized_sides _P three alpha wt all hf
  rw [coeff]
  refine ⟨w,f,wt,alpha,all,hf,?_⟩
  rw [←su,←et,(shift_sides U k a).1,(shift_sides U k a).2]
  exact ⟨l,r⟩

theorem four_values_five_units {A B : Poly} (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (one : (fracs A).card=1) (five : (units A).card≤5) : 4≤(weightValues B).card := by
  obtain ⟨_,three,_⟩:=single_fraction_obstructions ma mb ha hb bits one
  by_contra! small
  obtain ⟨t,sole⟩:=card_eq_one.mp one
  obtain ⟨_,_,_,_,_,f,l,r⟩:=three_spectrum_and_sides ma mb ha hb bits sole (by omega)
  have ge:=width_three f
  have mem : t∈fracs A:=by rw [sole];simp
  have sum:=unit_sides_sum (show t∉units A from fun h=>(mem_fracs.mp mem).2 (mem_units.mp h))
  omega
end Green28R19
