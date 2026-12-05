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

theorem row14_5_full (e : Ends A B g 1 4 0) :
    (A*B).coeff (g+5) = A.coeff (g+1)*B.coeff 4 + A.coeff 1 := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+4)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  have eq := coeff_on A B (g+5) ({((g+1),4),(1,(g+4))} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl | rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al := first_A_band e.frame i ai
    have bl := e.band j bj
    have jb := le_natDegree_of_ne_zero bj
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have fresh0 : ((g+1),4) ∉ ({(1,(g+4))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have vals : (∑ ij ∈ ({((g+1),4),(1,(g+4))} : Finset (Nat×Nat)), A.coeff ij.1*B.coeff ij.2) = A.coeff (g+1)*B.coeff 4 + A.coeff 1 := by
    rw [Finset.sum_insert fresh0,Finset.sum_singleton]
    <;> simp (disch := omega) [e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row14_5_rectangle (e : Ends A B g 1 4 0) :
    (rect A B (g+1) 4).coeff (g+5) = A.coeff (g+1)*B.coeff 4 := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+4)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  let U := cut A (·≤g+1)
  let T := cut B (·≤4)
  have eq := coeff_on U T (g+5) ({((g+1),4)} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al : i≤g+1 := by by_contra h; exact ai (by simp [U,h])
    have bl : j≤4 := by by_contra h; exact bj (by simp [T,h])
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have vals : (∑ ij ∈ ({((g+1),4)} : Finset (Nat×Nat)), U.coeff ij.1*T.coeff ij.2) = A.coeff (g+1)*B.coeff 4 := by
    rw [Finset.sum_singleton]
    <;> simp (disch := omega) [U,T,coeff_cut,e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row14_5_mix (e : Ends A B g 1 4 0) :
    (A*B).coeff (g+5) = (rect A B (g+1) 4).coeff (g+5) + A.coeff 1 := by
  rw [row14_5_full e,row14_5_rectangle e]
  <;> ring

theorem row14_6_full (e : Ends A B g 1 4 0) :
    (A*B).coeff (g+6) = A.coeff 2 := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+4)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  have eq := coeff_on A B (g+6) ({(2,(g+4))} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al := first_A_band e.frame i ai
    have bl := e.band j bj
    have jb := le_natDegree_of_ne_zero bj
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have vals : (∑ ij ∈ ({(2,(g+4))} : Finset (Nat×Nat)), A.coeff ij.1*B.coeff ij.2) = A.coeff 2 := by
    rw [Finset.sum_singleton]
    <;> simp (disch := omega) [e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row10_2_full (e : Ends A B g 1 0 4) :
    (A*B).coeff (g+2) = A.coeff 2*B.coeff g + A.coeff 1*B.coeff (g+1) + B.coeff (g+2) := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+4)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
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

theorem row13_3_full (e : Ends A B g 1 3 1) :
    (A*B).coeff (g+3) = A.coeff (g+1)*B.coeff 2 + A.coeff g*B.coeff 3 + B.coeff (g+3) := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+4)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  have eq := coeff_on A B (g+3) ({((g+1),2),(g,3),(0,(g+3))} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl | rfl | rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al := first_A_band e.frame i ai
    have bl := e.band j bj
    have jb := le_natDegree_of_ne_zero bj
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have fresh0 : ((g+1),2) ∉ ({(g,3),(0,(g+3))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have fresh1 : (g,3) ∉ ({(0,(g+3))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have vals : (∑ ij ∈ ({((g+1),2),(g,3),(0,(g+3))} : Finset (Nat×Nat)), A.coeff ij.1*B.coeff ij.2) = A.coeff (g+1)*B.coeff 2 + A.coeff g*B.coeff 3 + B.coeff (g+3) := by
    rw [Finset.sum_insert fresh0,Finset.sum_insert fresh1,Finset.sum_singleton]
    <;> simp (disch := omega) [e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row13_3_rectangle (e : Ends A B g 1 3 1) :
    (rect A B (g+1) 3).coeff (g+3) = A.coeff (g+1)*B.coeff 2 + A.coeff g*B.coeff 3 := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+4)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  let U := cut A (·≤g+1)
  let T := cut B (·≤3)
  have eq := coeff_on U T (g+3) ({((g+1),2),(g,3)} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl | rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al : i≤g+1 := by by_contra h; exact ai (by simp [U,h])
    have bl : j≤3 := by by_contra h; exact bj (by simp [T,h])
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have fresh0 : ((g+1),2) ∉ ({(g,3)} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have vals : (∑ ij ∈ ({((g+1),2),(g,3)} : Finset (Nat×Nat)), U.coeff ij.1*T.coeff ij.2) = A.coeff (g+1)*B.coeff 2 + A.coeff g*B.coeff 3 := by
    rw [Finset.sum_insert fresh0,Finset.sum_singleton]
    <;> simp (disch := omega) [U,T,coeff_cut,e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row13_3_mix (e : Ends A B g 1 3 1) :
    (A*B).coeff (g+3) = (rect A B (g+1) 3).coeff (g+3) + B.coeff (g+3) := by
  rw [row13_3_full e,row13_3_rectangle e]
  <;> ring

theorem row12_2_full (e : Ends A B g 1 2 2) :
    (A*B).coeff (g+2) = A.coeff (g+1)*B.coeff 1 + A.coeff g*B.coeff 2 + B.coeff (g+2) := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+4)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  have eq := coeff_on A B (g+2) ({((g+1),1),(g,2),(0,(g+2))} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl | rfl | rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al := first_A_band e.frame i ai
    have bl := e.band j bj
    have jb := le_natDegree_of_ne_zero bj
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have fresh0 : ((g+1),1) ∉ ({(g,2),(0,(g+2))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have fresh1 : (g,2) ∉ ({(0,(g+2))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have vals : (∑ ij ∈ ({((g+1),1),(g,2),(0,(g+2))} : Finset (Nat×Nat)), A.coeff ij.1*B.coeff ij.2) = A.coeff (g+1)*B.coeff 1 + A.coeff g*B.coeff 2 + B.coeff (g+2) := by
    rw [Finset.sum_insert fresh0,Finset.sum_insert fresh1,Finset.sum_singleton]
    <;> simp (disch := omega) [e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row12_2_rectangle (e : Ends A B g 1 2 2) :
    (rect A B (g+1) 2).coeff (g+2) = A.coeff (g+1)*B.coeff 1 + A.coeff g*B.coeff 2 := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+4)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  let U := cut A (·≤g+1)
  let T := cut B (·≤2)
  have eq := coeff_on U T (g+2) ({((g+1),1),(g,2)} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl | rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al : i≤g+1 := by by_contra h; exact ai (by simp [U,h])
    have bl : j≤2 := by by_contra h; exact bj (by simp [T,h])
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have fresh0 : ((g+1),1) ∉ ({(g,2)} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have vals : (∑ ij ∈ ({((g+1),1),(g,2)} : Finset (Nat×Nat)), U.coeff ij.1*T.coeff ij.2) = A.coeff (g+1)*B.coeff 1 + A.coeff g*B.coeff 2 := by
    rw [Finset.sum_insert fresh0,Finset.sum_singleton]
    <;> simp (disch := omega) [U,T,coeff_cut,e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row12_2_mix (e : Ends A B g 1 2 2) :
    (A*B).coeff (g+2) = (rect A B (g+1) 2).coeff (g+2) + B.coeff (g+2) := by
  rw [row12_2_full e,row12_2_rectangle e]
  <;> ring

theorem row12_3_full (e : Ends A B g 1 2 2) :
    (A*B).coeff (g+3) = A.coeff (g+1)*B.coeff 2 + A.coeff 1*B.coeff (g+2) + B.coeff (g+3) := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+4)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  have eq := coeff_on A B (g+3) ({((g+1),2),(1,(g+2)),(0,(g+3))} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl | rfl | rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al := first_A_band e.frame i ai
    have bl := e.band j bj
    have jb := le_natDegree_of_ne_zero bj
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have fresh0 : ((g+1),2) ∉ ({(1,(g+2)),(0,(g+3))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have fresh1 : (1,(g+2)) ∉ ({(0,(g+3))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have vals : (∑ ij ∈ ({((g+1),2),(1,(g+2)),(0,(g+3))} : Finset (Nat×Nat)), A.coeff ij.1*B.coeff ij.2) = A.coeff (g+1)*B.coeff 2 + A.coeff 1*B.coeff (g+2) + B.coeff (g+3) := by
    rw [Finset.sum_insert fresh0,Finset.sum_insert fresh1,Finset.sum_singleton]
    <;> simp (disch := omega) [e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row12_3_rectangle (e : Ends A B g 1 2 2) :
    (rect A B (g+1) 2).coeff (g+3) = A.coeff (g+1)*B.coeff 2 := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+4)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  let U := cut A (·≤g+1)
  let T := cut B (·≤2)
  have eq := coeff_on U T (g+3) ({((g+1),2)} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al : i≤g+1 := by by_contra h; exact ai (by simp [U,h])
    have bl : j≤2 := by by_contra h; exact bj (by simp [T,h])
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have vals : (∑ ij ∈ ({((g+1),2)} : Finset (Nat×Nat)), U.coeff ij.1*T.coeff ij.2) = A.coeff (g+1)*B.coeff 2 := by
    rw [Finset.sum_singleton]
    <;> simp (disch := omega) [U,T,coeff_cut,e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row12_3_mix (e : Ends A B g 1 2 2) :
    (A*B).coeff (g+3) = (rect A B (g+1) 2).coeff (g+3) + A.coeff 1*B.coeff (g+2) + B.coeff (g+3) := by
  rw [row12_3_full e,row12_3_rectangle e]
  <;> ring

end Green28R13.Rows
