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

theorem row23_4_full (e : Ends A B g 2 3 0) :
    (A*B).coeff (g+4) = A.coeff (g+2)*B.coeff 2 + A.coeff (g+1)*B.coeff 3 + A.coeff 1 := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+3)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  have eq := coeff_on A B (g+4) ({((g+2),2),((g+1),3),(1,(g+3))} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl | rfl | rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al := first_A_band e.frame i ai
    have bl := e.band j bj
    have jb := le_natDegree_of_ne_zero bj
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have fresh0 : ((g+2),2) ∉ ({((g+1),3),(1,(g+3))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have fresh1 : ((g+1),3) ∉ ({(1,(g+3))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have vals : (∑ ij ∈ ({((g+2),2),((g+1),3),(1,(g+3))} : Finset (Nat×Nat)), A.coeff ij.1*B.coeff ij.2) = A.coeff (g+2)*B.coeff 2 + A.coeff (g+1)*B.coeff 3 + A.coeff 1 := by
    rw [Finset.sum_insert fresh0,Finset.sum_insert fresh1,Finset.sum_singleton]
    <;> simp (disch := omega) [e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row23_4_rectangle (e : Ends A B g 2 3 0) :
    (rect A B (g+2) 3).coeff (g+4) = A.coeff (g+2)*B.coeff 2 + A.coeff (g+1)*B.coeff 3 := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+3)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  let U := cut A (·≤g+2)
  let T := cut B (·≤3)
  have eq := coeff_on U T (g+4) ({((g+2),2),((g+1),3)} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl | rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al : i≤g+2 := by by_contra h; exact ai (by simp [U,h])
    have bl : j≤3 := by by_contra h; exact bj (by simp [T,h])
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have fresh0 : ((g+2),2) ∉ ({((g+1),3)} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have vals : (∑ ij ∈ ({((g+2),2),((g+1),3)} : Finset (Nat×Nat)), U.coeff ij.1*T.coeff ij.2) = A.coeff (g+2)*B.coeff 2 + A.coeff (g+1)*B.coeff 3 := by
    rw [Finset.sum_insert fresh0,Finset.sum_singleton]
    <;> simp (disch := omega) [U,T,coeff_cut,e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row23_4_mix (e : Ends A B g 2 3 0) :
    (A*B).coeff (g+4) = (rect A B (g+2) 3).coeff (g+4) + A.coeff 1 := by
  rw [row23_4_full e,row23_4_rectangle e]
  <;> ring

theorem row23_5_full (e : Ends A B g 2 3 0) :
    (A*B).coeff (g+5) = A.coeff (g+2)*B.coeff 3 + A.coeff 2 := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+3)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  have eq := coeff_on A B (g+5) ({((g+2),3),(2,(g+3))} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl | rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al := first_A_band e.frame i ai
    have bl := e.band j bj
    have jb := le_natDegree_of_ne_zero bj
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have fresh0 : ((g+2),3) ∉ ({(2,(g+3))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have vals : (∑ ij ∈ ({((g+2),3),(2,(g+3))} : Finset (Nat×Nat)), A.coeff ij.1*B.coeff ij.2) = A.coeff (g+2)*B.coeff 3 + A.coeff 2 := by
    rw [Finset.sum_insert fresh0,Finset.sum_singleton]
    <;> simp (disch := omega) [e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row23_5_rectangle (e : Ends A B g 2 3 0) :
    (rect A B (g+2) 3).coeff (g+5) = A.coeff (g+2)*B.coeff 3 := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+3)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  let U := cut A (·≤g+2)
  let T := cut B (·≤3)
  have eq := coeff_on U T (g+5) ({((g+2),3)} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al : i≤g+2 := by by_contra h; exact ai (by simp [U,h])
    have bl : j≤3 := by by_contra h; exact bj (by simp [T,h])
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have vals : (∑ ij ∈ ({((g+2),3)} : Finset (Nat×Nat)), U.coeff ij.1*T.coeff ij.2) = A.coeff (g+2)*B.coeff 3 := by
    rw [Finset.sum_singleton]
    <;> simp (disch := omega) [U,T,coeff_cut,e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row23_5_mix (e : Ends A B g 2 3 0) :
    (A*B).coeff (g+5) = (rect A B (g+2) 3).coeff (g+5) + A.coeff 2 := by
  rw [row23_5_full e,row23_5_rectangle e]
  <;> ring

theorem row22_2_full (e : Ends A B g 2 2 1) :
    (A*B).coeff (g+2) = A.coeff (g+2) + A.coeff (g+1)*B.coeff 1 + A.coeff g*B.coeff 2 + B.coeff (g+2) := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+3)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  have eq := coeff_on A B (g+2) ({((g+2),0),((g+1),1),(g,2),(0,(g+2))} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl | rfl | rfl | rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al := first_A_band e.frame i ai
    have bl := e.band j bj
    have jb := le_natDegree_of_ne_zero bj
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have fresh0 : ((g+2),0) ∉ ({((g+1),1),(g,2),(0,(g+2))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have fresh1 : ((g+1),1) ∉ ({(g,2),(0,(g+2))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have fresh2 : (g,2) ∉ ({(0,(g+2))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have vals : (∑ ij ∈ ({((g+2),0),((g+1),1),(g,2),(0,(g+2))} : Finset (Nat×Nat)), A.coeff ij.1*B.coeff ij.2) = A.coeff (g+2) + A.coeff (g+1)*B.coeff 1 + A.coeff g*B.coeff 2 + B.coeff (g+2) := by
    rw [Finset.sum_insert fresh0,Finset.sum_insert fresh1,Finset.sum_insert fresh2,Finset.sum_singleton]
    <;> simp (disch := omega) [e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row22_2_rectangle (e : Ends A B g 2 2 1) :
    (rect A B (g+2) 2).coeff (g+2) = A.coeff (g+2) + A.coeff (g+1)*B.coeff 1 + A.coeff g*B.coeff 2 := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+3)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  let U := cut A (·≤g+2)
  let T := cut B (·≤2)
  have eq := coeff_on U T (g+2) ({((g+2),0),((g+1),1),(g,2)} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl | rfl | rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al : i≤g+2 := by by_contra h; exact ai (by simp [U,h])
    have bl : j≤2 := by by_contra h; exact bj (by simp [T,h])
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have fresh0 : ((g+2),0) ∉ ({((g+1),1),(g,2)} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have fresh1 : ((g+1),1) ∉ ({(g,2)} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have vals : (∑ ij ∈ ({((g+2),0),((g+1),1),(g,2)} : Finset (Nat×Nat)), U.coeff ij.1*T.coeff ij.2) = A.coeff (g+2) + A.coeff (g+1)*B.coeff 1 + A.coeff g*B.coeff 2 := by
    rw [Finset.sum_insert fresh0,Finset.sum_insert fresh1,Finset.sum_singleton]
    <;> simp (disch := omega) [U,T,coeff_cut,e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row22_2_mix (e : Ends A B g 2 2 1) :
    (A*B).coeff (g+2) = (rect A B (g+2) 2).coeff (g+2) + B.coeff (g+2) := by
  rw [row22_2_full e,row22_2_rectangle e]
  <;> ring

theorem row22_4_full (e : Ends A B g 2 2 1) :
    (A*B).coeff (g+4) = A.coeff (g+2)*B.coeff 2 + A.coeff 2*B.coeff (g+2) + A.coeff 1 := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+3)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  have eq := coeff_on A B (g+4) ({((g+2),2),(2,(g+2)),(1,(g+3))} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl | rfl | rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al := first_A_band e.frame i ai
    have bl := e.band j bj
    have jb := le_natDegree_of_ne_zero bj
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have fresh0 : ((g+2),2) ∉ ({(2,(g+2)),(1,(g+3))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have fresh1 : (2,(g+2)) ∉ ({(1,(g+3))} : Finset (Nat×Nat)) := by
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega
  have vals : (∑ ij ∈ ({((g+2),2),(2,(g+2)),(1,(g+3))} : Finset (Nat×Nat)), A.coeff ij.1*B.coeff ij.2) = A.coeff (g+2)*B.coeff 2 + A.coeff 2*B.coeff (g+2) + A.coeff 1 := by
    rw [Finset.sum_insert fresh0,Finset.sum_insert fresh1,Finset.sum_singleton]
    <;> simp (disch := omega) [e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row22_4_rectangle (e : Ends A B g 2 2 1) :
    (rect A B (g+2) 2).coeff (g+4) = A.coeff (g+2)*B.coeff 2 := by
  classical
  have hg := e.size
  have db := e.degree
  have top : B.coeff (g+3)=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top
  let U := cut A (·≤g+2)
  let T := cut B (·≤2)
  have eq := coeff_on U T (g+4) ({((g+2),2)} : Finset (Nat×Nat)) (by
    intro ij h
    simp only [Finset.mem_insert,Finset.mem_singleton] at h
    rcases h with rfl <;> dsimp <;> omega) (by
    intro i j ij ai bj
    have al : i≤g+2 := by by_contra h; exact ai (by simp [U,h])
    have bl : j≤2 := by by_contra h; exact bj (by simp [T,h])
    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    omega)
  have vals : (∑ ij ∈ ({((g+2),2)} : Finset (Nat×Nat)), U.coeff ij.1*T.coeff ij.2) = A.coeff (g+2)*B.coeff 2 := by
    rw [Finset.sum_singleton]
    <;> simp (disch := omega) [U,T,coeff_cut,e.frame.a0,e.frame.b0,top] <;> ring
  exact eq.trans vals

theorem row22_4_mix (e : Ends A B g 2 2 1) :
    (A*B).coeff (g+4) = (rect A B (g+2) 2).coeff (g+4) + A.coeff 2*B.coeff (g+2) + A.coeff 1 := by
  rw [row22_4_full e,row22_4_rectangle e]
  <;> ring

end Green28R13.Rows
