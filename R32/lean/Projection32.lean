import Line32

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29 Green28R30
open FiniteDimensional
namespace Green28R32

def Tight (B : Poly) : Prop :=
  (weightValues B).card+1 ≤ finrank ℚ (coeffSpan B)

def Fresh (B : Poly) (i : ℕ) : Prop :=
  B.coeff i≠0 ∧ ∀ j<i, B.coeff j≠B.coeff i

theorem first_index {B : Poly} {i : ℕ} (h : B.coeff i≠0) :
    ∃ j≤i, Fresh B j ∧ B.coeff j=B.coeff i := by
  classical
  have ex : ∃ j, B.coeff j=B.coeff i:=⟨i,rfl⟩
  have eq:=Nat.find_spec ex
  exact ⟨_,Nat.find_min' ex (show B.coeff i=B.coeff i from rfl),
    ⟨eq.symm ▸ h,fun j lt e => Nat.find_min ex lt (e.trans eq)⟩,eq⟩

theorem separator {B : Poly} (tight : Tight B) {w : ℝ} (mem : w∈weightValues B) :
    ∃ φ : ℝ →ₗ[ℚ] ℚ, φ 1=0 ∧ ∀ i, φ (B.coeff i)=if B.coeff i=w then 1 else 0 := by
  classical
  let S:=insert (1:ℝ) (weightValues B)
  have atS : w∈S:=mem_insert_of_mem mem
  have dne : w≠1:=by
    obtain ⟨i,h,rfl⟩:=mem_image.mp mem
    exact (mem_fracs.mp h).2
  let W:=Submodule.span ℚ (↑(S.erase w):Set ℝ)
  have rest (x) (h : x∈S) (ne : x≠w) : x∈W:=Submodule.subset_span (mem_erase.mpr ⟨ne,h⟩)
  have out : w∉W:=by
    intro inside
    have contained : coeffSpan B ≤ W:=by
      refine (span_weights B).trans (Submodule.span_le.mpr ?_)
      intro y hy
      by_cases e : y=w
      · rw [e];exact inside
      exact rest y hy e
    have le:=rank_le_card (S:=S.erase w) contained
    have less:=card_erase_lt_of_mem atS
    have up : S.card≤(weightValues B).card+1:=card_insert_le _ _
    unfold Tight at tight
    omega
  obtain ⟨φ,onW,off⟩:=coordinate out
  refine ⟨φ,off _ (rest 1 (mem_insert_self _ _) dne.symm),?_⟩
  intro i
  split
  · next e=>rw [e,onW]
  next e=>
    by_cases z : B.coeff i=0
    · rw [z,map_zero]
    apply off
    apply rest _ _ e
    by_cases o : B.coeff i=1
    · rw [o];exact mem_insert_self _ _
    exact mem_insert_of_mem (weight_member z o)

open Classical in
def band (B : Poly) (k : ℕ) : Poly :=
  remap B (fun x=>if x=B.coeff k ∧ x≠0 then 1 else 0) (by simp)

theorem band_read {B : Poly} {k : ℕ} (fk : Fresh B k) (i : ℕ) :
    (band B k).coeff i=if B.coeff i=B.coeff k then 1 else 0 := by
  rw [band,read_remap]
  split_ifs with h h' h'
  · rfl
  · exact (h' h.1).elim
  · exact (h ⟨h',h'.symm ▸ fk.1⟩).elim
  rfl

theorem band_first {B : Poly} {k : ℕ} (fk : Fresh B k) :
    Below (band B k) k ∧ (band B k).coeff k=1 ∧ Binary (band B k) := by
  refine ⟨fun i lt=>?_,?_,fun i=>?_⟩
  · rw [band_read fk,if_neg (fk.2 _ lt)]
  · rw [band_read fk,if_pos rfl]
  rw [band_read fk]
  split <;> simp

/-- Projection of the original convolution onto a nonunit class. -/
theorem project_class {A B U V : Poly} {p k : ℕ}
    (H : Normalized A B) (L : Line A U V p) (tight : Tight B)
    (fk : Fresh B k) (pos : 0<k) :
    ∃ J : Poly, U*band B k=V*J ∧
      (∀ i, B.coeff i=0 → J.coeff i=0) ∧
      ∀ i j, B.coeff i=B.coeff j → J.coeff i=J.coeff j := by
  have ne : B.coeff k≠1:=fun h=>fk.2 0 pos (H.b0.trans h.symm)
  obtain ⟨φ,one,each⟩:=separator tight (weight_member fk.1 ne)
  let J:=remap B (fun b=> -(φ (A.coeff p*b):ℝ)) (by simp)
  have read (i) : J.coeff i= -(φ (A.coeff p*B.coeff i):ℝ):=rfl
  refine ⟨J,?_,fun i h=>by rw [read,h];simp,fun i j h=>by rw [read,read,h]⟩
  have rule (i j : ℕ) :
      (φ (A.coeff i*B.coeff j):ℝ)=
      U.coeff i*(band B k).coeff j-V.coeff i*J.coeff j:=by
    obtain ⟨x,y,u,v,a⟩:=L.split i
    have bit : (φ (B.coeff j):ℝ)=(band B k).coeff j:=by
      rw [each,band_read fk];split <;> norm_num
    rw [a,add_mul,smul_mul_assoc,one_mul,smul_mul_assoc,map_add,map_smul,map_smul,u,v,read]
    simp only [smul_eq_mul,Rat.cast_add,Rat.cast_mul,bit]
    ring
  ext n
  have nil : (φ ((A*B).coeff n):ℝ)=0:=by
    rcases H.bits n with h|h
    · rw [h,map_zero];norm_num
    rw [h,one];norm_num
  rw [coeff_mul,map_sum,Rat.cast_sum] at nil
  simp only [rule,Finset.sum_sub_distrib] at nil
  rw [coeff_mul,coeff_mul]
  exact sub_eq_zero.mp nil

end Green28R32
