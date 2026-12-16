import Starts29

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17 Green28R21 Green28R22 Green28R27
namespace Green28R29

def Twice (B : Poly) (v : ℝ) : Prop :=
  ∃ i∈fracs B, ∃ j∈fracs B, i≠j ∧ B.coeff i=v ∧ B.coeff j=v

/-- A set of small values already saves k positions beyond its image. -/
def Credit (B : Poly) (k : ℕ) (v : ℝ) : Prop :=
  ∃ W : Finset ℕ, W⊆fracs B ∧ (W.image B.coeff).card+k≤W.card ∧ ∀i∈W,B.coeff i≤v

theorem Credit.zero (B : Poly) : Credit B 0 0 := by
  exact ⟨∅,by simp,by simp,by simp⟩

theorem Credit.next {B : Poly} {k : ℕ} {v u : ℝ} (h : Credit B k v)
    (lt : v<u) (dup : Twice B u) : Credit B (k+1) u := by
  classical
  obtain ⟨W,sub,sz,le⟩:=h
  obtain ⟨i,fi,j,fj,ne,x,y⟩:=dup
  have fresh : u∉W.image B.coeff:=by
    intro hit
    obtain ⟨a,ha,e⟩:=mem_image.mp hit
    exact (not_lt.mpr (le _ ha)) (e.symm ▸ lt)
  have ni : i∉W:=fun m=>fresh (mem_image.mpr ⟨_,m,x⟩)
  have nj : j∉W:=fun m=>fresh (mem_image.mpr ⟨_,m,y⟩)
  refine ⟨insert i (insert j W),insert_subset fi (insert_subset fj sub),?_,?_⟩
  · rw [image_insert,image_insert,x,y,insert_idem,card_insert_of_not_mem fresh,
        card_insert_of_not_mem (show i∉insert j W by simp [ne,ni]),card_insert_of_not_mem nj]
    omega
  intro a ha
  rcases mem_insert.mp ha with rfl|ha
  · exact x.le
  rcases mem_insert.mp ha with rfl|ha
  · exact y.le
  exact (le a ha).trans lt.le

theorem Credit.count {B : Poly} {k : ℕ} {v : ℝ} (h : Credit B k v) :
    (weightValues B).card+k≤(fracs B).card := by
  obtain ⟨W,sub,sz,_⟩:=h
  have :=repeats B W sub
  omega

theorem paired {B : Poly} {v : ℝ} {i j : ℕ} (x : B.coeff i=v) (y : B.reverse.coeff j=v)
    (lo : 0<v) (hi : v<1) (ne : i+j≠B.natDegree) : Twice B v := by
  have jm : j∈fracs B.reverse:=mem_fracs.mpr (by rw [y];exact ⟨lo.ne',hi.ne⟩)
  have le:=(le_natDegree_of_ne_zero (mem_fracs.mp jm).1).trans (reverse_natDegree_le B)
  rw [coeff_reverse,revAt_le le] at y
  exact ⟨i,mem_fracs.mpr (by rw [x];exact ⟨lo.ne',hi.ne⟩),_,
    mem_fracs.mpr (by rw [y];exact ⟨lo.ne',hi.ne⟩),by omega,x,y⟩

structure LabelOrder (u : ℝ) : Prop where
  pos : 0<beta u 2
  b24 : beta u 2<beta u 4
  b43 : beta u 4<beta u 3
  b31 : beta u 3<beta u 1
  mid : beta u 1<alpha u 1
  a13 : alpha u 1<alpha u 3
  a34 : alpha u 3<alpha u 4
  a42 : alpha u 4<alpha u 2
  top : alpha u 2<1

theorem label_order {u : ℝ} (pos : 0<u) (half : u<1/2) : LabelOrder u := by
  have p2:=pow_pos pos 2
  have p3:=pow_pos pos 3
  have p4:=pow_pos pos 4
  have t : 0<1-u:=by linarith
  have q : 0<1-2*u:=by linarith
  constructor <;> simp only [alpha,beta]
  · linarith only [mul_pos pos q]
  · linarith only [mul_pos p3 (show 0<3-4*u by linarith)]
  · linarith only [p4]
  · linarith only [mul_pos p2 (show 0<2-3*u by linarith)]
  · linarith only [q]
  · linarith only [mul_pos p2 t]
  · linarith only [p4]
  · linarith only [mul_pos p3 t]
  · linarith only [mul_pos pos t]

end Green28R29
