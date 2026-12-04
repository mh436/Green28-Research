import Std

namespace Green28.SupportCheck

/-- All sublists of [n-1, ..., 0], in descending order. -/
def subsets : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => let choices := subsets n
           choices ++ choices.map (n :: ·)

def options (n : Nat) := (subsets n).map (n :: ·)

def alone (S T : List Nat) (i j : Nat) : Bool :=
  S.all fun u => T.all fun v => (u+v != i+j) || (u == i)

def forced (S T : List Nat) (i : Nat) : Bool :=
  T.any fun j => alone S T i j

def classified (S T : List Nat) : Bool :=
  let left := S.filter (forced S T)
  let right := T.filter (forced T S)
  (S.all (forced S T)) || left.any (fun i => right.any fun j => !(alone S T i j))

def degreePair (m n : Nat) : Bool :=
  (options m).all fun S => (options n).all fun T => classified S T

def triangle (bound : Nat) : Bool :=
  (List.range (bound+1)).all fun m =>
    (List.range (bound+1-m)).all fun n => degreePair m n

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 100000 in
theorem through_ten : triangle 10 = true := by decide

#print axioms through_ten

end Green28.SupportCheck
