import LevelLemmas
open Green28R16 Finset
noncomputable section
namespace Green28R33

variable {r c s i j k l n : ℕ}

def Keep (r c i j : ℕ) : Prop :=
  i<r ∧ j<c ∧ (i≠0 ∨ j≠c-1) ∧ (i≠r-1 ∨ j≠0)

instance : Decidable (Keep r c i j) := by unfold Keep; infer_instance

variable (G : Grid r c s)

def slots : Finset ℕ :=
  ((range s).erase (G.rank (G.x 0+G.y (c-1)))).erase (G.rank (G.x (r-1)+G.y 0))

def level (z : ℕ) : ℕ := rankOf (slots G) (G.rank z)

theorem slots_count : (slots G).card+2=s := by
  have hr:=G.minRows
  have hc:=G.minCols
  have e : G.rank (G.x (r-1)+G.y 0)≠G.rank (G.x 0+G.y (c-1)) := by
    intro eq
    have h:=equal_of_rank G (i:=r-1) (j:=0) (k:=0) (l:=c-1)
      (by omega) (by omega) (by omega) (by omega) eq
    have u:=G.unique (i:=0) (j:=c-1) (k:=r-1) (l:=0)
      (by omega) (by omega) (by omega) (by omega) G.aZero G.bLast h
    omega
  have a:=mem_range.mpr (G.bound (i:=0) (j:=c-1) (by omega) (by omega))
  have b:=mem_erase.mpr ⟨e,mem_range.mpr (G.bound (i:=r-1) (j:=0) (by omega) (by omega))⟩
  have h:=card_erase_add_one a
  have f:=card_erase_add_one b
  unfold slots
  rw [card_range] at h
  omega

theorem slot_mem (a : Keep r c i j) : G.rank (G.x i+G.y j) ∈ slots G := by
  have hr:=G.minRows
  have hc:=G.minCols
  rcases a with ⟨hi,hj,lo,up⟩
  refine mem_erase.mpr ⟨?_,mem_erase.mpr ⟨?_,mem_range.mpr (G.bound hi hj)⟩⟩
  · intro e
    have v:=equal_of_rank G hi hj (k:=r-1) (l:=0) (by omega) (by omega) e
    have u:=G.unique (i:=r-1) (j:=0) (by omega) (by omega) hi hj G.aLast G.bZero v
    omega
  · intro e
    have v:=equal_of_rank G hi hj (k:=0) (l:=c-1) (by omega) (by omega) e
    have u:=G.unique (i:=0) (j:=c-1) (by omega) (by omega) hi hj G.aZero G.bLast v
    omega

theorem step (a : Keep r c i j) (b : Keep r c k l)
    (h : (i<k ∧ j=l) ∨ (i=k ∧ j<l)) :
    level G (G.x i+G.y j) < level G (G.x k+G.y l) := by
  apply rankOf_strict _ (slot_mem G a) (slot_mem G b)
  apply G.strict a.1 a.2.1 b.1 b.2.1
  rcases h with ⟨e,rfl⟩|⟨rfl,e⟩
  · exact Nat.add_lt_add_right (G.xStrict e b.1) _
  · exact Nat.add_lt_add_left (G.yStrict e b.2.1) _

theorem paths (a : Keep r c i j) :
    i+j ≤ level G (G.x i+G.y j) ∧
    level G (G.x i+G.y j)+r+c ≤ s-1+i+j := by
  have hr:=G.minRows
  have hc:=G.minCols
  have cen:=slots_count G
  have lo : ∀ m i j, Keep r c i j → i+j=m → m ≤ level G (G.x i+G.y j) := by
    intro m
    induction m with
    | zero => intros;omega
    | succ m ih =>
      intro i j a e
      by_cases t : 0<i ∧ Keep r c (i-1) j
      · have :=step G t.2 a (Or.inl ⟨by omega,rfl⟩)
        have :=ih _ _ t.2 (by omega)
        omega
      have u : 0<j ∧ Keep r c i (j-1):=by unfold Keep at *;omega
      have :=step G u.2 a (Or.inr ⟨rfl,by omega⟩)
      have :=ih _ _ u.2 (by omega)
      omega
  have hi : ∀ m i j, Keep r c i j → i+j+m+2=r+c →
      level G (G.x i+G.y j)+m < (slots G).card := by
    intro m
    induction m with
    | zero =>
      intro i j a _
      exact rankOf_lt _ (slot_mem G a)
    | succ m ih =>
      intro i j a e
      by_cases t : Keep r c (i+1) j
      · have :=step G a t (Or.inl ⟨by omega,rfl⟩)
        have :=ih _ _ t (by omega)
        omega
      have u : Keep r c i (j+1):=by unfold Keep at *;omega
      have :=step G a u (Or.inr ⟨rfl,by omega⟩)
      have :=ih _ _ u (by omega)
      omega
  have :=hi (r+c-(i+j+2)) i j a (by have:=a.1;have:=a.2.1;omega)
  exact ⟨lo _ _ _ a rfl,by omega⟩

theorem low (a : Keep r c i j) (v : n≤i+j) : n≤level G (G.x i+G.y j) :=
  v.trans (paths G a).1

theorem high {K : ℕ} (cap : s≤K) (a : Keep r c i j) (v : K+i+j<n+r+c+1) :
    ¬n≤level G (G.x i+G.y j) := by
  have :=(paths G a).2
  have :=slots_count G
  omega

theorem ident {z w : ℕ} (e : z=w) (h : n≤level G z) (b : ¬n≤level G w) : False :=
  b (e ▸ h)

theorem separate (a : Keep r c i j) (b : Keep r c k l) (ne : G.x i+G.y j≠G.x k+G.y l)
    (p : n≤level G (G.x i+G.y j)) (q : ¬n+1≤level G (G.x i+G.y j))
    (u : n≤level G (G.x k+G.y l)) (v : ¬n+1≤level G (G.x k+G.y l)) : False := by
  apply ne
  apply equal_of_rank G a.1 a.2.1 b.1 b.2.1
  have e : level G (G.x i+G.y j)=level G (G.x k+G.y l) := by omega
  exact (position_rank _ (slot_mem G a)).symm.trans
    ((congrArg (position (slots G)) e).trans (position_rank _ (slot_mem G b)))

end Green28R33
