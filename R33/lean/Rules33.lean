import Integer33
open Lean Elab Command Green28R16
namespace Green28R33.SumProof

theorem baseLow (r c s : ℕ) (G : Grid r c s) (i j n : ℕ)
    (a : decide (Keep r c i j)=true) (b : Nat.ble n (i+j)=true) :
    n ≤ level G (G.x i+G.y j) :=
  low G (of_decide_eq_true a) (Nat.le_of_ble_eq_true b)

theorem baseHigh (r c s : ℕ) (G : Grid r c s) (i j n K : ℕ) (cap : s≤K)
    (a : decide (Keep r c i j)=true) (b : Nat.ble (K+i+j) (n+r+c)=true) :
    ¬n ≤ level G (G.x i+G.y j) :=
  high G cap (of_decide_eq_true a) (Nat.lt_succ_of_le (Nat.le_of_ble_eq_true b))

theorem edge (r c s : ℕ) (G : Grid r c s) (i j k l n : ℕ)
    (a : decide (Keep r c i j)=true) (b : decide (Keep r c k l)=true)
    (d : decide ((i<k ∧ j=l) ∨ (i=k ∧ j<l))=true)
    (p : n ≤ level G (G.x i+G.y j)) (q : ¬n+1 ≤ level G (G.x k+G.y l)) : False :=
  level_step (step G (of_decide_eq_true a) (of_decide_eq_true b) (of_decide_eq_true d)) p q

theorem splitCell (r c s : ℕ) (G : Grid r c s) (i j k l n : ℕ)
    (a : decide (Keep r c i j)=true) (b : decide (Keep r c k l)=true)
    (ne : G.x i+G.y j≠G.x k+G.y l)
    (p : n ≤ level G (G.x i+G.y j)) (q : ¬n+1 ≤ level G (G.x i+G.y j))
    (u : n ≤ level G (G.x k+G.y l)) (v : ¬n+1 ≤ level G (G.x k+G.y l)) : False :=
  separate G (of_decide_eq_true a) (of_decide_eq_true b) ne p q u v

theorem down (r c s : ℕ) (G : Grid r c s) (i j n : ℕ)
    (p : n+1 ≤ level G (G.x i+G.y j)) (q : ¬n ≤ level G (G.x i+G.y j)) : False :=
  level_nest p q

theorem sameL (r c s : ℕ) (G : Grid r c s) (i j k l n : ℕ)
    (h : G.x i+G.y j=G.x k+G.y l) (p : n ≤ level G (G.x i+G.y j))
    (q : ¬n ≤ level G (G.x k+G.y l)) : False := ident G h p q

theorem sameR (r c s : ℕ) (G : Grid r c s) (i j k l n : ℕ)
    (h : G.x k+G.y l=G.x i+G.y j) (p : n ≤ level G (G.x i+G.y j))
    (q : ¬n ≤ level G (G.x k+G.y l)) : False := ident G h.symm p q

theorem unitL (r c s : ℕ) (G : Grid r c s) (i j k l : ℕ)
    (bd : decide (i<r ∧ j<c ∧ k<r ∧ l<c ∧ k≠i)=true)
    (a : G.a i=1) (b : G.b j=1) (h : G.x i+G.y j=G.x k+G.y l) : False := by
  obtain ⟨hi,hj,hk,hl,hne⟩:=of_decide_eq_true bd
  exact hne (G.unique hi hj hk hl a b h.symm).1

theorem unitR (r c s : ℕ) (G : Grid r c s) (i j k l : ℕ)
    (bd : decide (i<r ∧ j<c ∧ k<r ∧ l<c ∧ k≠i)=true)
    (a : G.a i=1) (b : G.b j=1) (h : G.x k+G.y l=G.x i+G.y j) : False :=
  unitL r c s G i j k l bd a b h.symm

-- Field values specify indices of variables in scope. Zero denotes a geometric bound.
def simple (ns : Name) (r c K : Nat) (d : Array Int) : CommandElabM Unit := do
  let m := d[1]!.toNat
  let cl := d.extract 2 (2+m)
  let idx := fun (n : Nat) => d[m+2+n]!.toNat
  let tag := idx 0
  let a := mkNatLit (idx 1)
  let b := mkNatLit (idx 2)
  let x := mkNatLit (idx 3)
  let y := mkNatLit (idx 4)
  let h := idx 5
  let n := mkNatLit h
  let slot := fun (t : Nat) => mkBVar (m-t)
  let fn := fun (name : Name) => mkApp4 (mkConst name) (mkNatLit r) (mkNatLit c) (mkBVar (m+2)) (mkBVar (m+1))
  let lit := fun (atId : Nat) (pos : Bool) (i j : Expr) (z : Nat) =>
    if idx atId != 0 then slot (idx atId)
    else if pos then mkApp5 (fn ``baseLow) i j (mkNatLit z) boolTrue boolTrue
    else mkApp7 (fn ``baseHigh) i j (mkNatLit z) (mkNatLit K) (mkBVar m) boolTrue boolTrue
  let term := match tag with
    | 0 => mkApp5 (fn ``down) a b n (lit 6 true a b (h+1)) (lit 7 false a b h)
    | 1 => mkAppN (fn ``edge) #[a,b,x,y,n,boolTrue,boolTrue,boolTrue,lit 6 true a b h,lit 7 false x y (h+1)]
    | 2 | 3 => mkApp8 (fn (if tag==2 then ``sameL else ``sameR)) a b x y n
           (slot 1) (lit 6 true a b h) (lit 7 false x y h)
    | 4 => mkAppN (fn ``splitCell) #[a,b,x,y,n,boolTrue,boolTrue,slot 1,
           lit 6 true a b h,lit 7 false a b (h+1),lit 8 true x y h,lit 9 false x y (h+1)]
    | _ => mkApp8 (fn (if tag==5 then ``unitL else ``unitR)) a b x y boolTrue (slot 1) (slot 2) (slot 3)
  sealProof ns d[0]!.toNat r c K cl term

elab "packed_roots" r:num c:num k:num data:str : command => do
  let ns ← getCurrNamespace
  for s in data.getString.splitOn "\n" do
    simple ns r.getNat c.getNat k.getNat (← parseLine s)

end Green28R33.SumProof
