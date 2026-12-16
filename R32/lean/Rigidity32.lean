import Square32

noncomputable section
open Polynomial Finset Green28
namespace Green28R32

def Apart (P Q : Poly) : Prop := ∀ i, P.coeff i=0 ∨ Q.coeff i=0

theorem join_bits {P Q : Poly} (hp : Binary P) (hq : Binary Q)
    (apart : Apart P Q) {c : ℝ} (hc : c=0 ∨ c=1) : Binary (P+C c*Q) := by
  intro i
  rw [coeff_add,coeff_C_mul]
  rcases hc with rfl|rfl
  · simpa only [zero_mul,add_zero] using hp i
  rw [one_mul]
  rcases apart i with h|h
  · rw [h,zero_add];exact hq i
  rw [h,add_zero];exact hp i

theorem gap_zero {P Q : Poly} {p : ℕ} (q : Q.coeff 0=1)
    (dis : Apart P (X^p*Q)) : P.coeff p=0 := by
  have h:=dis p
  rw [coeff_X_pow_mul',if_pos le_rfl,Nat.sub_self,q] at h
  exact h.resolve_right one_ne_zero

theorem shifted_square {L : Poly} {c : ℝ} {m : ℕ} (l0 : L.coeff 0=1) :
    Below (C c*(X^m*L^2)) m ∧ (C c*(X^m*L^2)).coeff m=c := by
  constructor
  · intro i h
    rw [coeff_C_mul,shift_low _ _ _ h,mul_zero]
  rw [coeff_C_mul,coeff_X_pow_mul',if_pos le_rfl,Nat.sub_self,pow_two,at_unit l0 (below_zero _),l0,mul_one]

/-- Three disjoint classes of consecutive first appearances. -/
theorem rigid_masks {f g h : Poly} {p : ℕ} (pos : 0<p)
    (bf : Binary f) (bg : Binary g) (bh : Binary h)
    (f0 : f.coeff 0=1) (g0 : g.coeff 0=1)
    (gf : Apart g (X^p*f)) (hg : Apart h (X^p*g)) (hf : Apart h (X^(p+p)*f))
    {e r : ℝ} (eq : g^2-f*h=X^p*(-C e*(f*g)+C r*(X^p*f^2))) :
    ∃ k : ℝ, g=f-C e*(X^p*f)+C k*(X^(p+p)*f) := by
  have gp:=gap_zero f0 gf
  have hp:=gap_zero g0 hg
  have hm:=gap_zero f0 hf
  have low : Below (g^2-f*h) p:=by rw [eq];exact shift_low _ _
  have row:=(three_rows f0 g0 bf bg bh low).2
  rw [eq,coeff_X_pow_mul',if_pos le_rfl,Nat.sub_self,coeff_add,neg_mul,coeff_neg,coeff_C_mul,
    at_unit f0 (below_zero _),g0,coeff_C_mul,shift_low _ _ _ pos,gp,hp] at row
  have ep : e=f.coeff p:=by linarith
  have eb : e=0 ∨ e=1:=by rw [ep];exact bf p
  let m:=p+p
  let P:=g+C e*(X^p*f)
  let Q:=h+C e*(X^p*g)+C (f.coeff m)*(X^m*f)
  have bp : Binary P:=join_bits bg (shift_bit bf _) gf eb
  have sep : Apart (h+C e*(X^p*g)) (X^m*f):=by
    intro i
    rcases hf i with hi|hi
    · rw [coeff_add,hi,zero_add,coeff_C_mul]
      by_cases l : p≤i
      · obtain ⟨j,rfl⟩:=Nat.exists_eq_add_of_le l
        rw [show X^m*f=X^p*(X^p*f) by rw [←mul_assoc,←pow_add],shift_read,shift_read]
        rcases gf j with a|a
        · exact Or.inl (by rw [a,mul_zero])
        exact Or.inr a
      exact Or.inl (by rw [shift_low _ _ _ (by omega),mul_zero])
    exact Or.inr hi
  have bq : Binary Q:=join_bits (join_bits bh (shift_bit bg _) hg eb) (shift_bit bf m) sep (bf m)
  have qm : Q.coeff m=f.coeff m:=by
    dsimp only [Q,m]
    rw [coeff_add,coeff_add,hm,coeff_C_mul,shift_read,gp,coeff_C_mul,coeff_X_pow_mul',
      if_pos le_rfl,Nat.sub_self,f0];ring
  have p0 : P.coeff 0=1:=by
    dsimp only [P]
    rw [coeff_add,g0,coeff_C_mul,shift_low _ _ _ pos];ring
  let c:=r+e^2-f.coeff m
  have main : P^2-f*Q=C c*(X^m*f^2):=by
    dsimp only [P,Q,c,m]
    simp only [pow_add,map_sub,map_add,map_pow]
    linear_combination eq
  obtain ⟨early,atM⟩:=shifted_square (m:=m) (c:=c) f0
  rw [←main] at early atM
  obtain ⟨same,top⟩:=three_rows f0 p0 bf bp bq early
  let k:=P.coeff m-f.coeff m
  have bk : k=0 ∨ k=1 ∨ k= -1:=by
    dsimp only [k]
    rcases bp m with a|a <;> rcases bf m with b|b <;> rw [a,b] <;> norm_num
  have ck : c=2*k:=by dsimp only [k];linarith only [atM,top,qm]
  rw [ck] at main
  have lock:=square_lock (by dsimp [m];omega) f0 bf bp bq bk main (fun i h=>(same i h).1) rfl
  refine ⟨k,?_⟩
  dsimp only [P,m] at lock
  linear_combination lock

end Green28R32
