import Std.Sat.CNF.Relabel

namespace Green28R06
open Std.Sat

inductive Atom where
  | ap (i : Nat)
  | au (i : Nat)
  | bp (j : Nat)
  | bu (j : Nat)
  | fraction (i : Nat)
  | pair (i j : Nat)
  deriving DecidableEq, Inhabited, Repr

inductive Tag where
  | zero | one | frac
  deriving DecidableEq, Inhabited, Repr

abbrev Word := List Tag
abbrev Profile := Word × Word
abbrev Lit := Atom × Bool
abbrev Clause := CNF.Clause Atom

def yes (a : Atom) : Lit := (a, true)
def no (a : Atom) : Lit := (a, false)

def factorClauses (pos unit : Nat → Atom) (d : Nat) : CNF Atom :=
  ((List.range (d+1)).map fun i => [no (unit i), yes (pos i)]) ++
    [[yes (unit 0)], [yes (unit d)]]

def fractionClauses (i : Nat) : CNF Atom :=
  [[no (.fraction i), yes (.ap i)], [no (.fraction i), no (.au i)],
   [yes (.fraction i), no (.ap i), yes (.au i)]]

def row (m n h : Nat) : List Nat :=
  (List.range (m+1)).filter fun i => decide (i≤h ∧ h-i≤n)

def pairClauses (i j : Nat) : CNF Atom :=
  [[no (.pair i j), yes (.ap i)], [no (.pair i j), yes (.bp j)],
   [yes (.pair i j), no (.ap i), no (.bp j)]]

def rowRules (indices : List Nat) (h i : Nat) : CNF Atom :=
  let others := indices.filter fun k => decide (k≠i)
  let p := Atom.pair i (h-i)
  let alternatives := others.map fun k => yes (.pair k (h-k))
  [no p :: yes (.au i) :: alternatives, no p :: yes (.bu (h-i)) :: alternatives] ++
    others.map fun k => [no (.au i), no (.bu (h-i)), no (.pair k (h-k))]

def rowClauses (m n h : Nat) : CNF Atom :=
  let indices := row m n h
  (indices.bind fun i => pairClauses i (h-i)) ++ indices.bind (rowRules indices h)

def blockTag (pos unit : Atom) : Tag → Clause
  | .zero => [yes pos]
  | .one  => [no unit]
  | .frac => [no pos, yes unit]

def blockWord (pos unit : Nat → Atom) (w : Word) : Clause :=
  w.enum.bind fun it => blockTag (pos it.1) (unit it.1) it.2

def blockProfile (w : Profile) : Clause :=
  blockWord .ap .au w.1 ++ blockWord .bp .bu w.2

def specification (m n : Nat) (profiles : List Profile) : CNF Atom :=
  factorClauses .ap .au m ++ factorClauses .bp .bu n ++
  (List.range (m+1)).bind fractionClauses ++
  [(List.range (m+1)).map fun i => yes (.fraction i)] ++
  (List.range (m+n+1)).bind (rowClauses m n) ++ profiles.map blockProfile

/-- DIMACS variable v is represented by the zero-based Std CNF variable v-1. -/
def variableTable (m n : Nat) : List Atom :=
  ((List.range (m+1)).bind fun i => [.ap i, .au i]) ++
  ((List.range (n+1)).bind fun j => [.bp j, .bu j]) ++
  (List.range (m+1)).map Atom.fraction ++
  (List.range (m+n+1)).bind fun h => (row m n h).map fun i => .pair i (h-i)

def decode (m n v : Nat) : Atom := ((variableTable m n)[v]?).getD (.au 0)

end Green28R06
