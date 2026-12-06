import ColumnData24
import Mathlib.Algebra.Polynomial.Roots

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

def goodLayers (p : ℕ → ℚ[X]) (n j : ℕ) : Finset ℕ :=
  (Ico 1 n).filter (fun (k:ℕ)=>(p j).eval (k:ℚ)≠0 ∧ ∀i<j,(p j).eval (k:ℚ)≠(p i).eval (k:ℚ))

theorem good_mem {p : ℕ → ℚ[X]} {n j k : ℕ} : k∈goodLayers p n j ↔
    (1≤k ∧ k<n) ∧ (p j).eval (k:ℚ)≠0 ∧ ∀i<j,(p j).eval (k:ℚ)≠(p i).eval (k:ℚ) := by
  simp only [goodLayers,mem_filter,mem_Ico]

theorem roots_in_layers (p : ℚ[X]) (nz : p≠0) (n : ℕ) :
    ((Ico 1 n).filter (fun (k:ℕ)=>(p.eval (k:ℚ))=0)).card≤p.natDegree := by
  let T:=(Ico 1 n).filter (fun (k:ℕ)=>(p.eval (k:ℚ))=0)
  let castN (k:ℕ):ℚ:=k
  have inj : Function.Injective castN:=fun i j eq=>by change (i:ℚ)=(j:ℚ) at eq;exact_mod_cast eq
  have sub : (T.image castN).val⊆p.roots:=by
    intro x hx
    obtain ⟨k,hk,rfl⟩:=mem_image.mp (show x∈T.image castN from hx)
    exact (mem_roots nz).mpr (mem_filter.mp hk).2
  have h:=card_le_degree_of_subset_roots sub
  rwa [card_image_of_injective _ inj] at h

theorem loss_bound {p : ℕ → ℚ[X]} (degree_eq : ∀i,(p i).natDegree=i) (nz : ∀i,p i≠0) (n j : ℕ) :
    n-1≤(goodLayers p n j).card+j*(j+1) := by
  classical
  let R (f:ℚ[X]):=(Ico 1 n).filter (fun (k:ℕ)=>f.eval (k:ℚ)=0)
  let U:=(range j).biUnion (fun i=>R (p j-p i))
  have sub : Ico 1 n⊆goodLayers p n j ∪ (R (p j) ∪ U):=by
    intro k hk
    by_cases z : (p j).eval (k:ℚ)=0
    · exact mem_union_right _ (mem_union_left _ (mem_filter.mpr ⟨hk,z⟩))
    by_cases distinct : ∀i<j,(p j).eval (k:ℚ)≠(p i).eval (k:ℚ)
    · exact mem_union_left _ (good_mem.mpr ⟨mem_Ico.mp hk,z,distinct⟩)
    push_neg at distinct
    obtain ⟨i,lt,e⟩:=distinct
    exact mem_union_right _ (mem_union_right _ (mem_biUnion.mpr ⟨i,mem_range.mpr lt,
      mem_filter.mpr ⟨hk,by simp [eval_sub,e]⟩⟩))
  have delta (i) (lt : i<j) : (R (p j-p i)).card≤j:=by
    have non : p j-p i≠0:=by
      intro z
      have eq:=congrArg natDegree (sub_eq_zero.mp z)
      rw [degree_eq,degree_eq] at eq;omega
    have maxd:=(natDegree_sub_le (p j) (p i))
    rw [degree_eq,degree_eq,max_eq_left lt.le] at maxd
    exact (roots_in_layers _ non n).trans maxd
  have ub : U.card≤j*j:=by
    calc U.card≤∑i∈range j,(R (p j-p i)).card:=card_biUnion_le
         _≤∑_i∈range j,j:=sum_le_sum (fun _ hi=>delta _ (mem_range.mp hi))
         _=j*j:=by simp
  have lo:=(card_le_card sub).trans (card_union_le _ _)
  have z:=roots_in_layers _ (nz j) n
  rw [degree_eq] at z
  change (R (p j)).card≤j at z
  have together:=card_union_le (R (p j)) U
  rw [Nat.card_Ico] at lo
  rw [Nat.mul_add,Nat.mul_one];omega

theorem count_layers {A B : Poly} {r a m : ℕ} (S : Single A B r) (D : Columns A B r a m) :
    ∑j∈range (m+1),(goodLayers D.polys (minpoly ℤ (A.coeff r)).natDegree j).card≤(weightValues B).card := by
  classical
  let u:=A.coeff r
  let n:=(minpoly ℤ u).natDegree
  let good:=goodLayers D.polys n
  let T:=(range (m+1)).sigma (fun j=>good j)
  let value (x : Σ _j : ℕ,ℕ):=B.coeff (x.2*r+x.1*a)
  let L (j k : ℕ):=(-1:ℤ)^k*(D.I^k*D.G).coeff (j*a)
  have hi:=factor_integral S.ma S.mb S.bits r
  have data {j k : ℕ} (h : (⟨j,k⟩:Σ _j : ℕ,ℕ)∈T) :
      (0<k ∧ k<n) ∧ L j k≠0 ∧ Rep u k (L j k) (value ⟨j,k⟩) := by
    obtain ⟨jm,g⟩:=mem_sigma.mp h
    change j∈range (m+1) at jm
    change k∈good j at g
    obtain ⟨⟨kp,kn⟩,live,_⟩:=good_mem.mp g
    rw [D.evals] at live
    have nn : (D.I^k*D.G).coeff (j*a)≠0:=by exact_mod_cast live
    exact ⟨⟨kp,kn⟩,mul_ne_zero (pow_ne_zero _ (by decide)) nn,
      D.reps _ (by have :=mem_range.mp jm;omega) _ kn⟩
  have inj : Set.InjOn value (T: Set (Σ _j : ℕ,ℕ)):=by
    rintro ⟨i,k⟩ h₁ ⟨j,l⟩ h₂ same
    have A₁:=data h₁
    have A₂:=data h₂
    have v:=A₁.2.2
    rw [same] at v
    have tag:=degrees_and_leads hi A₁.1.2 A₂.1.2 A₁.2.1 A₂.2.1 v A₂.2.2
    have kl : k=l:=congrArg Prod.fst tag
    subst l
    have eq : L i k=L j k:=congrArg Prod.snd tag
    have x:=(mul_left_cancel₀ (pow_ne_zero k (by decide : (-1:ℤ)≠0)) eq)
    have ev : (D.polys i).eval (k:ℚ)=(D.polys j).eval (k:ℚ):=by rw [D.evals,D.evals,x]
    have gi:=(good_mem.mp (mem_sigma.mp h₁).2).2.2
    have gj:=(good_mem.mp (mem_sigma.mp h₂).2).2.2
    have ij : i=j:=by
      rcases lt_trichotomy i j with lt|e|gt
      · exact (gj i lt ev.symm).elim
      · exact e
      · exact (gi j gt ev).elim
    subst j;rfl
  have sub : T.image value⊆weightValues B:=by
    intro z hz;obtain ⟨⟨j,k⟩,hk,rfl⟩:=mem_image.mp hz
    obtain ⟨⟨kp,kn⟩,nz,v⟩:=data hk
    exact mem_image_of_mem _ (fractional_rep S kp kn nz v)
  have bound:=card_le_card sub
  rwa [card_image_of_injOn inj,card_sigma] at bound

end Green28R24
