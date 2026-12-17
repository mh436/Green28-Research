import Real41

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40
namespace Green28R41

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

def Quiet (b : Book t) : Prop :=
  State b.b (mask b.p [1]) (2*b.p) ∧
    State b.b (mask b.p [1,(b.L (2*b.p)).v]) (3*b.p)

theorem prefix_one (b : Book t)
    (s : State b.b (mask b.p [1]) (2*b.p)) :
    (b.L (2*b.p)).q=1+(b.L (2*b.p)).v ∧
    (b.L (2*b.p)).w=1 ∧
    (b.L (3*b.p)).r=1+2*(b.L (2*b.p)).v+t.k ∧
    State b.b (mask b.p [1,(b.L (2*b.p)).v]) (2*b.p+1) := by
  have hp := b.hp
  obtain ⟨n2,r3,s2⟩ := b.probe (cs:=[1]) s
  norm_num [history,b.first,b.start,Now,delta,dot,T,D,touch,origin] at n2 r3 s2
  rw [n2.1,n2.2,mul_one] at r3
  have law := b.legal (2*b.p) (by omega)
  have q2 : (b.L (2*b.p)).q=1+(b.L (2*b.p)).v := by omega
  have w2 : (b.L (2*b.p)).w=1 := by
    rcases law.v with hv|hv
    · exact law.one n2.1 (by omega)
    · exact law.plus n2.1 (by omega)
  exact ⟨q2,w2,by linarith only [r3],s2⟩

theorem Quiet.third {b : Book t} (s : Quiet b) : Third b := by
  have hp := b.hp
  obtain ⟨q2,w2,r3,_⟩ := prefix_one b s.1
  have r2 := b.second.2
  have u2 : (b.L (2*b.p)).u=0 := (b.legal _ (by omega)).occupied (.inl (by omega))
  obtain ⟨n3,r4,s3⟩ := b.probe (cs:=[1,(b.L (2*b.p)).v]) s.2
  norm_num [history,b.first,b.start,Now,delta,dot,T,D,touch,origin,u2,w2,r2] at n3 r4 s3
  refine ⟨u2,q2,r2,w2,r3,by omega,?_,s3⟩
  linarith only [r4]

theorem before_p (b : Book t) {x : ℕ} (h : x<b.p) :
    (b.L x).r=0 ∧ (b.L x).q=0 ∧ digit (b.L x).w := by
  have r : (b.L x).r=0 := (b.r x).symm.trans (b.second.1 x (by omega))
  have q := b.low x h
  rw [b.tail,T,r,mul_zero,add_zero] at q
  refine ⟨r,q,?_⟩
  by_cases z : x=0
  · rw [z,b.start];exact .inr rfl
  exact (b.legal x (Nat.pos_of_ne_zero z)).zero r q

theorem read_one (b : Book t) {x : ℕ} (h : x<b.p)
    (s : State b.b (mask b.p [1]) (x+b.p)) :
    let d := (b.b.V-mask b.p [1]*b.b.U).coeff (x+b.p)
    d=(b.L (x+b.p)).v-(b.L x).u ∧ (b.L (x+b.p)).r=0 ∧
    (b.L (x+b.p)).q=d+(b.L x).w ∧
    (b.L (x+2*b.p)).r=2*d+(b.L x).w := by
  obtain ⟨r,q,_⟩ := before_p b h
  have old : State b.b (mask b.p [1]) (x+1*b.p) := by simpa using s
  obtain ⟨eq,now,peek⟩ := b.observe (j:=1) h [1] old
  simp [history,delta,dot,Now,D,T,r,q] at eq now peek
  rw [now.1,now.2,mul_zero,add_zero] at peek
  rw [show x+2*b.p=x+b.p+b.p by omega]
  simp only [coeff_sub]
  exact ⟨eq,now.1,now.2,by omega⟩

theorem below_two {b : Book t} (s : State b.b (mask b.p [1]) (2*b.p))
    {x : ℕ} (h : x<b.p) :
    (b.L (x+b.p)).v=(b.L x).u ∧ (b.L (x+b.p)).r=0 ∧
    (b.L (x+b.p)).q=(b.L x).w ∧ (b.L (x+2*b.p)).r=(b.L x).w ∧
    digit (b.L (x+b.p)).w := by
  obtain ⟨e,r,q,t⟩ := read_one b h (fun i hi => s i (by omega))
  rw [s _ (by omega)] at e q t
  have law := b.legal (x+b.p) (by omega)
  refine ⟨by omega,r,by omega,by omega,?_⟩
  rcases (before_p b h).2.2 with z|o
  · exact law.zero r (by omega)
  exact .inr (law.touch r (by omega))

end Green28R41
