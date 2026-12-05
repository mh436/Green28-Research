import TrimFold

open scoped Pointwise
open Finset
namespace Green28R17

/-- If a translate misses at most one occupied class in its forward direction,
two missed targets in the reverse direction must be the same class. -/
theorem two_missing_targets {G : Type*} [AddCommGroup G] [DecidableEq G] (P : Finset G)
    {a exceptional x y : G} (step : ∀ b∈P,b≠exceptional → a+b∈P)
    (px : x∈P) (py : y∈P) (mx : x∉P.image (a+·)) (my : y∉P.image (a+·)) : x=y := by
  classical
  let R:=P.image (a+·)
  have sub : R\P⊆{a+exceptional} := by
    intro z hz;obtain ⟨ri,miss⟩:=mem_sdiff.mp hz
    obtain ⟨b,hb,rfl⟩:=mem_image.mp ri
    have eq : b=exceptional := by by_contra ne;exact miss (step b hb ne)
    simp [eq]
  have upper:=card_le_card sub
  have size : R.card=P.card := card_image_of_injective _ (fun _ _ h=>add_left_cancel h)
  have l:=card_sdiff_add_card_inter P R
  have r:=card_sdiff_add_card_inter R P
  rw [inter_comm R P] at r
  rw [card_singleton] at upper
  have one : (P\R).card≤1 := by omega
  exact card_le_one.mp one _ (mem_sdiff.mpr ⟨px,mx⟩) _ (mem_sdiff.mpr ⟨py,my⟩)

/-- Two distinct translates covering the same residues must create an extra integer lift. -/
theorem two_translates_lift {D y z : Nat} (X Y C : Finset Nat) (nonempty : C.Nonempty)
    (sub : C⊆X) (hx : ∀ a∈C,a<D) (hy : y∈Y) (hz : z∈Y) (yz : y<z) (zD : z<D)
    (same : ∀ m∈C,∃ a∈C,(m+z)%D=(a+y)%D) :
    ∃ a∈C,a+y∈overlap D (X+Y) := by
  let m:=C.max' nonempty
  have hm : m∈C := max'_mem _ _
  obtain ⟨a,ha,eq⟩:=same m hm
  have am : a≤m := le_max' _ _ ha
  have md:=hx m hm;have ad:=hx a ha
  have reminder (n : Nat) (h : n<D+D) : n%D=if n<D then n else n-D := by
    by_cases lo : n<D
    · simp [lo,Nat.mod_eq_of_lt lo]
    · rw [if_neg lo,Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by omega)]
  rw [reminder (m+z) (by omega),reminder (a+y) (by omega)] at eq
  have jump : D+(a+y)=m+z := by split_ifs at eq <;> omega
  refine ⟨a,ha,mem_filter.mpr ⟨mem_add.mpr ⟨_,sub ha,_,hy,rfl⟩,?_⟩⟩
  rw [jump];exact mem_add.mpr ⟨_,sub hm,_,hz,rfl⟩
end Green28R17
