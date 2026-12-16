import Packed33
import Lean
open Lean Elab Command Green28R16
namespace Green28R33.SumProof

theorem addEq (a b c d x y : Nat) (p : a+b=c+d) (q : x=y) :
    a+(b+x)=c+(d+y) := by rw [← Nat.add_assoc, ← Nat.add_assoc,p,q]

theorem addNe (a b c d x y : Nat) (p : a+b≠c+d) (q : x=y) :
    a+(b+x)≠c+(d+y) := by rw [← Nat.add_assoc, ← Nat.add_assoc,q];omega

theorem revEq (x y : Nat) (p : x=y) : y=x := p.symm
theorem revNe (x y : Nat) (p : x≠y) : y≠x := Ne.symm p
theorem startLt (a b x y : Nat) (p : a<b) (q : x=y) : a+x<b+y := by omega
theorem nextLt (a b x y : Nat) (p : a<b) (q : x<y) : a+x<b+y := by omega
theorem wrong (x y : Nat) (p : x<y) (q : x=y) : False := p.ne q
theorem shift (x y z w : Nat) (p : x+z=w) : x+(y+z)=y+w := by omega
theorem front (x y z w : Nat) (p : y=z) (q : x+z=w) : x+y=w := by rw [p,q]

theorem xlt (r c s : Nat) (G : Grid r c s) (i j : Nat) (x : Nat.ble (i+1) j=true)
    (y : Nat.ble (j+1) r=true) : G.x i < G.x j :=
  G.xStrict (Nat.le_of_ble_eq_true x) (Nat.le_of_ble_eq_true y)
theorem ylt (r c s : Nat) (G : Grid r c s) (i j : Nat) (x : Nat.ble (i+1) j=true)
    (y : Nat.ble (j+1) c=true) : G.y i < G.y j :=
  G.yStrict (Nat.le_of_ble_eq_true x) (Nat.le_of_ble_eq_true y)

def add (x y : Expr) := mkApp2 (mkConst ``Nat.add) x y
def reflN (x : Expr) := mkApp2 (mkConst ``Eq.refl [.succ .zero]) (mkConst ``Nat) x
def boolTrue := mkApp2 (mkConst ``Eq.refl [.succ .zero]) (mkConst ``Bool) (mkConst ``Bool.true)
def natSum (v : List Expr) := v.foldr add (mkNatLit 0)

-- Produce (rest, proof of x + sum rest = sum original).
def extractOne (x : Expr) : List Expr → Option (List Expr × Expr)
  | [] => none
  | y::ys => do
    if x==y then return (ys,reflN (add x (natSum ys)))
    let (zs,p) ← extractOne x ys
    return (y::zs,mkApp5 (mkConst ``shift) x y (natSum zs) (natSum ys) p)

def normalize : List Expr → List Expr → Option Expr
  | [], [] => some (reflN (mkNatLit 0))
  | [], _ => none
  | x::xs, ys => do
    let (zs,p) ← extractOne x ys
    let q ← normalize xs zs
    return mkApp6 (mkConst ``front) x (natSum xs) (natSum zs) (natSum ys) q p

def sealProof (ns : Name) (id r c K : Nat) (cl : Array Int) (body : Expr) : CommandElabM Unit := do
  let mut tp := mkConst ``False
  let mut val := body
  for h in [0:cl.size] do
    let i := cl.size-1-h
    let p := mkApp2 (mkConst (ns.str ("p" ++ toString cl[i]!.natAbs))) (mkBVar (i+2)) (mkBVar (i+1))
    let atom := if cl[i]!<0 then p else mkNot p
    tp := mkForall `lit .default atom tp
    val := mkLambda `lit .default atom val
  let cap := mkApp2 (mkConst ``Nat.le) (mkBVar 1) (mkNatLit K)
  let grid := mkApp3 (mkConst ``Grid) (mkNatLit r) (mkNatLit c) (mkBVar 0)
  val := mkLambda `s .implicit (mkConst ``Nat) (mkLambda `G .default grid (mkLambda `cap .default cap val))
  tp := mkForall `s .implicit (mkConst ``Nat) (mkForall `G .default grid (mkForall `cap .default cap tp))
  let decl := Declaration.thmDecl {name:=ns.str ("h" ++ toString id),levelParams:=[],type:=tp,value:=val}
  liftTermElabM <| addDecl decl

def parseLine (line : String) : CommandElabM (Array Int) := do
  let mut v := #[]
  for s in line.splitOn " " do
    let some i := s.toInt? | throwError "bad field"
    v := v.push i
  return v

private def linear (ns : Name) (r c K : Nat) (d : Array Int) : CommandElabM Unit := do
  let m := d[1]!.toNat
  let cl := d.extract 2 (2+m)
  let varAt := fun (i : Nat) => mkApp5 (mkConst (if i<r then ``Grid.x else ``Grid.y))
    (mkNatLit r) (mkNatLit c) (mkBVar (m+2)) (mkBVar (m+1)) (mkNatLit (if i<r then i else i-r))
  let mut lhs := []
  let mut rhs := []
  let mut pf := reflN (mkNatLit 0)
  let mut ne := false
  for hit in [0:2] do
    for i in [0:m] do
      let slot := 2+m+5*i
      let w := d[slot]!
      if (decide (cl[i]!>0)) != (hit==1) || w==0 then continue
      let a := varAt d[slot+1]!.toNat
      let b := varAt (r+d[slot+2]!.toNat)
      let f := varAt d[slot+3]!.toNat
      let g := varAt (r+d[slot+4]!.toNat)
      let lit := mkBVar (m-1-i)
      let eq := if (decide (w<0)) != (decide (d.size > 2+6*m)) then mkApp3 (mkConst (if hit==0 then ``revEq else ``revNe)) (add a b) (add f g) lit else lit
      let (u,v,x,y) := if (decide (w<0)) != (decide (d.size > 2+6*m)) then (f,g,a,b) else (a,b,f,g)
      for _ in [0:w.natAbs] do
        pf := mkApp8 (mkConst (if hit==0 then ``addEq else ``addNe)) u v x y (natSum lhs) (natSum rhs) eq pf
        lhs := u::v::lhs
        rhs := x::y::rhs
        ne := hit==1
  let mut lt := false
  for i in [2+6*m:d.size:2] do
    let a := d[i]!.toNat
    let b := d[i+1]!.toNat
    let x := varAt b
    let y := varAt a
    let gt := mkApp8 (mkConst (if a<r then ``xlt else ``ylt)) (mkNatLit r) (mkNatLit c)
      (mkBVar (m+2)) (mkBVar (m+1)) (mkNatLit (if a<r then a else a-r)) (mkNatLit (if a<r then b else b-r)) boolTrue boolTrue
    -- Balance a larger entry on the left with a smaller one on that side.
    pf := mkApp6 (mkConst (if lt then ``nextLt else ``startLt)) y x (natSum lhs) (natSum rhs) gt pf
    rhs := x::rhs
    lhs := y::lhs
    lt := true
  let some perm := normalize lhs rhs | throwError "bad balance {d[0]!}"
  let term := if ne then mkApp pf perm else mkApp4 (mkConst ``wrong) (natSum lhs) (natSum rhs) pf perm
  sealProof ns d[0]!.toNat r c K cl term

elab "integer_roots" r:num c:num k:num data:str : command => do
  let ns ← getCurrNamespace
  for s in data.getString.splitOn "\n" do
    linear ns r.getNat c.getNat k.getNat (← parseLine s)

end Green28R33.SumProof
