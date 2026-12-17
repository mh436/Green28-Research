import ProjectionPatch42

noncomputable section
open Polynomial Green28R34 Green28R38
namespace Green28R42

/- Only g and h need degree bounds here. The endpoint argument uses
   the constant and leading coefficients of U. -/

theorem ends_low_mul {P : ZP} (Q : ZP) {i : ℕ} (lo : Low P i) :
    (P*Q).coeff i = P.coeff i * Q.coeff 0 := by
  simpa only [Nat.add_zero] using
    (firstProduct (B:=Q) (s:=0) lo (fun j hj => by omega)).2

theorem ends_mul_zero (P Q : ZP) :
    (P*Q).coeff 0 = P.coeff 0 * Q.coeff 0 :=
  ends_low_mul Q (fun j hj => by omega)

/-- If the mixed expression vanished, induction up to the first occupied
    position would force both binary masks to vanish. This includes a tie. -/
theorem projection_mixed_ne {A B V W : ZP} (T : ℤ)
    (a : A.coeff 0=1) (b : B.coeff 0=1) (w : W.coeff 0=0)
    (bv : BitsZ V) (bw : BitsZ W) (vn : V≠0) :
    A*W + V*B + C T*(V*W) ≠ 0 := by
  intro eq
  have zero : ∀ i, V.coeff i=0 ∧ W.coeff i=0 := by
    intro i
    induction i using Nat.strong_induction_on with
    | h i ih =>
      have vl : Low V i := fun j hj => (ih j hj).1
      have wl : Low W i := fun j hj => (ih j hj).2
      have e := congrArg (fun F : ZP => F.coeff i) eq
      dsimp only at e
      rw [coeff_add, coeff_add, coeff_C_mul, coeff_zero, mul_comm A W,
        ends_low_mul A wl, ends_low_mul B vl, ends_low_mul W vl] at e
      simp only [a,b,w,mul_one,mul_zero,add_zero] at e
      have vi := bv i
      have wi := bw i
      omega
  apply vn
  ext i
  rw [coeff_zero]
  exact (zero i).1

/-- After multiplying both patch coordinates by D, they have the same
    nonzero factor R. Constant terms (1,0) of the reduced pair force all
    coefficients of Y to vanish, even if no nonzero column was chosen. -/
theorem projection_kill_y {X Y D R A B : ZP} (rn : R≠0)
    (ex : D*X=R*A) (ey : D*Y=R*B)
    (a : A.coeff 0=1) (b : B.coeff 0=0)
    (line : ∀ i : ℕ, C (Y.coeff i)*X=C (X.coeff i)*Y) :
    Y=0 ∧ B=0 := by
  have yz : Y=0 := by
    ext i
    have e : C (Y.coeff i)*A=C (X.coeff i)*B := by
      apply mul_left_cancel₀ rn
      calc
        _ = C (Y.coeff i)*(R*A) := by ac_rfl
        _ = D*(C (Y.coeff i)*X) := by rw [← ex]; ac_rfl
        _ = D*(C (X.coeff i)*Y) := by rw [line i]
        _ = C (X.coeff i)*(R*B) := by rw [← ey]; ac_rfl
        _ = _ := by ac_rfl
    have c := congrArg (fun F : ZP => F.coeff 0) e
    dsimp only at c
    rw [coeff_C_mul,coeff_C_mul,a,b,mul_one,mul_zero] at c
    rw [coeff_zero]
    exact c
  refine ⟨yz,mul_left_cancel₀ rn ?_⟩
  rw [← ey,yz,mul_zero,mul_zero]

theorem ends_scale {V W f G t H A B : ZP} (b T : ℤ)
    (vf : V*f=t*A) (wg : W*G=B*H) :
    (V*W)*(f*G-C b*(t*H)) = (t*H)*(A*B-C b*(V*W)) ∧
    (V*W)*(f*H+t*G+C T*(t*H)) = (t*H)*(A*W+V*B+C T*(V*W)) := by
  constructor
  · calc
      _ = (V*f)*(W*G)-C b*((t*H)*(V*W)) := by ring
      _ = _ := by rw [vf,wg]; ring
  · calc
      _ = (V*f)*(W*H)+(V*t)*(W*G)+C T*((t*H)*(V*W)) := by ring
      _ = _ := by rw [vf,wg]; ring

