import Reduced107
noncomputable section
open Polynomial Finset G103.Poly G104
namespace G107
open G105
/- Adapted from Both105.build. Expose the common divisor and both quotients
   in the result so the two uses of L refer to the same factorisation. -/
variable {a : ℝ} {U V F : ZP} {B : RP}

set_option maxHeartbeats 700000 in
theorem factorBridge (c : Input a U V B) (ind : Indep a) (root : a^3+a=1)
    (bf : Bits F) (eq : act a U V*B=liftR F) :
    ∃ L T E, T.natDegree<L.natDegree ∧
      U=GCDMonoid.gcd U V * L ∧ V=GCDMonoid.gcd U V * T ∧
      F=N L T*E ∧ Nonempty (Bridge U V (GCDMonoid.gcd U V * reflect L.natDegree L)
        (GCDMonoid.gcd U V * reflect L.natDegree T)) := by
  have rel : a^3-((0:ℤ):ℝ)*a^2+((1:ℤ):ℝ)*a+((-1:ℤ):ℝ)=0 := by push_cast;linarith
  have nu := nz0 c.u
  have nv := c.nv
  obtain ⟨L,T,el,et,co⟩ := _root_.extract_gcd U V
  let G := GCDMonoid.gcd U V
  change U=G*L at el
  change V=G*T at et
  have mon := mono_of_bit c.hu nu
  have ngl := mul_ne_zero_iff.mp (show G*L≠0 by rw [←el];exact nu)
  have ngt := mul_ne_zero_iff.mp (show G*T≠0 by rw [←et];exact nv)
  have du : U.natDegree=G.natDegree+L.natDegree := by rw [el,natDegree_mul ngl.1 ngl.2]
  have dt : T.natDegree < L.natDegree := by
    have dv := c.dv
    rw [et,natDegree_mul ngt.1 ngt.2,du] at dv
    omega
  obtain ⟨E,ef⟩ := split_norm ngl.1 (gcd_isUnit_iff_isRelPrime.mp co)
    (show norm (G*L) (G*T) ∣ F*(G*L)^2 ∧ norm (G*L) (G*T) ∣ F*(G*T)^2 by
      rw [←el,←et];exact norm_pair rel ind mon c.dv eq)
  change F=G*norm L T*E at ef
  let D := L.natDegree
  let R := G*reflect D L
  let W := G*reflect D T
  let M := norm (reflect D L) (reflect D T)
  have dl : L.natDegree≤D := le_rfl
  have br : Bits R := by
    dsimp only [R];rw [mul_comm]
    exact flip_bits dl le_rfl (by rw [mul_comm,←el];exact c.hu)
  have bw : Bits W := by
    dsimp only [W];rw [mul_comm]
    exact flip_bits dt.le le_rfl (by rw [mul_comm,←et];exact c.hv)
  have mf : Bits (G*M*E) := by
    rw [show G*M*E=reflect (3*D) (norm L T)*(G*E) by
      dsimp only [M,norm];rw [nm_flip 0 1 (-1) dl dt.le];ring]
    exact flip_bits (deg_norm dt).le le_rfl (by rw [ef] at bf;convert bf using 1;ring)
  have r0 : R.coeff 0=1 := by
    have z := c.u
    rw [el,coeff_mul_zero] at z
    apply (br 0).resolve_left
    dsimp only [R,D]
    rw [coeff_mul_zero,coeff_reflect,revAt_zero,←leadingCoeff]
    exact mul_ne_zero (left_ne_zero_of_mul (z.trans_ne one_ne_zero))
      (leadingCoeff_ne_zero.mpr ngl.2)
  have w0 : W.coeff 0=0 := by
    dsimp only [W,D]
    rw [coeff_mul_zero,coeff_reflect,revAt_zero,coeff_eq_zero_of_natDegree_lt dt,mul_zero]
  have nw : W≠0 := mul_ne_zero ngl.1 (nonzero_reverse ngt.2 _)
  obtain ⟨dr,dw⟩ := refl_mul_deg dt.le el c.u
    (show (G*T).coeff 0=0 by rw [←et,c.v]) (mul_ne_zero ngt.1 ngt.2)
  change R.natDegree=U.natDegree at dr
  obtain ⟨f1,f2⟩ := flip_eqns c eq ngl.1 el et dt ef
  have flip : Bin (act a (reflect U.natDegree R) (reflect U.natDegree W)*B) := by
    rw [show act a (reflect U.natDegree R) (reflect U.natDegree W)*B=_ from f1]
    intro i;rw [lift_coeff]
    have b := flip_bits (P:=G) le_rfl (Q:=norm L T*E) le_rfl (by rw [ef,mul_assoc] at bf;exact bf)
    simpa using b i
  have c2 := revin c br bw dr r0 w0 nw (dw.trans_eq dr.symm) flip
  have rs (M' : ZP) (b : Bits (G*M'*E)) : Bits (G*M'*E.reverse) := by
    rw [mul_comm]
    exact flip_bits le_rfl le_rfl (by rw [mul_comm];exact b)
  have gf := bf
  rw [ef] at gf
  obtain ⟨f⟩ := make c ind root bf mf eq (show norm U V*(G*M*E)=F*norm R W by
    rw [ef,el,et];dsimp only [R,W,M,norm,nm];ring) flip
  obtain ⟨h⟩ := make c2 ind root (rs _ mf) (rs _ gf) f2 (R:=U) (W:=V) (by
    rw [el,et];dsimp only [R,W,M,norm,nm,D];ring) (by rw [dr];exact c.reverse.bin)
  have fact : F=N L T*(G*E) := by rw [ef,show norm L T=N L T by simp [norm,nm,N]];ring
  refine ⟨L,T,G*E,dt,el,et,fact,?_⟩
  change Nonempty (Bridge U V R W)
  refine ⟨⟨f,h,dr,?_,?_⟩⟩
  · dsimp only [W,D];rw [du,et,mul_comm G,mul_comm G T,Nat.add_comm]
    exact flip_autocorr dt.le le_rfl
  · dsimp only [W,R,D]
    rw [du,et,el,reflect_mul _ _ le_rfl dt.le,reflect_mul _ _ le_rfl le_rfl]
    intro H
    exact congrArg (fun p : ZP => p*reflect L.natDegree L) (mul_right_cancel₀ (nonzero_reverse ngt.2 _) H)
end G107
