import CompleteRows19

noncomputable section
open Green28R18
namespace Green28R19

theorem affine_int {u : ℝ} (irr : NoRat u) {a b d e : ℤ}
    (h : (a:ℝ)+(b:ℝ)*u=(d:ℝ)+(e:ℝ)*u) : a=d ∧ b=e := by
  have pair:=affine_unique irr (a:=(a:ℚ)-d) (b:=(b:ℚ)-e) (by push_cast;linarith only [h])
  constructor
  · exact_mod_cast sub_eq_zero.mp pair.1
  · exact_mod_cast sub_eq_zero.mp pair.2

structure Residual (u w x : ℝ) where
  i : ℤ
  j : ℤ
  k : ℤ
  ni : 0≤i
  nj : 0≤j
  nk : 0≤k
  mass : u*x+(i:ℝ)*u+(j:ℝ)*(1-u)+(k:ℝ)*w=1

def Word.res {u w} (W : Word u w) {z} (live : W.Live z) : Residual u w (W.β z) :=
  ⟨W.cnt z u,W.cnt z (1-u),W.cnt z w,by positivity,by positivity,by positivity,by
    simpa only [Int.cast_natCast] using (W.row z live).2⟩

theorem Residual.coords {u w x : ℝ} (R : Residual u w x) (irr : NoRat u) {T N a c X Y : ℤ}
    (quad : u^2=(T:ℝ)*u-N) (coord : w=(a:ℝ)+(c:ℝ)*u) (center : x=(X:ℝ)+(Y:ℝ)*u) :
    R.j+a*R.k=1+Y*N ∧ R.i+(a+c)*R.k=1-X+Y*(N-T) := by
  have scaled:=congrArg (fun h:ℝ=>(Y:ℝ)*h) quad
  dsimp only at scaled
  obtain ⟨i,j,k,_,_,_,eq⟩:=R
  dsimp only at *
  rw [center,coord] at eq
  have pair:= affine_int irr (a:=j+a*k-Y*N) (b:=X+Y*T+i-j+c*k) (d:=1) (e:=0)
    (by push_cast;nlinarith only [eq,scaled])
  obtain ⟨const,lin⟩:=pair
  constructor <;> linarith only [const,lin]

theorem gap_slope {u w : ℝ} (alpha : Alphabet u w) {a c : ℤ}
    (eq : w=(a:ℝ)+(c:ℝ)*u) : (c≤-2 ∧ 1≤a ∧ a+c≤0) ∨ (2≤c ∧ a≤0 ∧ 1≤a+c) := by
  have up:=alpha.up;have ub:=alpha.ub;have wp:=alpha.wp;have wb:=alpha.wb
  have vpos:=sub_pos.mpr ub
  by_cases neg : c<0
  · have cn : (c:ℝ)<0:=by exact_mod_cast neg
    have ra : (0:ℝ)<a:=by linarith only [eq,wp,mul_neg_of_neg_of_pos cn up]
    have rb : (a:ℝ)+c<1:=by nlinarith only [eq,wb,mul_neg_of_neg_of_pos cn vpos]
    have ia : (0:ℤ)<a:=by exact_mod_cast ra
    have ib : a+c<(1:ℤ):=by exact_mod_cast rb
    refine Or.inl ⟨?_,by omega,by omega⟩
    by_contra! h
    have c1 : c=(-1):=by omega
    have a1 : a=1:=by omega
    exact alpha.wv (by simp [c1,a1] at eq;linarith only [eq])
  · have cn : (0:ℝ)≤c:=by exact_mod_cast le_of_not_gt neg
    have ra : (a:ℝ)<1:=by linarith only [eq,wb,mul_nonneg cn up.le]
    have rb : (0:ℝ)<(a:ℝ)+c:=by nlinarith only [eq,wp,mul_nonneg cn vpos.le]
    have ia : a<(1:ℤ):=by exact_mod_cast ra
    have ib : (0:ℤ)<a+c:=by exact_mod_cast rb
    refine Or.inr ⟨?_,by omega,by omega⟩
    by_contra! h
    have c1 : c=1:=by omega
    have a0 : a=0:=by omega
    exact alpha.wu (by simpa [c1,a0] using eq)

