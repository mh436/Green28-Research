import BandTight

namespace Green28R12
open Green28R04

/-- Predicates on finite row coordinates. The three fields are proved for the
actual factorization before a support certificate can be used. -/
structure Model where
  a : Nat → Prop
  b : Nat → Prop
  ua : Nat → Prop
  ub : Nat → Prop
  gap : ∀ i j, a i → b j → 27<i+j → i+j<38 → False
  single : ∀ i j, a i → b j →
    (∀ k l, a k → b l → k+l=i+j → k=i) → ua i ∧ ub j
  clash : ∀ i j k l, ua i → ub j → a k → b l → k+l=i+j → k=i

def Unique (m : Model) : Prop :=
  ∀ i j k l, m.a i → m.b j → m.a k → m.b l → k+l=i+j → k=i

structure Box where
  a : List Nat
  b : List Nat
  x : List Nat
  y : List Nat
  ma : List Nat
  mb : List Nat

structure Realises (m : Model) (s : Box) : Prop where
  coverA : ∀ i, m.a i → i ∈ s.a
  coverB : ∀ j, m.b j → j ∈ s.b
  hitA : ∀ i ∈ s.x, m.a i
  hitB : ∀ j ∈ s.y, m.b j
  oneA : ∀ i ∈ s.ma, m.ua i
  oneB : ∀ j ∈ s.mb, m.ub j

inductive Trace where
  | done
  | gap (i j : Nat)
  | clash (i j k l : Nat)
  | mark (i j : Nat) (next : Trace)
  | sa (k : Nat) (off present : Trace)
  | sb (k : Nat) (off present : Trace)

def isolated (s : Box) (i j : Nat) : Bool :=
  s.a.all fun k => s.b.all fun l => decide (k+l=i+j → k=i)

def check : Trace → Box → Bool
  | .done, s => s.a.all fun i => s.b.all fun j => isolated s i j
  | .gap i j, s => decide (i ∈ s.x ∧ j ∈ s.y ∧ 27<i+j ∧ i+j<38)
  | .clash i j k l, s => decide (i ∈ s.ma ∧ j ∈ s.mb ∧ k ∈ s.x ∧ l ∈ s.y ∧ k+l=i+j ∧ k≠i)
  | .mark i j next, s =>
    decide (i ∈ s.x ∧ j ∈ s.y) && (isolated s i j && check next {s with ma:=i::s.ma, mb:=j::s.mb})
  | .sa i off present, s =>
    check off {s with a:=s.a.filter fun k => decide (k≠i)} && check present {s with x:=i::s.x}
  | .sb j off present, s =>
    check off {s with b:=s.b.filter fun l => decide (l≠j)} && check present {s with y:=j::s.y}

private theorem isolated_sound {m : Model} {s : Box} (real : Realises m s) {i j : Nat}
    (ok : isolated s i j = true) : ∀ k l, m.a k → m.b l → k+l=i+j → k=i := by
  intro k l hk hl eq
  have only := List.all_eq_true.mp (List.all_eq_true.mp ok k (real.coverA k hk)) l (real.coverB l hl)
  exact (of_decide_eq_true only) eq

theorem check_sound (tr : Trace) (s : Box) (m : Model) (real : Realises m s)
    (ok : check tr s = true) : Unique m := by
  induction tr generalizing s with
  | done =>
    intro i j k l ai bj ak bl eq
    have iso := List.all_eq_true.mp (List.all_eq_true.mp ok i (real.coverA i ai)) j (real.coverB j bj)
    exact isolated_sound real iso k l ak bl eq
  | gap i j =>
    obtain ⟨hi,hj,lo,up⟩ := of_decide_eq_true ok
    exact (m.gap i j (real.hitA i hi) (real.hitB j hj) lo up).elim
  | clash i j k l =>
    obtain ⟨hi,hj,hk,hl,eq,ne⟩ := of_decide_eq_true ok
    exact (ne (m.clash i j k l (real.oneA i hi) (real.oneB j hj)
      (real.hitA k hk) (real.hitB l hl) eq)).elim
  | mark i j next ih =>
    change (_ && (_ && _)) = true at ok
    simp only [Bool.and_eq_true, decide_eq_true_eq] at ok
    obtain ⟨⟨ai,bj⟩,iso,tail⟩ := ok
    obtain ⟨a1,b1⟩ := m.single i j (real.hitA i ai) (real.hitB j bj) (isolated_sound real iso)
    apply ih _ _ tail
    refine {real with oneA:=?_, oneB:=?_}
    · intro k hk
      rcases List.mem_cons.mp hk with rfl | hk
      · exact a1
      · exact real.oneA k hk
    · intro l hl
      rcases List.mem_cons.mp hl with rfl | hl
      · exact b1
      · exact real.oneB l hl
  | sa i off present ih0 ih1 =>
    change (_ && _) = true at ok
    simp only [Bool.and_eq_true] at ok
    obtain ⟨zero,pos⟩ := ok
    by_cases hit : m.a i
    · apply ih1 _ _ pos
      refine {real with hitA:=?_}
      intro k hk
      rcases List.mem_cons.mp hk with rfl | hk
      · exact hit
      · exact real.hitA k hk
    · apply ih0 _ _ zero
      refine {real with coverA:=?_}
      intro k hk
      exact List.mem_filter.mpr ⟨real.coverA k hk, decide_eq_true (fun e => hit (e ▸ hk))⟩
  | sb j off present ih0 ih1 =>
    change (_ && _) = true at ok
    simp only [Bool.and_eq_true] at ok
    obtain ⟨zero,pos⟩ := ok
    by_cases hit : m.b j
    · apply ih1 _ _ pos
      refine {real with hitB:=?_}
      intro l hl
      rcases List.mem_cons.mp hl with rfl | hl
      · exact hit
      · exact real.hitB l hl
    · apply ih0 _ _ zero
      refine {real with coverB:=?_}
      intro l hl
      exact List.mem_filter.mpr ⟨real.coverB l hl, decide_eq_true (fun e => hit (e ▸ hl))⟩

private instance (p q r u m e : Nat) : Decidable (TightA 5 p q r u m e) := by
  unfold TightA
  infer_instance

private instance (p q r m e : Nat) : Decidable (TightB 5 p q r m e) := by
  unfold TightB
  infer_instance

def initial (p q r u : Nat) : Box :=
  ⟨(List.range 44).filter fun k => decide (TightA 5 p q r u (k/11) (k%11)),
   (List.range 33).filter fun k => decide (TightB 5 p q r (k/11) (k%11)),
   [0,11+(p+r),22+(5-q),33+(5+p)], [0,11+u,22+(5-p)],
   [0,33+(5+p)], [0,22+(5-p)]⟩

theorem mem_initial_a {p q r u i : Nat} :
    i ∈ (initial p q r u).a ↔ TightA 5 p q r u (i/11) (i%11) := by
  simp only [initial, List.mem_filter, List.mem_range, decide_eq_true_eq]
  exact ⟨And.right, fun h => ⟨by rcases h with h|h|h|h <;> omega, h⟩⟩

theorem mem_initial_b {p q r u i : Nat} :
    i ∈ (initial p q r u).b ↔ TightB 5 p q r (i/11) (i%11) := by
  simp only [initial, List.mem_filter, List.mem_range, decide_eq_true_eq]
  exact ⟨And.right, fun h => ⟨by rcases h with h|h|h <;> omega, h⟩⟩

def Certified (p q r u : Nat) : Prop := ∃ tr, check tr (initial p q r u) = true

end Green28R12
