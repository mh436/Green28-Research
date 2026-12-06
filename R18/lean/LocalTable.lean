import ScalarRows

noncomputable section
namespace Green28R18

structure Five (α : Type) where
  center : α
  first : α
  second : α
  third : α
  fourth : α
deriving DecidableEq, Repr

abbrev Tile := Five Letter
abbrev Masks := Five Nat

def symbols : List Letter := [.zero,.one,.u,.v,.w]
theorem symbol_mem (k : Letter) : k∈symbols := by cases k <;> decide

def tiles : List Tile := symbols.bind fun a=>symbols.bind fun b=>symbols.bind fun c=>
  symbols.bind fun d=>symbols.bind fun e=>[⟨a,b,c,d,e⟩]

theorem tiles_mem (r : Tile) : r∈tiles := by
  rcases r with ⟨a,b,c,d,e⟩
  simp only [tiles,List.mem_bind,List.mem_cons,List.not_mem_nil,or_false]
  exact ⟨a,symbol_mem a,b,symbol_mem b,c,symbol_mem c,d,symbol_mem d,e,symbol_mem e,rfl⟩

def Params.tileSum (p : Params) (r : Tile) : Lin :=
  (p.cross (p.sym r.center)).add
    (((((p.sym r.first).add (p.sym r.second)).add (p.sym r.third)).add (p.sym r.fourth)).scale p.A)
def Params.accepts (p : Params) (r : Tile) : Bool :=
  decide (p.tileSum r=p.const false) || decide (p.tileSum r=p.const true)
def Params.table (p : Params) : List Tile := tiles.filter p.accepts

theorem real_tile {p u w} (test : Realizes p u w) (irr : NoRat u) (r : Tile)
    (bit : IsBit (u*r.center.value u w+r.first.value u w+r.second.value u w+
       r.third.value u w+r.fourth.value u w)) : r∈p.table := by
  apply List.mem_filter.mpr
  refine ⟨tiles_mem r,?_⟩
  have E : (p.tileSum r).val u=(p.A:ℝ)*(p.D:ℝ)*(u*r.center.value u w+r.first.value u w+
        r.second.value u w+r.third.value u w+r.fourth.value u w) := by
    simp only [Params.tileSum,val_add,val_scale,val_cross test,val_sym test]
    ring
  rcases bit with z|o
  · have a : p.tileSum r=p.const false := by
      apply lin_inj irr;rw [E,z];simp [Params.const,Lin.val]
    simp [Params.accepts,a]
  · have a : p.tileSum r=p.const true := by
      apply lin_inj irr;rw [E,o];simp [Params.const,Lin.val]
    simp [Params.accepts,a]

structure Site where
  n : ℤ
  m : ℤ
  i : ℤ
  j : ℤ
deriving DecidableEq, Repr

def Site.pre (s : Site) : Five Site :=
  ⟨s,⟨s.n-1,s.m,s.i,s.j⟩,⟨s.n,s.m-1,s.i,s.j⟩,⟨s.n,s.m,s.i-1,s.j⟩,⟨s.n,s.m,s.i,s.j-1⟩⟩

def FourWord.loc {u w} (W : FourWord u w) (s : Site) : ℤ :=
  W.t+s.n*(-W.t)+s.m*(W.a-W.t)+s.i*(W.b-W.t)+s.j*(W.d-W.t)
def FourWord.atSite {u w} (W : FourWord u w) (s : Site) := W.get (W.loc s)
def FourWord.tile {u w} (W : FourWord u w) (s : Site) : Tile :=
  ⟨W.atSite s,W.atSite s.pre.first,W.atSite s.pre.second,W.atSite s.pre.third,W.atSite s.pre.fourth⟩

theorem site_row {u w} (W : FourWord u w) {p} (R : Realizes p u w) (irr : NoRat u)
    (s : Site) : W.tile s∈p.table := by
  apply real_tile R irr
  have axes : W.loc s.pre.first=W.loc s+W.t ∧ W.loc s.pre.second=W.loc s+W.t-W.a ∧
      W.loc s.pre.third=W.loc s+W.t-W.b ∧ W.loc s.pre.fourth=W.loc s+W.t-W.d := by
    refine ⟨?_,?_,?_,?_⟩ <;> simp only [FourWord.loc,Site.pre] <;> ring
  simpa only [FourWord.tile,FourWord.atSite,axes.1,axes.2.1,axes.2.2.1,axes.2.2.2] using W.binary (W.loc s)

def Letter.index : Letter→ℕ | .zero=>0 | .one=>1 | .u=>2 | .v=>3 | .w=>4
def allowed (m : ℕ) (s : Letter) : Bool := m.testBit s.index
def fits (m : Masks) (r : Tile) : Bool :=
  allowed m.center r.center && allowed m.first r.first && allowed m.second r.second &&
  allowed m.third r.third && allowed m.fourth r.fourth

theorem fits_of {m : Masks} {r : Tile} (c : allowed m.center r.center=true)
    (a : allowed m.first r.first=true) (b : allowed m.second r.second=true)
    (d : allowed m.third r.third=true) (e : allowed m.fourth r.fourth=true) : fits m r=true := by
  simp [fits,c,a,b,d,e]

def Five.pick {α} (r : Five α) : Letter→α
  | .zero=>r.center | .one=>r.first | .u=>r.second | .v=>r.third | .w=>r.fourth

theorem project {tab : List Tile} {r : Tile} (mem : r∈tab) {m : Masks} (inBox : fits m r=true)
    (k : Letter) (out : Nat)
    (test : tab.all (fun e=> !(fits m e) || allowed out (e.pick k))=true) :
    allowed out (r.pick k)=true := by
  have yes:=List.all_eq_true.mp test r mem
  simpa only [inBox,Bool.not_true,Bool.false_or] using yes

theorem empty_box {tab : List Tile} {r : Tile} (mem : r∈tab) {m : Masks} (inBox : fits m r=true)
    (test : tab.all (fun e=> !(fits m e))=true) : False := by
  have no:=List.all_eq_true.mp test r mem
  rw [inBox] at no
  contradiction

theorem full_mask (s : Letter) : allowed 31 s=true := by cases s <;> decide

theorem split_mask {s : Letter} {m : Nat} (h : allowed m s=true) (a b : Nat)
    (test : symbols.all (fun x=> !(allowed m x) || (allowed a x || allowed b x))=true) :
    allowed a s=true ∨ allowed b s=true := by
  have sub:=List.all_eq_true.mp test s (symbol_mem s)
  simpa only [h,Bool.not_true,Bool.false_or,Bool.or_eq_true] using sub
end Green28R18