/-- End obstruction for the columns of projection_patch. The constant
    b is arbitrary. Reflect g,h at m and U,V at U.natDegree, never at
    the degree of the shorter factor. The common factor is t*reflect m h. -/
theorem projection_ends {U V f g h t : ZP} {k : ℤ} (b : ℤ) {m : ℕ}
    (u0 : U.coeff 0=1) (ud : U.coeff U.natDegree=1)
    (v0 : V.coeff 0=0) (vn : V≠0) (bv : BitsZ V)
    (vd : V.natDegree<U.natDegree)
    (hg : g.natDegree≤m) (hh : h.natDegree≤m)
    (tn : t≠0) (hn : h≠0)
    (vf : V*f=t*(U-C k*V)) (vg : V*g=h*(U-C k*V))
    (line : ∀ i : ℕ,
      C ((patchY (k-1) m f g h t).coeff i) * patchX b m f g h t =
      C ((patchX b m f g h t).coeff i) * patchY (k-1) m f g h t) : False := by
  let d := U.natDegree
  let W := reflect d V
  let A := U-C k*V
  let B := reflect d U-C k*W
  have ad : A.natDegree≤d :=
    (natDegree_sub_le _ _).trans
      (max_le le_rfl ((natDegree_C_mul_le _ _).trans vd.le))
  have er : W*reflect m g=B*reflect m h := by
    have e : V*g=A*h := vg.trans (mul_comm _ _)
    have eq := congrArg (reflect (d+m)) e
    rw [reflect_mul V g vd.le hg,reflect_mul A h ad hh] at eq
    dsimp only [A] at eq
    rw [reflect_sub,reflect_C_mul] at eq
    exact eq
  have w0 : W.coeff 0=0 := by
    dsimp only [W]
    rw [coeff_reflect,revAt_le (Nat.zero_le d),Nat.sub_zero]
    exact coeff_eq_zero_of_natDegree_lt vd
  have bw : BitsZ W := by
    intro i
    dsimp only [W]
    rw [coeff_reflect]
    exact bv _
  have a0 : A.coeff 0=1 := by
    dsimp only [A]
    rw [coeff_sub,coeff_C_mul,u0,v0,mul_zero,sub_zero]
  have b0 : B.coeff 0=1 := by
    dsimp only [B]
    rw [coeff_sub,coeff_C_mul,w0,mul_zero,sub_zero,coeff_reflect,
      revAt_le (Nat.zero_le d),Nat.sub_zero]
    exact ud
  have x0 : (A*B-C b*(V*W)).coeff 0=1 := by
    rw [coeff_sub,coeff_C_mul,ends_mul_zero A B,ends_mul_zero V W,
      a0,b0,v0,one_mul,zero_mul,mul_zero,sub_zero]
  have y0 : (A*W+V*B+C (k-1)*(V*W)).coeff 0=0 := by
    rw [coeff_add,coeff_add,coeff_C_mul,ends_mul_zero A W,
      ends_mul_zero V B,ends_mul_zero V W,w0,v0]
    simp only [mul_zero,zero_mul,add_zero]
  have rn : t*reflect m h≠0 :=
    mul_ne_zero tn (fun e => hn (reflect_eq_zero_iff.mp e))
  have scaled := ends_scale (A:=A) (B:=B) b (k-1) vf er
  have dead := projection_kill_y
    (X:=patchX b m f g h t) (Y:=patchY (k-1) m f g h t)
    (D:=V*W) rn scaled.1 scaled.2 x0 y0 line
  exact projection_mixed_ne (k-1) a0 b0 w0 bv bw vn dead.2

end Green28R42
