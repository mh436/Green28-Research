import Charge42
import ProjectionSign42

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40 Green28R41
namespace Green28R42

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

theorem binary_projection (b0 : Book t) {h v b c : ℤ}
    (s : ∀ i, Scale (b0.L i) h v b c) (lo : 0≤v) (bit : v≤1) (zero : c=0) :
    BitsZ (projected b0) := by
  intro i
  rw [projected_coeff]
  rcases s i with ⟨r,x,y,z⟩|⟨r,w,q⟩|⟨r,w,q⟩ <;> omega

theorem closing_rows (l : Live u) (g : Shape u) (d : Deviation u.b) :
    BitsZ (projected u.b) ∧ (u.t.k-1)^2<4*(u.t.m+1) := by
  obtain ⟨x⟩ := counts l g (front2 u.b)
  obtain ⟨z⟩ := counts l g (frontj l d)
  have s2 : (u.b.L (u.b.p+d.j)).r=2 := d.hit
  have s1 := g.second
  have f : label (u.b.L (u.b.p+d.j))=label (u.b.L g.s) := by
    have h := labels g (u.b.p+d.j)
    unfold label
    exact Prod.ext (by dsimp;omega) (by dsimp;omega)
  have qq : (u.b.L (u.b.p+d.j)).q=(u.b.L g.s).q := congrArg Prod.fst f
  have rr : (u.b.L (u.b.p+d.j)).r=(u.b.L g.s).r := congrArg Prod.snd f
  have ne : (u.b.L g.s).r≠0 := fun h => g.exceptional (.inl h)
  have same := l.same rr qq ne
  let y : Counts (u.b.L g.s) := ⟨z.b,z.c,z.hb,z.hc,z.disjoint,
    same.symm.trans z.w,by rw [←qq,←rr,z.q]⟩
  have spec := spectrum l g x y
  have tpos : 0<1-(x.b:ℝ)*(1-a)-x.c*a-a*(1-a) := by
    have p := (l.strict (show (u.b.L (2*u.b.p)).r≠0 by omega)).1
    rw [WeightB,x.w,x.q,s1] at p
    push_cast at p
    linarith only [p]
  have zpos : 0<1-(y.b:ℝ)*(1-a)-y.c*a-2*a*(1-a) := by
    have p := (l.strict ne).1
    rw [WeightB,y.w,y.q,←rr,s2] at p
    push_cast at p
    linarith only [p]
  have hL : 1≤ -u.t.l := by have := u.neg;omega
  have hN : 1≤ N u.t := by unfold N; have := signs u;omega
  have eq : N u.t=1+u.t.k+u.t.m- -u.t.l := by unfold N;omega
  have r : a^3+(u.t.k:ℝ)*a^2+u.t.m*a-((-u.t.l:ℤ):ℝ)=0 := by
    simpa only [Int.cast_neg,sub_neg_eq_add] using u.rel
  let n := u.b.p+(u.b.p+d.j)
  obtain ⟨hr,hit⟩ := spend_hit l g d
  obtain ⟨bit,zero,_,_,disc⟩ := projection_sign42 u.pos u.lt x.hb x.hc y.hb y.hc x.disjoint
    hL hN eq r u.nonreal tpos zpos hr (takeU_nn u.b 1 n) (takeU_nn u.b 2 n)
    (cost u.b n (l.cap _) spec) (spend_bound u.b n (l.cap _) spec hit)
  exact ⟨binary_projection u.b spec x.hc bit zero,disc⟩

/-- Arbitrary repetitions, arbitrary supports, no bound on the number of
    pairs contributing to one coefficient. Initial powers are allowed. -/
theorem binary_three (pos : 0<a) (lt : a<1)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ i, LeftSet a (A.coeff i))
    (few : (strictValues B).card≤3) : Binary A ∧ Binary B := by
  by_contra bad
  obtain ⟨u,g,d,l,_⟩ := necessary pos lt ma mb ha hb bits left few bad
  obtain ⟨pb,disc⟩ := closing_rows l g d
  exact block u ma pb disc

end Green28R42
