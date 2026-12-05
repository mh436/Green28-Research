import EndCover

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R08
-- Straight-line generated identities have different amounts of simplification.
set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false
namespace Green28R13.Rows
variable {A B : Poly} {g : Nat}

theorem row02_4_full (e : Ends A B g 0 2 3) :
    (A*B).coeff (g+4) = A.coeff 2*B.coeff (g+2) + A.coeff 1*B.coeff (g+3) + B.coeff (g+4) := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+5)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  have eq := coeff_on A B (g+4) ({(2,(g+2)),(1,(g+3)),(0,(g+4))} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl | rfl | rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al := first_A_band e.frame i ai
    have bl := e.band j bj
    have jb := le_natDegree_of_ne_zero bj
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have fresh0 : (2,(g+2)) ∉ ({(1,(g+3)),(0,(g+4))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have fresh1 : (1,(g+3)) ∉ ({(0,(g+4))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have vals : (∑ ij ∈ ({(2,(g+2)),(1,(g+3)),(0,(g+4))} : Finset (Nat×Nat)), A.coeff ij.1*B.coeff ij.2) = A.coeff 2*B.coeff (g+2) + A.coeff 1*B.coeff (g+3) + B.coeff (g+4) := by
    rw [Finset.sum_insert fresh0,Finset.sum_insert fresh1,Finset.sum_singleton]
    <;> simp (disch := omega) [e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row00_1_full (e : Ends A B g 0 0 5) :
    (A*B).coeff (g+1) = A.coeff 1*B.coeff g + B.coeff (g+1) := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+5)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  have eq := coeff_on A B (g+1) ({(1,g),(0,(g+1))} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl | rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al := first_A_band e.frame i ai
    have bl := e.band j bj
    have jb := le_natDegree_of_ne_zero bj
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have fresh0 : (1,g) ∉ ({(0,(g+1))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have vals : (∑ ij ∈ ({(1,g),(0,(g+1))} : Finset (Nat×Nat)), A.coeff ij.1*B.coeff ij.2) = A.coeff 1*B.coeff g + B.coeff (g+1) := by
    rw [Finset.sum_insert fresh0,Finset.sum_singleton]
    <;> simp (disch := omega) [e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row00_2_full (e : Ends A B g 0 0 5) :
    (A*B).coeff (g+2) = A.coeff 2*B.coeff g + A.coeff 1*B.coeff (g+1) + B.coeff (g+2) := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+5)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  have eq := coeff_on A B (g+2) ({(2,g),(1,(g+1)),(0,(g+2))} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl | rfl | rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al := first_A_band e.frame i ai
    have bl := e.band j bj
    have jb := le_natDegree_of_ne_zero bj
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have fresh0 : (2,g) ∉ ({(1,(g+1)),(0,(g+2))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have fresh1 : (1,(g+1)) ∉ ({(0,(g+2))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have vals : (∑ ij ∈ ({(2,g),(1,(g+1)),(0,(g+2))} : Finset (Nat×Nat)), A.coeff ij.1*B.coeff ij.2) = A.coeff 2*B.coeff g + A.coeff 1*B.coeff (g+1) + B.coeff (g+2) := by
    rw [Finset.sum_insert fresh0,Finset.sum_insert fresh1,Finset.sum_singleton]
    <;> simp (disch := omega) [e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row00_3_full (e : Ends A B g 0 0 5) :
    (A*B).coeff (g+3) = A.coeff 3*B.coeff g + A.coeff 2*B.coeff (g+1) + A.coeff 1*B.coeff (g+2) + B.coeff (g+3) := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+5)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  have eq := coeff_on A B (g+3) ({(3,g),(2,(g+1)),(1,(g+2)),(0,(g+3))} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl | rfl | rfl | rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al := first_A_band e.frame i ai
    have bl := e.band j bj
    have jb := le_natDegree_of_ne_zero bj
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have fresh0 : (3,g) ∉ ({(2,(g+1)),(1,(g+2)),(0,(g+3))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have fresh1 : (2,(g+1)) ∉ ({(1,(g+2)),(0,(g+3))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have fresh2 : (1,(g+2)) ∉ ({(0,(g+3))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have vals : (∑ ij ∈ ({(3,g),(2,(g+1)),(1,(g+2)),(0,(g+3))} : Finset (Nat×Nat)), A.coeff ij.1*B.coeff ij.2) = A.coeff 3*B.coeff g + A.coeff 2*B.coeff (g+1) + A.coeff 1*B.coeff (g+2) + B.coeff (g+3) := by
    rw [Finset.sum_insert fresh0,Finset.sum_insert fresh1,Finset.sum_insert fresh2,Finset.sum_singleton]
    <;> simp (disch := omega) [e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row00_4_full (e : Ends A B g 0 0 5) :
    (A*B).coeff (g+4) = A.coeff 4*B.coeff g + A.coeff 3*B.coeff (g+1) + A.coeff 2*B.coeff (g+2) + A.coeff 1*B.coeff (g+3) + B.coeff (g+4) := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+5)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  have eq := coeff_on A B (g+4) ({(4,g),(3,(g+1)),(2,(g+2)),(1,(g+3)),(0,(g+4))} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl | rfl | rfl | rfl | rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al := first_A_band e.frame i ai
    have bl := e.band j bj
    have jb := le_natDegree_of_ne_zero bj
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have fresh0 : (4,g) ∉ ({(3,(g+1)),(2,(g+2)),(1,(g+3)),(0,(g+4))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have fresh1 : (3,(g+1)) ∉ ({(2,(g+2)),(1,(g+3)),(0,(g+4))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have fresh2 : (2,(g+2)) ∉ ({(1,(g+3)),(0,(g+4))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have fresh3 : (1,(g+3)) ∉ ({(0,(g+4))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have vals : (∑ ij ∈ ({(4,g),(3,(g+1)),(2,(g+2)),(1,(g+3)),(0,(g+4))} : Finset (Nat×Nat)), A.coeff ij.1*B.coeff ij.2) = A.coeff 4*B.coeff g + A.coeff 3*B.coeff (g+1) + A.coeff 2*B.coeff (g+2) + A.coeff 1*B.coeff (g+3) + B.coeff (g+4) := by
    rw [Finset.sum_insert fresh0,Finset.sum_insert fresh1,Finset.sum_insert fresh2,Finset.sum_insert fresh3,Finset.sum_singleton]
    <;> simp (disch := omega) [e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

end Green28R13.Rows
