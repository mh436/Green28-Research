import LevelLemmas
import Lean

open Lean Meta Elab Command

namespace Green28R16.Resolution

/-- The certificate emitter builds ordinary proof terms for reverse unit propagation. -/
private structure Hint where
  lit : Int
  refId : Nat
  args : Array Nat

private def targetAtom (ns : Name) (s G : Expr) (l : Int) : Expr :=
  mkApp2 (mkConst (ns.str ("p" ++ toString l.natAbs))) s G

private def signed (ns : Name) (s G : Expr) (l : Int) : Expr :=
  let a := targetAtom ns s G l
  if l>0 then a else mkNot a

private partial def certify (ns : Name) (s G cap : Expr) (hs : List Hint) (ctx : Array Expr) :
    MetaM Expr := do
  let h::rest := hs | throwError "missing final conflict"
  let applyHint (arg : Expr) : MetaM Expr := do
    let mut f := mkApp3 (mkConst (ns.str ("h" ++ toString h.refId))) s G cap
    for i in h.args do
      if i=0 then f := mkApp f arg
      else
        let some v := ctx[i-1]? | throwError "unknown proof position {i}"
        f := mkApp f v
    return f
  if h.lit=0 then
    unless rest.isEmpty && !h.args.contains 0 do throwError "invalid final application"
    applyHint (mkConst ``False)
  else
    let out := signed ns s G h.lit
    let input := signed ns s G (-h.lit)
    let proof ← withLocalDeclD `opp input fun a => do
      let term ← applyHint a
      let fn ← mkLambdaFVars #[a] term
      return if h.lit>0 then mkApp2 (mkConst ``Classical.byContradiction) out fn else fn
    withLetDecl `derived out proof fun w => do
      let result ← certify ns s G cap rest (ctx.push w)
      mkLetFVars #[w] result

private def fields (s : String) : CommandElabM (Array Int) := do
  let mut ans := #[]
  for w in s.splitOn " " do
    unless w.isEmpty do
      let some i := w.toInt? | throwError "invalid proof integer"
      ans := ans.push i
  return ans

private def build (ns : Name) (r c K id : Nat) (cl : Array Int) (proof : List Hint) : MetaM Unit := do
  withLocalDecl `s .implicit (mkConst ``Nat) fun s =>
    withLocalDeclD `G (mkApp3 (mkConst ``Green28R16.Grid) (mkNatLit r) (mkNatLit c) s) fun G =>
      withLocalDeclD `cap (mkApp2 (mkConst ``Nat.le) s (mkNatLit K)) fun cap => do
        let vars := cl.map fun l => (`lit,fun (_ : Array Expr) => pure (signed ns s G (-l)))
        withLocalDeclsD vars fun xs => do
          let value ← certify ns s G cap proof xs
          let vs := #[s,G,cap]++xs
          let value ← mkLambdaFVars vs value
          let type ← mkForallFVars vs (mkConst ``False)
          addDecl (.thmDecl {name:=ns.str ("h"++toString id),levelParams:=[],type,value})

/-- The only declarations emitted here are kernel-checked theorems. -/
elab "grid_rup" r:num c:num k:num data:str : command => do
  if Lean.debug.skipKernelTC.get (← getOptions) then throwError "kernel checking must be enabled"
  let ns ← getCurrNamespace
  for line in data.getString.splitOn "\n" do
    unless line.isEmpty do
      let first::tail := line.splitOn ";" | throwError "empty proof"
      let header ← fields first
      let some id := header[0]? | throwError "empty header"
      let mut hints := #[]
      for part in tail do
        let f ← fields part
        unless f.size≥2 do throwError "incomplete hint"
        hints := hints.push {lit:=f[0]!,refId:=f[1]!.toNat,args:=(f.extract 2 f.size).map Int.toNat : Hint}
      liftTermElabM <| build ns r.getNat c.getNat k.getNat id.toNat (header.extract 1 header.size) hints.toList

end Green28R16.Resolution
