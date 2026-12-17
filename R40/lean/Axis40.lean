import GapStart40

noncomputable section
open Polynomial Green28R34 Green28R38
namespace Green28R40

variable {t : Row}

def Band (t : Row) := 0≤t.m ∧ 1≤t.m+t.k
def At (z : Letter) (q r : ℤ) := z.q=q ∧ z.r=r

structure Third (b : Book t) : Prop where
  u2 : (b.L (2*b.p)).u=0
  q2 : (b.L (2*b.p)).q=1+(b.L (2*b.p)).v
  r2 : (b.L (2*b.p)).r=1
  w2 : (b.L (2*b.p)).w=1
  r3 : (b.L (3*b.p)).r=1+2*(b.L (2*b.p)).v+t.k
  q3 : (b.L (3*b.p)).q=(b.L (3*b.p)).v+1-t.m+(b.L (2*b.p)).v
  r4 : (b.L (4*b.p)).r=(b.L (3*b.p)).v+(b.L (3*b.p)).q+
    t.k*(b.L (3*b.p)).r+(b.L (2*b.p)).v*((b.L (2*b.p)).q+t.k)
  st : State b.b (mask b.p [1,(b.L (2*b.p)).v,(b.L (3*b.p)).v]) (3*b.p+1)

theorem Book.third (b : Book t) (rb : RBits b) : Third b := by
  have hp := b.hp
  have a2 := b.interval (cs:=[1]) rb (by simpa using b.begin_read) (gap_one t)
  obtain ⟨n2,r3,s2⟩ := b.probe a2
  norm_num [List.length_cons,List.length_nil,history,zero_add,zero_mul,one_mul,
    b.first,b.start,Now,delta,dot,T,D,touch,origin,mul_zero,mul_one,add_zero,sub_zero,
    List.cons_append,List.nil_append] at n2 r3 s2
  rw [n2.1,n2.2,mul_one] at r3
  have bit := rb (3*b.p)
  have e : digit (1+2*(b.L (2*b.p)).v+t.k) := by
    have aux : (b.L (3*b.p)).r=1+2*(b.L (2*b.p)).v+t.k := by linarith only [r3]
    exact aux ▸ bit
  have law := b.legal (2*b.p) (by omega)
  have q2 : (b.L (2*b.p)).q=1+(b.L (2*b.p)).v := by omega
  have r2 : (b.L (2*b.p)).r=1 := by omega
  have u2 : (b.L (2*b.p)).u=0 := law.occupied (.inl (by omega))
  have w2 : (b.L (2*b.p)).w=1 := by
    rcases law.v with hv|hv
    · exact law.one r2 (by omega)
    · exact law.plus r2 (by omega)
  have s := b.interval (cs:=[1,(b.L (2*b.p)).v]) rb s2 (gap_two e)
  obtain ⟨n3,r4,s3⟩ := b.probe s
  norm_num [List.length_cons,List.length_nil,history,zero_add,zero_mul,one_mul,
    b.first,b.start,Now,delta,dot,T,D,touch,origin,mul_zero,mul_one,add_zero,sub_zero,
    List.cons_append,List.nil_append,u2,w2,r2] at n3 r4 s3
  refine ⟨u2,q2,r2,w2,by omega,by omega,?_,s3⟩
  linarith only [r4]

end Green28R40
