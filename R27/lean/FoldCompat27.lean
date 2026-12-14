import CyclicUnique
import Mathlib.Algebra.Group.Fin.Basic
import OccupiedGrid

open scoped Pointwise
open Finset Polynomial Green28 Green28R03 Green28R06
-- R17 DiameterFold proof with the canonical Mathlib import, isolated for R27.
open Green28R17
namespace Green28R27.Fold

def overlap (D : Nat) (S : Finset Nat) := S.filter (fun y=>D+y∈S)
private def res (d n : Nat) : Fin (d+1) := ⟨n%(d+1),Nat.mod_lt _ (by omega)⟩
private theorem res_add (d a b : Nat) : res d (a+b)=res d a+res d b := by
  apply Fin.ext
  simp [res,Fin.add_def,Nat.add_mod]
private theorem res_self (d : Nat) : res d (d+1)=0 := by apply Fin.ext; simp [res]
private theorem res_lt {d n} (h : n<d+1) : (res d n).val=n := Nat.mod_eq_of_lt h

/-- Folding counts each residue class, and then every occupied second lift. -/
theorem folded_overlap (X Y : Finset Nat) (D : Nat) (x0 : 0∈X) (y0 : 0∈Y) (top : D∈X)
    (bx : ∀ a∈X,a≤D) (by' : ∀ b∈Y,b<D)
    (unique : ∀ a∈X,∀ b∈Y,a+b=D → b=0) :
    X.card+Y.card+(overlap D (X+Y)).card≤(X+Y).card+2 ∧ Y⊆overlap D (X+Y) := by
  classical
  cases D with
  | zero => exact False.elim (Nat.not_lt_zero _ (by' 0 y0))
  | succ d =>
    let D:=d+1
    let S:=X+Y
    let O:=overlap D S
    let H:=O.image (fun z=>D+z)
    let T:=S\H
    let A:=(X.erase D).image (res d)
    let B:=Y.image (res d)
    have bounds (z) (hz : z∈S) : z<D+D := by
      obtain ⟨x,hx,y,hy,rfl⟩:=Finset.mem_add.mp hz
      have := bx _ hx;have := by' _ hy;dsimp [D];omega
    have short (z) (hz : z∈O) : z<D := by
      have := bounds _ (mem_filter.mp hz).2;omega
    have oldH : H⊆S := by
      intro p hp;obtain ⟨z,hz,rfl⟩:=mem_image.mp hp;exact (mem_filter.mp hz).2
    have keep {y} (hy : y∈O) : y∈T := by
      apply mem_sdiff.mpr; refine ⟨(mem_filter.mp hy).1,?_⟩
      intro hh; obtain ⟨x,_,e⟩:=mem_image.mp hh;have := short _ hy;omega
    have red {x} (hx : x∈X.erase D) : x<D := by
      have := bx _ (mem_erase.mp hx).2;have := (mem_erase.mp hx).1;dsimp [D] at *;omega
    have a0 : 0∈A := by
      apply mem_image.mpr; refine ⟨0,mem_erase.mpr ⟨by dsimp [D];omega,x0⟩,?_⟩
      apply Fin.ext; simp [res]
    have b0 : 0∈B := by apply mem_image.mpr; exact ⟨0,y0,by apply Fin.ext; simp [res]⟩
    have un : ∀ a∈A, ∀ b∈B, a+b=0 → b=0 := by
      intro a ha b hb e
      obtain ⟨x,hx,rfl⟩:=mem_image.mp ha
      obtain ⟨y,hy,rfl⟩:=mem_image.mp hb
      rw [←res_add] at e
      have eq : (x+y)%D=0 := congrArg Fin.val e
      have xx:=red hx; have yy:=by' _ hy
      have alt : x+y=0 ∨ x+y=D := by
        by_cases small : x+y<D
        · rw [Nat.mod_eq_of_lt small] at eq; exact Or.inl eq
        · rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by dsimp [D] at *;omega)] at eq
          right;omega
      have zero : y=0 := alt.elim (by omega) (unique _ (mem_erase.mp hx).2 _ hy)
      rw [zero]; apply Fin.ext; simp [res]
    have cnt:=unique_zero_card A B a0 b0 un
    have expA : A.card=(X.erase D).card := by
      apply card_image_iff.mpr
      intro x hx y hy e;simpa only [res_lt (red hx),res_lt (red hy)] using congrArg Fin.val e
    have expB : B.card=Y.card := by
      apply card_image_iff.mpr
      intro x hx y hy e;simpa only [res_lt (by' _ hx),res_lt (by' _ hy)] using congrArg Fin.val e
    have lift : A+B⊆T.image (res d) := by
      intro z hz;obtain ⟨a,ha,b,hb,rfl⟩:=Finset.mem_add.mp hz
      obtain ⟨x,hx,rfl⟩:=mem_image.mp ha;obtain ⟨y,hy,rfl⟩:=mem_image.mp hb
      have mem : x+y∈S := Finset.mem_add.mpr ⟨_,(mem_erase.mp hx).2,_,hy,rfl⟩
      by_cases h : x+y∈H
      · obtain ⟨w,hw,eq⟩:=mem_image.mp h
        apply mem_image.mpr; refine ⟨_,keep hw,?_⟩
        rw [←res_add,←eq,res_add,res_self,zero_add]
      · exact mem_image.mpr ⟨_,mem_sdiff.mpr ⟨mem,h⟩,res_add _ _ _⟩
    have upper:=(card_le_card lift).trans (card_image_le (s:=T) (f:=res d))
    have hcard : H.card=O.card := card_image_of_injective _ (fun _ _ e=>Nat.add_left_cancel e)
    have partition:=card_sdiff_add_card_eq_card oldH
    change T.card+H.card=S.card at partition
    have size : (X.erase D).card+1=X.card := Finset.card_erase_add_one top
    constructor
    · change X.card+Y.card+O.card≤S.card+2;omega
    · intro y hy
      exact mem_filter.mpr ⟨Finset.mem_add.mpr ⟨0,x0,_,hy,zero_add _⟩,Finset.mem_add.mpr ⟨_,top,_,hy,rfl⟩⟩

theorem diameter_bound (X Y : Finset Nat) (D : Nat) (x0 : 0∈X) (y0 : 0∈Y) (top : D∈X)
    (bx : ∀ a∈X,a≤D) (by' : ∀ b∈Y,b<D) (unique : ∀ a∈X,∀ b∈Y,a+b=D → b=0) :
    X.card+2*Y.card≤(X+Y).card+2 ∧
    (X.card+2*Y.card=(X+Y).card+2 → overlap D (X+Y)=Y) := by
  obtain ⟨lower,sub⟩:=folded_overlap X Y D x0 y0 top bx by' unique
  have :=card_le_card sub
  exact ⟨by omega,fun e=>(eq_of_subset_of_card_le sub (by omega)).symm⟩

theorem normalized_diameter {A B : Poly} (H : Normalized A B) (lt : B.natDegree<A.natDegree) :
    A.support.card+2*B.support.card≤(A*B).support.card+2 := by
  have ax : 0∈A.support := mem_support_iff.mpr (H.a0 ▸ one_ne_zero)
  have by0 : 0∈B.support := mem_support_iff.mpr (H.b0 ▸ one_ne_zero)
  have top : A.natDegree∈A.support := mem_support_iff.mpr (H.ma.coeff_natDegree ▸ one_ne_zero)
  have sx : A.support+B.support⊆(A*B).support := by
    intro n h;obtain ⟨a,ha,b,hb,rfl⟩:=Finset.mem_add.mp h
    exact mem_support_iff.mpr (nonzero_sum _ _ H.ha H.hb (mem_support_iff.mp ha) (mem_support_iff.mp hb))
  have Hbound:=diameter_bound A.support B.support A.natDegree ax by0 top
    (fun _ h=>le_natDegree_of_ne_zero (mem_support_iff.mp h))
    (fun _ h=>lt_of_le_of_lt (le_natDegree_of_ne_zero (mem_support_iff.mp h)) lt) (by
      intro a ha b hb eq
      have hit:=unit_pair_unique A B H.ha H.hb H.bits A.natDegree 0 a b H.ma.coeff_natDegree H.b0
        (mem_support_iff.mp ha) (mem_support_iff.mp hb) (by omega)
      omega)
  have :=card_le_card sx
  omega
end Green28R27.Fold