structure IntegerRows (u w : ℝ) (T N a c : ℤ) : Prop where
  urow : Nonempty (Residual u w u)
  vrow : Nonempty (Residual u w (1-u))
  wrow : ∃ R : Residual u w w,1≤R.k
  first : ∃ X Y : ℤ, (X=0 ∧ Y=0 ∨ X=1 ∧ Y=0 ∨ X=0 ∧ Y=1 ∨ X=1 ∧ Y= -1) ∧
    ∃ R : Residual u w ((X:ℝ)+(Y:ℝ)*u),R.k=1
  quad : u^2=(T:ℝ)*u-N
  coord : w=(a:ℝ)+(c:ℝ)*u

theorem word_integer_rows {u w : ℝ} (W : Word u w) {T N a c : ℤ}
    (quad : u^2=(T:ℝ)*u-N) (coord : w=(a:ℝ)+(c:ℝ)*u) : IntegerRows u w T N a c := by
  have covered {x} (hx : x=u ∨ x=1-u ∨ x=w) (pos : 0<x) : Nonempty (Residual u w x) := by
    obtain ⟨z,eq,_⟩:=W.first x hx
    rw [←eq] at pos ⊢
    exact ⟨W.res (Or.inl pos)⟩
  refine ⟨covered (Or.inl rfl) W.alpha.up,covered (Or.inr (Or.inl rfl)) (sub_pos.mpr W.alpha.ub),?_,?_,quad,coord⟩
  · obtain ⟨z,eq,_⟩:=W.first w (Or.inr (Or.inr rfl))
    have live : 0<W.β z := by rw [eq];exact W.alpha.wp
    have h:=(W.row z (Or.inl live)).2
    rw [eq] at h
    have k : 0<W.cnt z w := by
      by_contra! nz
      rw [show W.cnt z w=0 by omega,Nat.cast_zero,zero_mul,add_zero] at h
      exact no_two_weight_residual W.alpha T N a c quad coord _ _ h
    exact ⟨⟨_,_,_,Int.natCast_nonneg _,Int.natCast_nonneg _,Int.natCast_nonneg _,by simpa only [Int.cast_natCast] using h⟩,
      by change 1≤(W.cnt z w:ℤ);omega⟩
  · obtain ⟨z,cases,eq⟩:=W.first_w_row
    have rec (X Y:ℤ) (hit : W.β z=(X:ℝ)+(Y:ℝ)*u) : ∃ R : Residual u w ((X:ℝ)+(Y:ℝ)*u), R.k=1 := by
      rw [hit] at eq
      exact ⟨⟨_,_,1,Int.natCast_nonneg _,Int.natCast_nonneg _,by decide,by simpa only [Int.cast_natCast,Int.cast_one,one_mul] using eq⟩,rfl⟩
    rcases cases with h|h|h|h
    · exact ⟨0,0,by decide,rec _ _ (by simpa using h)⟩
    · exact ⟨1,0,by decide,rec _ _ (by simpa using h)⟩
    · exact ⟨0,1,by decide,rec _ _ (by simpa using h)⟩
    · exact ⟨1,-1,by decide,rec _ _ (by rw [h];push_cast;ring)⟩

inductive Family | first (K : ℕ) | second (K : ℕ) | golden deriving DecidableEq,Repr
def Family.Matches (u w : ℝ) : Family→Prop
  | .first K => 2≤K ∧ u^2+(K:ℝ)*u=1 ∧ w=u^2
  | .second K => 2≤K ∧ u^2=((K:ℝ)-1)*(1-u) ∧ w=u*(1-u)
  | .golden => u^2+u=1 ∧ w=(1-u)^2
def Family.width : Family→ℕ | .first K | .second K =>K+1 | .golden =>3
end Green28R19
