import Gram38

noncomputable section
open Polynomial Finset Green28R34 Green28R38
namespace Green28R42

def patchX (b : ℤ) (m : ℕ) (f g h t : ZP) : ZP :=
  f*reflect m g - C b*(t*reflect m h)

def patchY (T : ℤ) (m : ℕ) (f g h t : ZP) : ZP :=
  f*reflect m h + t*reflect m g + C T*(t*reflect m h)

set_option maxHeartbeats 800000 in
/-- Regroup the four factors in the quadratic trace. Before imposing the
    two product equalities, the second coordinates are u and v. -/
theorem patch_trace {A : Type*} [CommRing A] (T b f g h t F G H S : A)
    (eq : f*h=t*g) (er : F*H=S*G) :
    2*((f*G-b*(t*H))*(F*g-b*(S*h))) +
      T*((f*G-b*(t*H))*(F*h+S*g+T*(S*h)) +
         (f*H+t*G+T*(t*H))*(F*g-b*(S*h))) +
      2*(b*((f*H+t*G+T*(t*H))*(F*h+S*g+T*(S*h)))) =
    2*((f*g+T*(f*h)+b*(t*h))*(F*G+T*(F*H)+b*(S*H))) := by
  let p := f*g+T*(f*h)+b*(t*h)
  let q := F*G+T*(F*H)+b*(S*H)
  let u := t*g-f*h
  let v := S*G-F*H
  calc
    _ = 2*(p*q) + T*(p*v+u*q) + 2*(b*(u*v)) := by
      dsimp only [p,q,u,v]
      ring
    _ = _ := by
      have hu : u=0 := sub_eq_zero.mpr eq.symm
      have hv : v=0 := sub_eq_zero.mpr er.symm
      simp only [hu,hv,mul_zero,zero_mul,add_zero,p,q]

/-- Reflection of all four inputs uses the same padding. This identity
    needs neither a sign condition on the discriminant nor binary inputs. -/
theorem projection_twice (T b : ℤ) (f g h t : ZP) {P : ZP} {m : ℕ}
    (hf : f.natDegree≤m) (hg : g.natDegree≤m)
    (hh : h.natDegree≤m) (ht : t.natDegree≤m)
    (eq : f*h=t*g) (hp : P=f*g+C T*(f*h)+C b*(t*h)) :
    let X := patchX b m f g h t
    let Y := patchY T m f g h t
    2*(X*reflect (m+m) X) +
      C T*(X*reflect (m+m) Y + Y*reflect (m+m) X) +
      2*(C b*(Y*reflect (m+m) Y)) = 2*(P*reflect (m+m) P) := by
  have er := congrArg (reflect (m+m)) eq
  rw [reflect_mul _ _ hf hh,reflect_mul _ _ ht hg] at er
  dsimp only [patchX,patchY]
  rw [hp]
  simp only [reflect_add,reflect_sub,reflect_C_mul,
    reflect_mul _ _ hf (back_deg g hg),reflect_mul _ _ ht (back_deg h hh),
    reflect_mul _ _ hf (back_deg h hh),reflect_mul _ _ ht (back_deg g hg),
    reflect_mul _ _ hf hg,reflect_mul _ _ hf hh,reflect_mul _ _ ht hh,back_twice]
  exact patch_trace (C T) (C b) f g h t (reflect m f) (reflect m g)
    (reflect m h) (reflect m t) eq er

/-- Evaluation at one recovers the norm of the sum of the columns. -/
theorem projection_at_one (T b : ℤ) (X Y P : ZP) {n : ℕ}
    (hx : X.natDegree≤n) (hy : Y.natDegree≤n) (hp : P.natDegree≤n)
    (e : 2*(X*reflect n X) + C T*(X*reflect n Y + Y*reflect n X) +
      2*(C b*(Y*reflect n Y)) = 2*(P*reflect n P)) :
    (X.eval 1)^2 + T*X.eval 1*Y.eval 1 + b*(Y.eval 1)^2 = (P.eval 1)^2 := by
  have d := congrArg (Polynomial.eval 1) e
  simp only [eval_add,eval_mul,eval_ofNat,eval_C,
    back_one X hx,back_one Y hy,back_one P hp] at d
  apply mul_left_cancel₀ (by decide : (2:ℤ)≠0)
  rw [sq (P.eval 1),← d]
  ring

