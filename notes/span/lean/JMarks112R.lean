import JDouble112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem light_cost (f : Side U V U W) (v : V.coeff k=1)
    (unit : f.B.coeff t=1) : f.money (k+t)≤1-f.a := by
  have z := pair_le (bitNN f.raw.hv) f.raw.hb k t
  rw [lift_coeff,v,Int.cast_one,unit,one_mul] at z
  have a := mul_le_mul_of_nonneg_left z f.raw.pos.le
  have h := f.cost (k+t)
  linarith only [a,f.mass (k+t),h.2.2]

theorem trigger_s (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (pj : p≤j+l) (v : V.coeff (p+(c+t))=1)
    (ht : 0<t) (mark : read p t b.f.b.A=1) : p=j+l ∧ read p S b.f.b.A=1 := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  obtain ⟨y,ye,unit⟩ := mark_is b.f hs (by omega) mark
  have a := light_cost b.f v unit
  rw [show p+(c+t)+y=c+2*p by omega] at a
  have w := b.f.part ((h.hc.2.2.2 c).mpr (by omega)) (show c≤c+2*p by omega)
  rw [Nat.add_sub_cancel_left] at w
  have eq := value_double b h lq pj
  have bit := small_mark b.f hs (show p<S+p by omega)
  have ink : read p S b.f.b.A=1 := by
    by_contra bad
    rw [show read p S b.f.b.A=0 by omega,Int.cast_zero] at eq
    nlinarith only [eq,w,a,sq_pos_of_pos b.f.raw.pos]
  exact ⟨(zero_before_j b h lq pj).2.resolve_right (by omega),ink⟩

theorem no_two_marks (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (pj : p≤j+l) :
    read p l b.f.b.A=0 ∧ read p (d+l) b.f.b.A=0 := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  obtain ⟨vp,vc,vj,vs,_⟩ := light_zeros b h
  constructor
  · have := small_mark b.f hs (show p<l+p by omega)
    by_contra a
    have eq := (trigger_s b h lq pj (t:=l) (by rwa [←cl]) (by omega) (by omega)).1
    rw [read_at _ (show l≤p by omega),show p-l=j by omega,
      high_fill b hs vp vj (by omega) (by omega)] at a
    exact a rfl
  have := small_mark b.f hs (show p<d+l+p by omega)
  by_contra a
  have hit : read p (d+l) b.f.b.A=1 := by omega
  have one := (trigger_s b h lq pj (t:=d+l) (by rwa [show c+(d+l)=S by omega]) (by omega) hit).2
  obtain ⟨y,ye,yu⟩ := mark_is b.f hs (by omega) one
  obtain ⟨z,ze,zu⟩ := mark_is b.f hs (by omega) hit
  exact G112.avoid b vc vp (by omega) yu (by omega) zu
end G112Audit
#check G112Audit.light_cost
#print axioms G112Audit.light_cost
#check G112Audit.trigger_s
#print axioms G112Audit.trigger_s
#check G112Audit.no_two_marks
#print axioms G112Audit.no_two_marks
