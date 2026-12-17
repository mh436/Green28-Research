import Shape40

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40
namespace Green28R41

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

def pair (a : ℝ) (b : Book t) (z : ℕ × ℕ) : ℝ :=
  WeightA a (b.L z.1) * WeightB a (b.L z.2)

def mass (a : ℝ) (b : Book t) (n : ℕ) : ℝ := ∑ z∈antidiagonal n, pair a b z

structure Live (u : Input a A B) : Prop where
  row : ∀ n, mass a u.b n=0 ∨ mass a u.b n=1
  lo : ∀ i, 0 ≤ WeightB a (u.b.L i)
  up : ∀ i, WeightB a (u.b.L i) ≤ 1
  ends : ∀ i, 0<i → WeightA a (u.b.L i) + WeightB a (u.b.L i) ≤ 1

theorem live (u : Input a A B) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) : Live u := by
  let P := down A A.natTrailingDegree
  let S := down B B.natTrailingDegree
  have la (i : ℕ) : P.coeff i=WeightA a (u.b.L i) := by simp only [P,coeff_down,u.left]
  have lb (i : ℕ) : S.coeff i=WeightB a (u.b.L i) := by simp only [S,coeff_down,u.right]
  have pa : P.coeff 0=1 := by simp [la,u.b.start,origin,WeightA]
  have sb : S.coeff 0=1 := by simp [lb,u.b.start,origin,WeightB]
  have hp : Nonneg P := fun i => by simp only [P,coeff_down];exact ha _
  have hs : Nonneg S := fun i => by simp only [S,coeff_down];exact hb _
  have bs : Binary (P*S) := shiftedProduct bits
  refine ⟨?_,fun i => (lb i) ▸ hs i,?_,?_⟩
  · intro n
    simpa only [coeff_mul,la,lb,mass,pair] using bs n
  · intro i
    rw [←lb]
    by_cases h : i=0
    · rw [h,sb]
    exact (le_add_of_nonneg_left (hp i)).trans (real_ends pa sb hp hs bs (Nat.pos_of_ne_zero h))
  intro i hi
  rw [←la,←lb]
  exact real_ends pa sb hp hs bs hi

theorem Live.strict (v : Live u) {i : ℕ} (h : (u.b.L i).r≠0) :
    0<WeightB a (u.b.L i) ∧ WeightB a (u.b.L i)<1 := by
  constructor
  · apply lt_of_le_of_ne (v.lo i)
    intro e
    have eq : WeightB a (u.b.L i)=WeightB a zeroL := by rw [←e];simp [WeightB,zeroL]
    exact h (coordinate_unique u.ind eq).2.1
  apply lt_of_le_of_ne (v.up i)
  intro e
  have eq : WeightB a (u.b.L i)=WeightB a origin := by rw [e];simp [WeightB,origin]
  exact h (coordinate_unique u.ind eq).2.1

theorem Live.same (v : Live u) {i j : ℕ} (r : (u.b.L i).r=(u.b.L j).r)
    (q : (u.b.L i).q=(u.b.L j).q) (ne : (u.b.L j).r≠0) :
    (u.b.L i).w=(u.b.L j).w := by
  have x := v.strict (r.symm ▸ ne)
  have y := v.strict ne
  unfold WeightB at x y
  rw [q,r] at x
  have h : ((u.b.L i).w:ℝ)<(u.b.L j).w+1 ∧ ((u.b.L j).w:ℝ)<(u.b.L i).w+1 := by
    constructor <;> linarith
  norm_cast at h
  omega

def Z (z : Letter) := z.w=1 ∧ z.q=0 ∧ z.r=0

theorem Live.ban (v : Live u) {i : ℕ} (hi : 0<i) (h : Z (u.b.L i)) :
    (u.b.L i).u=0 ∧ (u.b.L i).v=0 := by
  have r := u.b.legal i hi
  have hv : (u.b.L i).v=0 := r.v.resolve_right (fun e => by
    have := r.unit h.2.2 h.2.1 e;have := h.1;omega)
  refine ⟨r.u.resolve_right (fun hu => ?_),hv⟩
  have x := v.ends i hi
  norm_num [WeightA,WeightB,hu,hv,h.1,h.2.1,h.2.2] at x

theorem uv (b : Book t) (i : ℕ) : digit (b.L i).u ∧ digit (b.L i).v := by
  by_cases h : i=0
  · rw [h,b.start];exact ⟨.inr rfl,.inl rfl⟩
  exact ⟨(b.legal i (Nat.pos_of_ne_zero h)).u,(b.legal i (Nat.pos_of_ne_zero h)).v⟩

theorem labels (g : Shape u) (i : ℕ) :
    (u.b.L i).r=0 ∧ digit (u.b.L i).q ∨
    (u.b.L i).r=1 ∧ (u.b.L i).q=(u.b.L (2*u.b.p)).q ∨
    (u.b.L i).r=(u.b.L g.s).r ∧ (u.b.L i).q=(u.b.L g.s).q := by
  have h := g.palette i
  simp only [label,Prod.mk.injEq] at h
  have := g.second
  unfold digit
  omega

theorem Live.full (v : Live u) (g : Shape u) (i : ℕ) :
    ((u.b.L i).r=0 ∧ (u.b.L i).q=0 ∧ digit (u.b.L i).w) ∨
    ((u.b.L i).r=0 ∧ (u.b.L i).q=1 ∧ (u.b.L i).w=1) ∨
    ((u.b.L i).r=1 ∧ (u.b.L i).q=(u.b.L (2*u.b.p)).q ∧
        (u.b.L i).w=(u.b.L (2*u.b.p)).w) ∨
    ((u.b.L i).r=(u.b.L g.s).r ∧ (u.b.L i).q=(u.b.L g.s).q ∧
        (u.b.L i).w=(u.b.L g.s).w) := by
  by_cases h : i=0
  · rw [h,u.b.start];exact .inl ⟨rfl,rfl,.inr rfl⟩
  have z := u.b.legal i (Nat.pos_of_ne_zero h)
  rcases labels g i with ⟨r,q|q⟩|⟨r,q⟩|⟨r,q⟩
  · exact .inl ⟨r,q,z.zero r q⟩
  · exact .inr (.inl ⟨r,q,z.touch r q⟩)
  · exact .inr (.inr (.inl ⟨r,q,v.same (r.trans g.second.symm) q (by rw [g.second];decide)⟩))
  exact .inr (.inr (.inr ⟨r,q,v.same r q (fun e => g.exceptional (.inl e))⟩))

end Green28R41
