import Std.Sat.CNF.Relabel

namespace Green28R06
open Std.Sat

abbrev Chunked := List (List (List Int))

def numeric (groups : Chunked) : CNF Nat :=
  groups.join.map (List.map fun i => (i.natAbs-1, decide (0<i)))

/-- Curried form of a clause. Simultaneously falsifying its literals is impossible. -/
def Deny (p : Nat → Prop) : List Int → Prop
  | [] => False
  | i::is => (if 0<i then ¬p (i.natAbs-1) else p (i.natAbs-1)) → Deny p is

def BaseModel (groups : Chunked) (p : Nat → Prop) : Prop :=
  ∀ (g k : Nat) (c : List Int), (groups[g]?.bind (fun block => block[k]?))=some c → Deny p c

private theorem deny_of_eval (v : Nat → Bool) (c : List Int)
    (h : CNF.Clause.eval v (c.map fun i => (i.natAbs-1, decide (0<i)))=true) :
    Deny (fun k => v k=true) c := by
  induction c with
  | nil => contradiction
  | cons i is ih =>
    intro opposite
    apply ih
    simp only [List.map_cons,CNF.Clause.eval_cons,Bool.or_eq_true] at h
    rcases h with hit | rest
    · by_cases hp : 0<i
      · simp [hp] at hit opposite
        simp_all
      · simp [hp] at hit opposite
        simp_all
    · exact rest

theorem unsat_of_resolution (groups : Chunked)
    (refutation : ∀ p : Nat → Prop, BaseModel groups p → False) : (numeric groups).Unsat := by
  intro v
  cases e : CNF.eval v (numeric groups) with
  | false => rfl
  | true =>
    exfalso
    apply refutation (fun i => v i=true)
    intro g k c mem
    cases hg : groups[g]? with
    | none => simp [hg] at mem
    | some block =>
      have mk : block[k]?=some c := by simpa [hg] using mem
      have bg : block∈groups := List.mem_iff_getElem?.2 ⟨g,hg⟩
      have cb : c∈block := List.mem_iff_getElem?.2 ⟨k,mk⟩
      have entry : c∈groups.join := List.mem_join.mpr ⟨block,bg,cb⟩
      apply deny_of_eval
      exact List.all_eq_true.mp e _ (List.mem_map.mpr ⟨c,entry,rfl⟩)

end Green28R06
