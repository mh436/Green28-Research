import CornerPacking

namespace Green28R16

private def away (R C i j : Nat) := (i≠0 ∨ j≠C) ∧ (i≠R ∨ j≠0)
private def move (i j k l : Nat) := (i<k ∧ j=l) ∨ (i=k ∧ j<l)

private theorem path_lower (R C : Nat) (hR : 2≤R) (hC : 2≤C) (f : Nat→Nat→Nat)
    (advance : ∀ i j k l, i≤R → j≤C → k≤R → l≤C → away R C i j → away R C k l →
      move i j k l → f i j<f k l) {i j} (hi : i≤R) (hj : j≤C) (ok : away R C i j) : i+j≤f i j := by
  suffices main : ∀ n i j, i+j=n → i≤R → j≤C → away R C i j → n≤f i j by exact main _ i j rfl hi hj ok
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro i j eq hi hj ok
    by_cases zero : n=0
    · omega
    have prev : ∃ a b, a+b+1=i+j ∧ a≤R ∧ b≤C ∧ away R C a b ∧ move a b i j := by
      by_cases h : 0<i ∧ away R C (i-1) j
      · exact ⟨i-1,j,by omega,by omega,hj,h.2,Or.inl ⟨by omega,rfl⟩⟩
      · refine ⟨i,j-1,?_,hi,by omega,?_,Or.inr ⟨rfl,?_⟩⟩ <;>
          simp only [away] at * <;> omega
    obtain ⟨a,b,len,ha,hb,old,step⟩ := prev
    have lower := ih (a+b) (by omega) a b rfl ha hb old
    have := advance a b i j ha hb hi hj old ok step
    omega

