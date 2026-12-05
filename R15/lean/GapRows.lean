import GapSemantics
import Resolution

open Green28R06 Std.Sat
namespace Green28R15

def initialRows (m n : Nat) : CNF Atom :=
  factorClauses .ap .au m ++ factorClauses .bp .bu n ++
  (List.range (m+1)).bind fractionClauses ++ [(List.range (m+1)).map fun i => yes (.fraction i)]

def semanticParts (m n : Nat) (hs : List Nat) : List (CNF Atom) :=
  [initialRows m n] ++ (List.range (m+n+1)).map (rowClauses m n) ++ [forbidden m n hs]

theorem join_semantic_parts (m n : Nat) (hs : List Nat) :
    (semanticParts m n hs).join = gapFormula m n hs := by
  simp [semanticParts,gapFormula,specification,initialRows,List.bind,List.append_assoc]

theorem decode_groups (groups : List Chunked) (f : Nat → Atom) :
    (numeric groups.join).relabel f = (groups.map fun part => (numeric part).relabel f).join := by
  induction groups with
  | nil => rfl
  | cons g gs ih =>
    have add (a b : Chunked) : numeric (a++b)=numeric a++numeric b := by
      simp only [numeric,List.join_append,List.map_append]
    simp only [List.join_cons,List.map_cons,add,CNF.relabel_append,ih]

end Green28R15