/-- The middle coefficient is twice the sum of the individual norms.
    Only this step uses that P is binary. -/
theorem projection_coeff (T b : ℤ) (X Y P : ZP) {n : ℕ}
    (hp : P.natDegree≤n) (pb : BitsZ P)
    (e : 2*(X*reflect n X) + C T*(X*reflect n Y + Y*reflect n X) +
      2*(C b*(Y*reflect n Y)) = 2*(P*reflect n P)) :
    (∑ i∈range (n+1),
      ((X.coeff i)^2 + T*X.coeff i*Y.coeff i + b*(Y.coeff i)^2)) = P.eval 1 := by
  have d := congrArg (fun W : ZP => W.coeff n) e
  simp only [coeff_add,coeff_ofNat_mul,coeff_C_mul,bits_energy pb hp] at d
  simp only [dot_at,Finset.mul_sum,← Finset.sum_add_distrib] at d
  apply mul_left_cancel₀ (by decide : (2:ℤ)≠0)
  rw [Finset.mul_sum]
  refine Eq.trans ?_ d
  apply sum_congr rfl
  intro i _
  ring

/-- Both energy identities for the explicitly constructed pair, with
    common width m+m even when some leading coefficients vanish. -/
theorem projection_patch (T b : ℤ) (f g h t : ZP) {P : ZP} {m : ℕ}
    (hf : f.natDegree≤m) (hg : g.natDegree≤m)
    (hh : h.natDegree≤m) (ht : t.natDegree≤m)
    (eq : f*h=t*g) (hp : P=f*g+C T*(f*h)+C b*(t*h)) (pb : BitsZ P) :
    let X := patchX b m f g h t
    let Y := patchY T m f g h t
    X.natDegree≤m+m ∧ Y.natDegree≤m+m ∧
    (∑ i∈range (m+m+1),
      ((X.coeff i)^2 + T*X.coeff i*Y.coeff i + b*(Y.coeff i)^2)) = P.eval 1 ∧
    (X.eval 1)^2 + T*X.eval 1*Y.eval 1 + b*(Y.eval 1)^2 = (P.eval 1)^2 := by
  have hx : (patchX b m f g h t).natDegree≤m+m := by
    unfold patchX
    exact (natDegree_sub_le _ _).trans (max_le
      (natDegree_mul_le.trans (add_le_add hf (back_deg g hg)))
      ((natDegree_C_mul_le _ _).trans (natDegree_mul_le.trans (add_le_add ht (back_deg h hh)))))
  have hy : (patchY T m f g h t).natDegree≤m+m := by
    unfold patchY
    exact natDegree_add_le_of_degree_le
      (natDegree_add_le_of_degree_le
        (natDegree_mul_le.trans (add_le_add hf (back_deg h hh)))
        (natDegree_mul_le.trans (add_le_add ht (back_deg g hg))))
      ((natDegree_C_mul_le _ _).trans (natDegree_mul_le.trans (add_le_add ht (back_deg h hh))))
  have pd : P.natDegree≤m+m := by
    rw [hp]
    exact natDegree_add_le_of_degree_le
      (natDegree_add_le_of_degree_le
        (natDegree_mul_le.trans (add_le_add hf hg))
        ((natDegree_C_mul_le _ _).trans (natDegree_mul_le.trans (add_le_add hf hh))))
      ((natDegree_C_mul_le _ _).trans (natDegree_mul_le.trans (add_le_add ht hh)))
  have e := projection_twice T b f g h t hf hg hh ht eq hp
  exact ⟨hx,hy,projection_coeff T b _ _ P pd pb e,projection_at_one T b _ _ P hx hy pd e⟩

end Green28R42
