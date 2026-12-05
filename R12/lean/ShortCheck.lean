import CentralCheck

namespace Green28R12

/-- Hereditary conditions on arbitrary chosen occupied sublists. -/
def compatible (a b : List Nat) : Bool :=
  a.all fun i => b.all fun j => decide (i+j≤27 ∨ 38≤i+j) &&
    (a.all fun k => b.all fun l => decide (k+l=i+j → k=i))

private theorem compatible_sublist (m : Model) (uniq : Unique m) (a b : List Nat)
    (ha : ∀ i ∈ a, m.a i) (hb : ∀ j ∈ b, m.b j) : compatible a b=true := by
  apply List.all_eq_true.mpr
  intro i hi
  apply List.all_eq_true.mpr
  intro j hj
  simp only [Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true]
  constructor
  · by_contra! forbidden
    exact m.gap i j (ha i hi) (hb j hj) forbidden.1 forbidden.2
  · intro k hk l hl eq
    exact uniq i j k l (ha i hi) (hb j hj) (ha k hk) (hb l hl) eq

def shortTest (p q r u : Nat) : Bool :=
  let s := initial p q r u
  if compatible s.x s.y then decide (p=1 ∨ p=3) &&
    (s.b.all fun j => if j ∈ s.y then true else !(compatible s.x (j::s.y)))
  else true

private def slice (p : Nat) : Bool :=
  (List.range 6).all fun q => (List.range 6).all fun r => (List.range 6).all fun u =>
    if q≤u ∧ u+p+r≤5 ∧ 0<p+q ∧ 0<p+r then shortTest p q r u else true

set_option maxRecDepth 12000
private theorem s0 : slice 0=true := rfl
private theorem s1 : slice 1=true := rfl
private theorem s2 : slice 2=true := rfl
private theorem s3 : slice 3=true := rfl
private theorem s4 : slice 4=true := rfl
private theorem s5 : slice 5=true := rfl

theorem short_root (p q r u : Nat) (qu : q≤u) (room : u+p+r≤5) (pq : 0<p+q) (pr : 0<p+r)
    (m : Model) (real : Realises m (initial p q r u)) (uniq : Unique m) :
    (p=1 ∨ p=3) ∧ ∀ j, m.b j → j ∈ (initial p q r u).y := by
  have pass : slice p=true := by
    rcases (show p=0 ∨ p=1 ∨ p=2 ∨ p=3 ∨ p=4 ∨ p=5 by omega) with h|h|h|h|h|h <;> subst p
    · exact s0
    · exact s1
    · exact s2
    · exact s3
    · exact s4
    · exact s5
  have cq := List.all_eq_true.mp pass q (List.mem_range.mpr (by omega))
  have cr := List.all_eq_true.mp cq r (List.mem_range.mpr (by omega))
  have cu := List.all_eq_true.mp cr u (List.mem_range.mpr (by omega))
  have shape : q≤u ∧ u+p+r≤5 ∧ 0<p+q ∧ 0<p+r := ⟨qu,room,pq,pr⟩
  have ok : shortTest p q r u=true := by simpa only [if_pos shape] using cu
  let s := initial p q r u
  have mandatory := compatible_sublist m uniq s.x s.y real.hitA real.hitB
  change (if compatible s.x s.y then _ else true)=true at ok
  rw [if_pos mandatory] at ok
  simp only [Bool.and_eq_true,decide_eq_true_eq] at ok
  refine ⟨ok.1,?_⟩
  intro j hit
  by_contra absent
  have bad := List.all_eq_true.mp ok.2 j (real.coverB j hit)
  have live : ∀ k ∈ j::s.y, m.b k := by
    intro k hk
    rcases List.mem_cons.mp hk with rfl|hk
    · exact hit
    · exact real.hitB k hk
  have full := compatible_sublist m uniq s.x (j::s.y) real.hitA live
  simp only [if_neg absent,full] at bad
  contradiction

end Green28R12
