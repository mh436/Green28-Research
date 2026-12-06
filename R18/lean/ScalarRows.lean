import FourWord

noncomputable section
namespace Green28R18

structure Counts where
  i : ℕ
  j : ℕ
  k : ℕ
deriving DecidableEq, Repr

def shortCounts : List Counts := [⟨0,0,0⟩,⟨0,0,1⟩,⟨0,0,2⟩,⟨0,0,3⟩,⟨0,0,4⟩,⟨0,1,0⟩,⟨0,1,1⟩,⟨0,1,2⟩,⟨0,1,3⟩,⟨0,2,0⟩,⟨0,2,1⟩,⟨0,2,2⟩,⟨0,3,0⟩,⟨0,3,1⟩,⟨0,4,0⟩,⟨1,0,0⟩,⟨1,0,1⟩,⟨1,0,2⟩,⟨1,0,3⟩,⟨1,1,0⟩,⟨1,1,1⟩,⟨1,1,2⟩,⟨1,2,0⟩,⟨1,2,1⟩,⟨1,3,0⟩,⟨2,0,0⟩,⟨2,0,1⟩,⟨2,0,2⟩,⟨2,1,0⟩,⟨2,1,1⟩,⟨2,2,0⟩,⟨3,0,0⟩,⟨3,0,1⟩,⟨3,1,0⟩,⟨4,0,0⟩]

theorem short_counts_mem (i j k : ℕ) (h : i+j+k≤4) : (⟨i,j,k⟩ : Counts)∈shortCounts := by
  have hi : i≤4:=by omega
  have hj : j≤4:=by omega
  have hk : k≤4:=by omega
  have split (z:ℕ) (hz:z≤4) : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 := by omega
  rcases split i hi with rfl|rfl|rfl|rfl|rfl <;> rcases split j hj with rfl|rfl|rfl|rfl|rfl <;>
    rcases split k hk with rfl|rfl|rfl|rfl|rfl <;> first | omega | decide

def Counts.eqn (c : Counts) (u w x : ℝ) : Prop :=
  u*x+(c.i:ℝ)*u+(c.j:ℝ)*(1-u)+(c.k:ℝ)*w=1

def HasRow (u w : ℝ) (s : Letter) := ∃ c∈shortCounts, c.eqn u w (s.value u w)

structure Rows (u w : ℝ) : Prop where
  atU : HasRow u w .u
  atV : HasRow u w .v
  atW : HasRow u w .w

structure Lin where
  x : ℤ
  y : ℤ
deriving DecidableEq, Repr

def Lin.add (s t : Lin) : Lin := ⟨s.x+t.x,s.y+t.y⟩
def Lin.scale (k : ℤ) (s : Lin) : Lin := ⟨k*s.x,k*s.y⟩
def Lin.val (s : Lin) (u : ℝ) : ℝ := (s.x:ℝ)+(s.y:ℝ)*u

theorem val_add (a b : Lin) (u : ℝ) : (a.add b).val u=a.val u+b.val u := by
  simp [Lin.add,Lin.val];ring
theorem val_scale (n : ℤ) (a : Lin) (u : ℝ) : (a.scale n).val u=(n:ℝ)*a.val u := by
  simp [Lin.scale,Lin.val];ring

theorem lin_inj {u : ℝ} (irr : NoRat u) {s t : Lin} (e : s.val u=t.val u) : s=t := by
  have ev : ((((s.x-t.x:ℤ):ℚ):ℝ))+((((s.y-t.y:ℤ):ℚ):ℝ))*u=0 := by
    push_cast;unfold Lin.val at e;linarith only [e,show ((s.y:ℝ)-t.y)*u=s.y*u-t.y*u by ring]
  obtain ⟨a,b⟩:=affine_unique irr ev
  have ax : s.x-t.x=0 := by exact_mod_cast a
  have by' : s.y-t.y=0 := by exact_mod_cast b
  cases s;cases t;dsimp only at ax by';congr <;> omega

/-- The integer parameters represent A*u²+B*u+C=0 and D*w=X+Y*u. -/
structure Params where
  A : ℤ
  B : ℤ
  C : ℤ
  D : ℤ
  X : ℤ
  Y : ℤ
deriving DecidableEq, Repr

structure Realizes (p : Params) (u w : ℝ) : Prop where
  quad : (p.A:ℝ)*u^2+(p.B:ℝ)*u+p.C=0
  weight : (p.D:ℝ)*w=(p.X:ℝ)+(p.Y:ℝ)*u

def Params.sym (p : Params) : Letter→Lin
  | .zero=>⟨0,0⟩ | .one=>⟨p.D,0⟩ | .u=>⟨0,p.D⟩ | .v=>⟨p.D,-p.D⟩ | .w=>⟨p.X,p.Y⟩
def Params.cross (p : Params) (s : Lin) : Lin := ⟨-p.C*s.y,p.A*s.x-p.B*s.y⟩
def Params.const (p : Params) (b : Bool) : Lin := ⟨if b then p.A*p.D else 0,0⟩

theorem val_sym {p u w} (test : Realizes p u w) (s : Letter) :
    (p.sym s).val u=(p.D:ℝ)*s.value u w := by
  cases s <;> simp only [Params.sym,Lin.val,Letter.value,Int.cast_zero,Int.cast_neg] <;>
    first | exact test.weight.symm | ring

theorem val_cross {p u w} (test : Realizes p u w) (v : Lin) :
    (p.cross v).val u=(p.A:ℝ)*u*v.val u := by
  simp only [Params.cross,Lin.val,Int.cast_neg,Int.cast_mul,Int.cast_sub]
  have e:=congrArg (fun z:ℝ=>(v.y:ℝ)*z) test.quad
  dsimp only at e
  nlinarith only [e]

def Params.csum (p : Params) (s : Letter) (c : Counts) : Lin :=
  (p.cross (p.sym s)).add (((((p.sym .u).scale c.i).add ((p.sym .v).scale c.j)).add
    ((p.sym .w).scale c.k)).scale p.A)

theorem counts_correct {p : Params} {u w} (test : Realizes p u w) (irr : NoRat u)
    {s : Letter} {c : Counts} (e : c.eqn u w (s.value u w)) : p.csum s c=p.const true := by
  apply lin_inj irr
  have rhs : (p.const true).val u=(p.A:ℝ)*p.D := by simp [Params.const,Lin.val]
  rw [rhs]
  simp only [Params.csum,val_add,val_cross test,val_scale,val_sym test,Int.cast_natCast,
    show Letter.value u w .u=u by rfl,show Letter.value u w .v=1-u by rfl,show Letter.value u w .w=w by rfl]
  unfold Counts.eqn at e
  have h:=congrArg (fun z:ℝ=>(p.A:ℝ)*(p.D:ℝ)*z) e
  dsimp only at h
  nlinarith only [h]

theorem no_scalar_row {p : Params} {u w : ℝ} (test : Realizes p u w) (irr : NoRat u)
    (s : Letter) (row : HasRow u w s)
    (bad : shortCounts.any (fun c=>decide (p.csum s c=p.const true))=false) : False := by
  obtain ⟨c,hc,e⟩:=row
  have ok := counts_correct test irr e
  have live : shortCounts.any (fun k=>decide (p.csum s k=p.const true))=true :=
    List.any_eq_true.mpr ⟨c,hc,decide_eq_true ok⟩
  rw [bad] at live
  contradiction

end Green28R18
