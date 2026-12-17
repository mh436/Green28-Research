import Axis40

noncomputable section
open Polynomial Green28R34 Green28R38
namespace Green28R40

variable {t : Row}

/-- Two possible quadratic coordinates in {0,1}, which use both remaining
    fractional values and hence force the linear-coordinate criterion. -/
def Pair (b : Book t) : Prop :=
  At (b.L (2*b.p)) 1 1 ∧ At (b.L (3*b.p)) 0 1

def Remaining (t : Row) (z : Letter) : Prop :=
  (t.m=2 ∧ t.k= -1 ∧ At z 0 0) ∨
  (t.m=3 ∧ t.k= -1 ∧ At z (-1) 0) ∨
  (t.m=3 ∧ t.k=0 ∧ At z (-1) 1)

theorem split_numbers {x y q r f : ℤ} (bd : Band t) (bx : digit x) (by' : digit y)
    (br : digit r) (bf : digit f) (rr : r=1+2*x+t.k) (qq : q=y+1-t.m+x)
    (ff : f=y+q+t.k*r+x*((1+x)+t.k)) :
    x=0 ∧ ((r=1 ∧ q=0) ∨ (y=1 ∧
       ((t.m=2 ∧ t.k= -1 ∧ q=0 ∧ r=0) ∨ (t.m=3 ∧ t.k= -1 ∧ q= -1 ∧ r=0) ∨
         (t.m=3 ∧ t.k=0 ∧ q= -1 ∧ r=1)))) := by
  unfold Band at bd
  unfold digit at by' bf
  rcases bx with hx|hx <;> rcases br with hr|hr <;>
    simp only [hx,hr,mul_one,mul_zero,one_mul,zero_mul] at ff <;> omega

theorem Third.split {b : Book t} (p : Third b) (bd : Band t) (rb : RBits b) :
    Pair b ∨ (At (b.L (2*b.p)) 1 1 ∧ (b.L (3*b.p)).v=1 ∧ Remaining t (b.L (3*b.p)) ∧
       State b.b (mask b.p [1,0,1]) (3*b.p+1)) := by
  have hp := b.hp
  have xs := (b.legal (2*b.p) (by omega)).v
  have ys := (b.legal (3*b.p) (by omega)).v
  have f := p.r4
  rw [p.q2] at f
  obtain ⟨z,h⟩ := split_numbers bd xs ys (rb _) (rb _) p.r3 p.q3 f
  have a2 : At (b.L (2*b.p)) 1 1 := ⟨p.q2.trans (by rw [z,add_zero]),p.r2⟩
  rcases h with ⟨r,q⟩|⟨y,rest⟩
  · exact .inl ⟨a2,q,r⟩
  · exact .inr ⟨a2,y,rest,by simpa only [y,z] using p.st⟩

end Green28R40
