import SectorResolution

open Lean Elab Command

namespace Green28R28.Trace

/- A term compiler for the same slot programs used by R16 and R27. It constructs
   bound variables directly rather than abstracting every suffix repeatedly.
   The proof value and stated type are both passed to Lean's declaration checker. -/
private def atom (ns : Name) (d : Nat) (l : Int) : Expr :=
  let p := mkApp2 (mkConst (ns.str ("p" ++ toString l.natAbs))) (mkBVar (d+2)) (mkBVar (d+1))
  if l>0 then p else mkNot p

private def fields (s : String) : CommandElabM (Array Int) := do
  let mut ans := #[]
  for w in s.splitOn " " do
    let some i := w.toInt? | throwError "invalid integer"
    ans := ans.push i
  return ans

/-- At depth d the open context is s, G, cap followed by d proof slots.
    While deriving a new slot, zero denotes the extra assumption being refuted. -/
private def build (ns : Name) (r c K : Nat) (line : String) : CommandElabM Unit := do
  let header::rest := line.splitOn ";" | throwError "empty program"
  let hd ← fields header
  let some id := hd[0]? | throwError "no clause"
  let cl := hd.extract 1 hd.size
  let mut lets : Array (Expr × Expr) := #[]
  let mut result : Option Expr := none
  for part in rest do
    if result.isSome then throwError "trailing data after conflict"
    let h ← fields part
    unless h.size ≥ 2 do throwError "short instruction"
    let lit := h[0]!
    let d := cl.size + lets.size
    let j := if lit = 0 then d else d+1
    let mut term := mkApp3 (mkConst (ns.str ("h" ++ toString h[1]!.toNat)))
      (mkBVar (j+2)) (mkBVar (j+1)) (mkBVar j)
    for pos in [2:h.size] do
      let i := h[pos]!.toNat
      if i>d || (i==0 && lit==0) then throwError "bad slot"
      term := mkApp term (mkBVar (if i=0 then 0 else j-i))
    if lit = 0 then
      result := some term
    else
      let out := atom ns d lit
      let fn := mkLambda `opp .default (atom ns d (-lit)) term
      let pf := if lit>0 then mkApp2 (mkConst ``Classical.byContradiction) out fn else fn
      lets := lets.push (out,pf)
  let some finalTerm := result | throwError "missing conflict"
  let mut value := finalTerm
  for (tp,pf) in lets.reverse do
    value := .letE `derived tp pf value false
  let mut type := mkConst ``False
  for i in [0:cl.size] do
    let k := cl.size-1-i
    let tp := atom ns k (-cl[k]!)
    value := mkLambda `lit .default tp value
    type := mkForall `lit .default tp type
  let cap := mkApp2 (mkConst ``Nat.le) (mkBVar 1) (mkNatLit K)
  let grid := mkApp3 (mkConst ``Green28R16.Grid) (mkNatLit r) (mkNatLit c) (mkBVar 0)
  value := mkLambda `s .implicit (mkConst ``Nat) (mkLambda `G .default grid (mkLambda `cap .default cap value))
  type := mkForall `s .implicit (mkConst ``Nat) (mkForall `G .default grid (mkForall `cap .default cap type))
  let decl := Declaration.thmDecl {name:=ns.str ("h" ++ toString id.toNat),levelParams:=[],type,value}
  liftTermElabM <| addDecl decl

elab "direct_rup" r:num c:num k:num data:str : command => do
  if Lean.debug.skipKernelTC.get (← getOptions) then throwError "kernel checking must be enabled"
  let ns ← getCurrNamespace
  for line in data.getString.splitOn "\n" do
    build ns r.getNat c.getNat k.getNat line

end Green28R28.Trace
