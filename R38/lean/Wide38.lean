import Separate38

noncomputable section
open Polynomial Green28 Green28R34
namespace Green28R38

/-- No bound on the signed integers w and r. -/
def Wide (a x : ℝ) := ∃ w q r : ℤ, digit q ∧ admissible (w-q) r ∧
    x=(w:ℝ)-a*q+a^2*r

def good (z : Letter) : Prop :=
  ((z.u=0 ∧ z.v=0) ∨ (z.u=1 ∧ z.v=0) ∨ (z.u=0 ∧ z.v=1)) ∧
  digit z.q ∧ admissible (z.w-z.q) z.r

variable {a : ℝ} {A B : Poly}

theorem wide_letter {x y : ℝ} (hx : LeftSet a x) (hy : Wide a y) :
    ∃ z : Letter, good z ∧ x=WeightA a z ∧ y=WeightB a z := by
  obtain ⟨w,q,r,hq,hr,eq⟩ := hy
  rcases hx with rfl|rfl|rfl
  · exact ⟨⟨0,0,w,q,r⟩,⟨.inl ⟨rfl,rfl⟩,hq,hr⟩,by simp [WeightA],eq⟩
  · exact ⟨⟨1,0,w,q,r⟩,⟨.inr (.inl ⟨rfl,rfl⟩),hq,hr⟩,by simp [WeightA],eq⟩
  · exact ⟨⟨0,1,w,q,r⟩,⟨.inr (.inr ⟨rfl,rfl⟩),hq,hr⟩,by simp [WeightA],eq⟩

theorem wide_letters (a0 : A.coeff 0=1) (b0 : B.coeff 0=1)
    (left : ∀ i, LeftSet a (A.coeff i)) (right : ∀ i, Wide a (B.coeff i)) :
    ∃ L : ℕ → Letter, L 0=origin ∧ (∀ i, good (L i)) ∧
      (∀ i, A.coeff i=WeightA a (L i)) ∧ (∀ i, B.coeff i=WeightB a (L i)) ∧
      ∃ N, ∀ i≥N, L i=zeroL := by
  let N := A.natDegree+B.natDegree+1
  have H (i : ℕ) : ∃ z : Letter, (i=0 → z=origin) ∧ good z ∧
      A.coeff i=WeightA a z ∧ B.coeff i=WeightB a z ∧ (N≤i → z=zeroL) := by
    by_cases iz : i=0
    · subst i
      exact ⟨origin, fun _ => rfl, by simp [good,origin,digit,admissible], by simp [a0,WeightA,origin],
        by simp [b0,WeightB,origin], by dsimp [N];omega⟩
    by_cases hn : N≤i
    · have ha := coeff_eq_zero_of_natDegree_lt (p:=A) (n:=i) (by dsimp [N] at hn;omega)
      have hb := coeff_eq_zero_of_natDegree_lt (p:=B) (n:=i) (by dsimp [N] at hn;omega)
      exact ⟨zeroL, fun w => (iz w).elim, by simp [good,zeroL,digit,admissible],
        by simp [ha,WeightA,zeroL], by simp [hb,WeightB,zeroL], fun _ => rfl⟩
    obtain ⟨z,h,e,f⟩ := wide_letter (left i) (right i)
    exact ⟨z,fun w => (iz w).elim,h,e,f,fun w => (hn w).elim⟩
  choose L h using H
  exact ⟨L,(h 0).1 rfl,fun i => (h i).2.1,fun i => (h i).2.2.1,fun i => (h i).2.2.2.1,
    N,fun i => (h i).2.2.2.2⟩

theorem exclude_wide (pos : 0<a) (lt : a<1) (rel : a^3+a^2=1)
    (a0 : A.coeff 0=1) (b0 : B.coeff 0=1) (bits : Binary (A*B))
    (left : ∀ i, LeftSet a (A.coeff i)) (right : ∀ i, Wide a (B.coeff i))
    (used : ∃ i,A.coeff i=a) : False := by
  obtain ⟨L,st,law,la,lb,N,fin⟩ := wide_letters a0 b0 left right
  obtain ⟨U,u⟩ := realize (fun i => (L i).u) (N:=N) (by intro i h;simp [fin i h,zeroL])
  obtain ⟨V,v⟩ := realize (fun i => (L i).v) (N:=N) (by intro i h;simp [fin i h,zeroL])
  obtain ⟨W,w⟩ := realize (fun i => (L i).w) (N:=N) (by intro i h;simp [fin i h,zeroL])
  obtain ⟨Q,q⟩ := realize (fun i => (L i).q) (N:=N) (by intro i h;simp [fin i h,zeroL])
  obtain ⟨R,r⟩ := realize (fun i => (L i).r) (N:=N) (by intro i h;simp [fin i h,zeroL])
  have c : Cubic row04 a := by norm_num [Cubic,row04];linarith
  obtain ⟨uq,ur⟩ := productEntries c (independent_of_check (by rfl) c)
    bits la lb u v w q r (D':=W) (T':=Q+R)
    (fun i => by simp [D,row04,w]) (fun i => by simp [T,row04,q,r])
  refine mask_obstruction (by rw [u,st];rfl) (by rw [w,st];rfl)
    (by rw [q,st];rfl) ?_ ?_ ?_ ?_ uq ur
  · intro i
    rw [v,u]
    have := (law i).1
    omega
  · obtain ⟨i,x⟩ := used
    refine ⟨i,?_⟩
    rw [v]
    rw [la,WeightA] at x
    rcases (law i).1 with ⟨hu,hv⟩|⟨hu,hv⟩|⟨_,hv⟩
    · simp [hu,hv] at x
      exact (pos.ne x).elim
    · simp [hu,hv] at x
      exact (lt.ne' x).elim
    · rw [hv];decide
  · intro i
    rw [q]
    exact (law i).2.1
  · intro i
    rw [w,q,r]
    exact (law i).2.2

end Green28R38
