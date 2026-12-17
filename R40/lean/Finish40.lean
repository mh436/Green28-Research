import LastGap40
import Split40

noncomputable section
open Polynomial Green28R34 Green28R38
namespace Green28R40

variable {t : Row}

/-- If the first and second quadratic weights have different linear coordinates,
    a further nonstandard affine weight would force a fourth fractional value. -/
def Four (b : Book t) : Prop :=
  At (b.L (2*b.p)) 1 1 ∧ At (b.L (3*b.p)) (-1) 1 ∧
  (b.L (4*b.p)).r=0 ∧ (b.L (4*b.p)).q≤ -1

theorem Book.fifth (b : Book t) (rb : RBits b) (stop : HalfStop b) (s : Third b)
    (k : t.k= -1) (m : t.m=2 ∨ t.m=3)
    (q2 : (b.L (2*b.p)).q=1)
    (r3 : (b.L (3*b.p)).r=0) (q3 : (b.L (3*b.p)).q=2-t.m)
    (q4 : (b.L (4*b.p)).q=1) (r4 : (b.L (4*b.p)).r=3-t.m)
    (st : State b.b (mask b.p [1,0,1,0]) (4*b.p+1)) : False := by
  have hp := b.hp
  have law := b.legal (4*b.p) (by omega)
  have u4 := law.occupied (.inr (by omega))
  have w4 : (b.L (4*b.p)).w=1 := by
    rcases rb (4*b.p) with no|yes
    · exact law.touch no q4
    · exact law.one yes q4
  have g : Gap t [1,0,1,0] := m.elim (fun e => gap_four e k) (fun e => gap_four_three e k)
  obtain ⟨n5,r6,_⟩ := b.probe (b.interval (cs:=[1,0,1,0]) rb st g)
  norm_num [history,b.first,b.start,Now,delta,dot,T,D,touch,origin,q2,s.u2,s.w2,s.r2,
    q3,r3,q4,r4,u4,w4,k] at n5 r6
  have h := rb (6*b.p)
  have v5 := (b.legal (5*b.p) (by omega)).v
  unfold digit at h v5
  rcases m with m|m <;> rw [m] at n5 r6
  · have a5 := stop m k (5*b.p) (by omega) (by omega) (by omega)
    omega
  · omega

theorem Book.binary_rows (b : Book t) (bd : Band t) (rb : RBits b) (stop : HalfStop b) :
    Pair b ∨ Four b := by
  have hp := b.hp
  have s := b.third rb
  rcases s.split bd rb with pair|⟨second,v3,rem,st⟩
  · exact .inl pair
  have m : t.m=2 ∨ t.m=3 := by unfold Remaining at rem; tauto
  have k : t.k= -1 ∨ t.k=0 := by unfold Remaining at rem; tauto
  have law := b.legal (3*b.p) (by omega)
  have l4 := b.legal (4*b.p) (by omega)
  have u3 := law.u
  have v4 := l4.v
  have hr := rb (5*b.p)
  unfold digit at u3 v4 hr
  obtain ⟨n4,r5,s4⟩ := b.probe (b.interval (cs:=[1,0,1]) rb st (gap_three m k))
  norm_num [history,b.first,b.start,Now,delta,dot,T,D,touch,origin,second.1,s.u2,s.w2,s.r2] at n4 r5 s4
  rcases k with k|k
  · have r3 : (b.L (3*b.p)).r=0 := by unfold Remaining At at rem;omega
    have q3 : (b.L (3*b.p)).q=2-t.m := by unfold Remaining At at rem;omega
    have w3 : (b.L (3*b.p)).w=0 := by
      rcases m with m|m
      · exact law.unit r3 (by omega) v3
      · exact law.neg r3 (by omega)
    norm_num [r3,q3,w3,k] at n4 r5
    have eq : (b.L (5*b.p)).r=2*((b.L (4*b.p)).v-(b.L (3*b.p)).u)+(t.m-2) := by
      linarith only [n4.1,n4.2,r5]
    have d : (b.L (4*b.p)).v-(b.L (3*b.p)).u=0 := by
      apply trap (z:=t.m-2) (by unfold digit;omega)
      rw [←eq]
      exact hr
    rw [d] at s4
    exact False.elim (b.fifth rb stop s k m second.1 r3 q3 (by omega) (by omega) s4)
  · have a : At (b.L (3*b.p)) (-1) 1 := by unfold Remaining At at rem;unfold At;omega
    have e : t.m=3 := by unfold Remaining at rem;omega
    have w := law.minus a.2 a.1
    norm_num [e,k,a.1,a.2] at n4
    refine .inr ⟨second,a,by linarith only [n4.1],?_⟩
    have vl : (b.L (4*b.p)).v≤1 := by omega
    have ul : 0≤(b.L (3*b.p)).u := by omega
    linarith only [n4.2,vl,ul,w]

end Green28R40
