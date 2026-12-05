import LevelLemmas

namespace Green28R16

def below : Nat → (Nat → Prop) → Prop
  | 0, _ => True
  | n+1, P => P n ∧ below n P

theorem below_at {P : Nat→Prop} {n i : Nat} (h : below n P) (hi : i<n) : P i := by
  induction n with
  | zero => omega
  | succ k ih =>
    rcases Nat.eq_or_lt_of_le (show i≤k by omega) with eq|lt
    · exact eq ▸ h.1
    · exact ih h.2 lt

def excluded {r c s} (G : Grid r c s) (i j other : Nat) : Prop :=
  below r fun k=>below c fun l=>
    if ((k<i ∧ j<l) ∨ (i<k ∧ l<j)) ∧ k≠other then G.x k+G.y l≠G.x i+G.y j else True

theorem only_from_excluded {r c s i j other} (G : Grid r c s) (hi : i<r) (hj : j<c)
    (forbid : excluded G i j other) :
    ∀ k l, k<r → l<c → G.x k+G.y l=G.x i+G.y j → k=i ∨ k=other := by
  intro k l hk hl eq
  by_cases ki : k=i
  · exact Or.inl ki
  by_cases ko : k=other
  · exact Or.inr ko
  have neither := below_at (below_at forbid hk) hl
  rw [if_pos ⟨G.cross hi hj hk hl ki eq,ko⟩] at neither
  exact (neither eq).elim

theorem missing_partner {r c s i j} (G : Grid r c s) (hi : i<r) (hj : j<c)
    (fraction : G.a i≠1 ∨ G.b j≠1) (forbid : excluded G i j i) : False := by
  obtain ⟨k,l,hk,hl,neq,eq⟩ := G.mate hi hj fraction
  exact neq ((only_from_excluded G hi hj forbid k l hk hl eq).elim id id)

end Green28R16