/-- With both factors nonbinary, equality in the two-extra-class bound is impossible. -/
theorem Grid.three_extra {r c s} (G : Grid r c s) : r+c+2≤s := by
  classical
  have r3 := G.minRows
  have c3 := G.minCols
  have known := G.two_extra
  by_contra! bad
  let R := r-1
  let C := c-1
  have hR : 2≤R := by dsimp [R]; omega
  have hC : 2≤C := by dsimp [C]; omega
  have Rr : R+1=r := by dsimp [R]; omega
  have Cc : C+1=c := by dsimp [C]; omega
  let z := fun i j=>G.x i+G.y j
  let p := G.rank (z 0 C)
  let q := G.rank (z R 0)
  have pMem : p∈Finset.range s := Finset.mem_range.mpr (G.bound (by omega) (by omega))
  have qMem : q∈Finset.range s := Finset.mem_range.mpr (G.bound (by omega) (by omega))
  have pNe : q≠p := by
    intro e
    have eq := equal_of_rank G (i:=R) (j:=0) (k:=0) (l:=C) (by omega) (by omega) (by omega) (by omega) e
    have ⟨i,_⟩ := G.unique (i:=0) (j:=C) (k:=R) (l:=0) (by omega) (by omega) (by omega) (by omega) G.aZero G.bLast eq
    omega
  let S := ((Finset.range s).erase p).erase q
  have card : S.card=R+C+1 := by
    rw [show S=((Finset.range s).erase p).erase q from rfl, Finset.card_erase_of_mem (Finset.mem_erase.mpr ⟨pNe,qMem⟩),Finset.card_erase_of_mem pMem,Finset.card_range]
    omega
  have mem {i j} (hi : i≤R) (hj : j≤C) (ok : away R C i j) : G.rank (z i j)∈S := by
    refine Finset.mem_erase.mpr ⟨?_,Finset.mem_erase.mpr ⟨?_,Finset.mem_range.mpr (G.bound (by omega) (by omega))⟩⟩
    · intro e
      have ex := equal_of_rank G (i:=i) (j:=j) (k:=R) (l:=0) (by omega) (by omega) (by omega) (by omega) e
      have hit := G.unique (i:=R) (j:=0) (k:=i) (l:=j) (by omega) (by omega) (by omega) (by omega) G.aLast G.bZero ex
      exact ok.2.elim (fun h=>h hit.1) (fun h=>h hit.2)
    · intro e
      have ex := equal_of_rank G (i:=i) (j:=j) (k:=0) (l:=C) (by omega) (by omega) (by omega) (by omega) e
      have hit := G.unique (i:=0) (j:=C) (k:=i) (l:=j) (by omega) (by omega) (by omega) (by omega) G.aZero G.bLast ex
      exact ok.1.elim (fun h=>h hit.1) (fun h=>h hit.2)
  let f := fun i j=>rankOf S (G.rank (z i j))
  have embed {i j k l} (a : i≤R) (b : j≤C) (d : k≤R) (e : l≤C) (u : away R C i j) (v : away R C k l)
      (o : z i j<z k l) : f i j<f k l :=
    rankOf_strict _ (mem a b u) (mem d e v)
      (G.strict (i:=i) (j:=j) (k:=k) (l:=l) (by omega) (by omega) (by omega) (by omega) o)
  have step : ∀ i j k l, i≤R → j≤C → k≤R → l≤C → away R C i j → away R C k l →
      move i j k l → f i j<f k l := by
    intro i j k l a b d e u v mv
    apply embed a b d e u v
    rcases mv with ⟨lt,rfl⟩|⟨rfl,lt⟩
    · exact Nat.add_lt_add_right (G.xStrict lt (by omega)) _
    · exact Nat.add_lt_add_left (G.yStrict lt (by omega)) _
  have upper {i j} (a : i≤R) (b : j≤C) (u : away R C i j) : f i j≤R+C := by
    have lt := rankOf_lt S (mem a b u)
    rw [card] at lt
    exact Nat.le_of_lt_succ lt
  have refl {i j} (a : i≤R) (b : j≤C) (u : away R C i j) : away R C (R-i) (C-j) := by
    simp only [away] at *; omega
  have squeeze {i j} (a : i≤R) (b : j≤C) (u : away R C i j) : f i j=i+j := by
    have left := path_lower R C hR hC f step a b u
    let back := fun i j=>R+C-f (R-i) (C-j)
    have st : ∀ i j k l, i≤R → j≤C → k≤R → l≤C → away R C i j → away R C k l →
        move i j k l → back i j<back k l := by
      intro i j k l H I J K A B v
      have ab := refl H I A
      have cd := refl J K B
      have up := upper (by omega) (by omega) ab
      have lo := step (R-k) (C-l) (R-i) (C-j) (by omega) (by omega) (by omega) (by omega) cd ab
        (by simp only [move] at *; omega)
      dsimp [back]; omega
    have right := path_lower R C hR hC back st (i:=R-i) (j:=C-j) (by omega) (by omega) (refl a b u)
    dsimp [back] at right
    rw [show R-(R-i)=i by omega,show C-(C-j)=j by omega] at right
    have := upper a b u
    omega
  have diamond (i j : Nat) (a : i<R) (b : j<C) (u : i≠0 ∨ j+1≠C) (v : i+1≠R ∨ j≠0) :
      G.x (i+1)+G.y j=G.x i+G.y (j+1) := by
    have O : away R C (i+1) j := ⟨Or.inl (by omega),v⟩
    have P : away R C i (j+1) := ⟨u,Or.inr (by omega)⟩
    have left := squeeze (by omega) (by omega) O
    have right := squeeze (by omega) (by omega) P
    rcases lt_trichotomy (z (i+1) j) (z i (j+1)) with lt|eq|lt
    · have := embed (by omega) (by omega) (by omega) (by omega) O P lt
      omega
    · exact eq
    · have := embed (by omega) (by omega) (by omega) (by omega) P O lt
      omega
  have low := diamond 0 0 (by omega) (by omega) (by omega) (by omega)
  change G.x 1+G.y 0=G.x 0+G.y 1 at low
  have high := diamond (R-1) (C-1) (by omega) (by omega) (by omega) (by omega)
  rw [show R-1+1=R by omega,show C-1+1=C by omega] at high
  by_cases wide : 3≤R ∨ 3≤C
  · have forced : G.x 1+G.y (C-1)=G.x 0+G.y C := by
      rcases wide with h|h
      · have a := diamond 1 0 (by omega) (by omega) (by omega) (by omega)
        change G.x 2+G.y 0=G.x 1+G.y 1 at a
        have b := diamond 1 (C-1) (by omega) (by omega) (by omega) (by omega)
        rw [show C-1+1=C by omega] at b
        change G.x 2+G.y (C-1)=G.x 1+G.y C at b
        omega
      · have a := diamond 0 1 (by omega) (by omega) (by omega) (by omega)
        change G.x 1+G.y 1=G.x 0+G.y 2 at a
        have b := diamond (R-1) 1 (by omega) (by omega) (by omega) (by omega)
        rw [show R-1+1=R by omega] at b
        change G.x R+G.y 1=G.x (R-1)+G.y 2 at b
        omega
    have contradiction := G.unique (i:=0) (j:=C) (k:=1) (l:=C-1) (by omega) (by omega) (by omega) (by omega) G.aZero G.bLast forced
    omega
  · have eR : R-1=1 := by omega
    have eC : C-1=1 := by omega
    rw [eR,eC] at high
    have ends : G.x R+G.y 0=G.x 0+G.y C := by omega
    exact pNe (congrArg G.rank ends)
end Green28R16
