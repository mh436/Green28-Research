import Pair104
noncomputable section
open Polynomial Finset G103.Poly
namespace G104

variable {a : ℝ} {t m l : ℤ} {U V F R W H : ZP} {B : RP} {p D : ℕ}
def Bin (P : RP) := ∀ i : ℕ, P.coeff i=0 ∨ P.coeff i=1
def act (a : ℝ) (U V : ZP) := liftR U + C a * liftR V

theorem mul3 {L T J : ZP} (d : L.natDegree≤D) (e : T.natDegree≤D) (f : J.natDegree≤D) :
    reflect (3*D) (L*T*J) = reflect D L*reflect D T*reflect D J := by
  rw [show 3*D=D+D+D by omega,reflect_mul _ _ (natDegree_mul_le.trans (Nat.add_le_add d e)) f,
    reflect_mul _ _ d e]

theorem nm_flip (t m l : ℤ) (d : U.natDegree≤D) (e : V.natDegree≤D) :
    reflect (3*D) (nm t m l U V) = nm t m l (reflect D U) (reflect D V) := by
  simp only [nm,show ∀ T : ZP,T^3=T*T*T from fun T => by ring,sq,←mul_assoc U V V,
    ←mul_assoc (reflect D U) (reflect D V) (reflect D V),
    reflect_sub,reflect_add,reflect_C_mul,mul3 d d d,mul3 d d e,mul3 d e e,mul3 e e e]

theorem nm_le (t m l : ℤ) (d : U.natDegree≤D) (e : V.natDegree≤D) :
    (nm t m l U V).natDegree≤3*D := by
  apply (natDegree_sub_le _ _).trans
  apply max_le
  · apply (natDegree_add_le _ _).trans
    apply max_le
    · apply (natDegree_add_le _ _).trans
      apply max_le
      · rw [natDegree_pow];omega
      apply (natDegree_C_mul_le _ _).trans
      apply natDegree_mul_le.trans
      rw [natDegree_pow];omega
    apply (natDegree_C_mul_le _ _).trans
    apply natDegree_mul_le.trans
    rw [natDegree_pow];omega
  apply (natDegree_C_mul_le _ _).trans
  rw [natDegree_pow];omega

theorem mono_of_bit (hu : Bits U) (nz : U≠0) : U.Monic := by
  apply monic_of_natDegree_le_of_coeff_eq_one U.natDegree le_rfl
  exact (hu _).resolve_left (by rw [← leadingCoeff,leadingCoeff_eq_zero];exact nz)

theorem lownz {P Q : ZP} (h : Low p (P*Q)) (e : Q.coeff 0 ≠ 0) : Low p P := by
  intro j
  induction j using Nat.strong_induction_on with
  | h j ih =>
    intro lt
    have f : Low j P := fun i hi => ih i hi (by omega)
    exact (mul_eq_zero.mp ((f.head Q).symm.trans (h _ lt))).resolve_right e

structure Twin (t m l : ℤ) (a : ℝ) (U V F : ZP) (B : RP) (p : ℕ) where
  R : ZP
  W : ZP
  H : ZP
  br : Bits R
  bw : Bits W
  bh : Bits H
  r0 : R.coeff 0=1
  w0 : W.coeff 0=0
  lw : Low p W
  dr : R.natDegree≤U.natDegree
  dw : W.natDegree≤U.natDegree
  eq : nm t m l U V * H = F * nm t m l R W
  flip : Bin (act a (reflect U.natDegree R) (reflect U.natDegree W) * B)

theorem twin (rel : a^3-t*a^2+m*a+l=0) (ind : Indep a)
    (hu : Bits U) (hv : Bits V) (hf : Bits F) (u : U.coeff 0=1)
    (nv : V≠0) (dv : V.natDegree<U.natDegree)
    (eq : act a U V * B = liftR F) (hp : 0<p) (rp : Low p (reflect U.natDegree V)) :
    Nonempty (Twin t m l a U V F B p) := by
  have nu : U≠0 := by intro h; rw [h,coeff_zero] at u;contradiction
  have mon := mono_of_bit hu nu
  obtain ⟨L,T,el,et,co⟩ := _root_.extract_gcd U V
  let G := GCDMonoid.gcd U V
  change U=G*L at el
  change V=G*T at et
  have ngl := mul_ne_zero_iff.mp (show G*L≠0 by rw [←el];exact nu)
  have ngt := mul_ne_zero_iff.mp (show G*T≠0 by rw [←et];exact nv)
  have deg : U.natDegree=G.natDegree+L.natDegree := by rw [el,natDegree_mul ngl.1 ngl.2]
  have dt : T.natDegree ≤ L.natDegree := by
    rw [et,natDegree_mul ngt.1 ngt.2,deg] at dv
    omega
  obtain ⟨E,ef⟩ := split_norm ngl.1 (gcd_isUnit_iff_isRelPrime.mp co)
    (show nm t m l (G*L) (G*T) ∣ F*(G*L)^2 ∧ nm t m l (G*L) (G*T) ∣ F*(G*T)^2 by
      rw [←el,←et];exact norm_pair rel ind mon dv eq)
  let D := L.natDegree
  let R := G*reflect D L
  let W := G*reflect D T
  let H := nm t m l (reflect D L) (reflect D T)*(G*E)
  have dl : L.natDegree≤D := le_rfl
  have br : Bits R := by
    dsimp only [R];rw [mul_comm]
    exact flip_bits dl le_rfl (by rw [mul_comm,←el];exact hu)
  have bw : Bits W := by
    dsimp only [W];rw [mul_comm]
    exact flip_bits dt le_rfl (by rw [mul_comm,←et];exact hv)
  have bh : Bits H := by
    dsimp only [H];rw [←nm_flip t m l dl dt]
    exact flip_bits (nm_le t m l dl dt) le_rfl (by rw [ef] at hf;convert hf using 1;ring)
  have z := u
  rw [el,coeff_mul_zero] at z
  have r0 : R.coeff 0=1 := by
    apply (br 0).resolve_left
    dsimp only [R,D]
    rw [coeff_mul_zero,coeff_reflect,revAt_zero,←leadingCoeff]
    exact mul_ne_zero (left_ne_zero_of_mul (z.trans_ne one_ne_zero))
      (leadingCoeff_ne_zero.mpr ngl.2)
  have lw : Low p W := by
    rw [deg,et,reflect_mul _ _ le_rfl dt,mul_comm] at rp
    exact (lownz rp (by rw [coeff_reflect,revAt_zero,←leadingCoeff];exact leadingCoeff_ne_zero.mpr ngl.1)).left _
  refine ⟨⟨R,W,H,br,bw,bh,r0,lw _ hp,lw,?_,?_,?_,?_⟩⟩
  · rw [deg];exact natDegree_mul_le.trans (Nat.add_le_add le_rfl (reflected_le dl))
  · rw [deg];exact natDegree_mul_le.trans (Nat.add_le_add le_rfl (reflected_le dt))
  · rw [el,et,ef]
    dsimp only [R,W,H,nm];ring
  have split : act a L T * B = liftR (nm t m l L T*E) := by
    have nz : liftR G≠0 := (Polynomial.map_ne_zero_iff (Int.cast_injective (α:=ℝ))).mpr ngl.1
    apply mul_left_cancel₀ nz
    rw [el,et,ef] at eq
    simp only [act,liftR,Polynomial.map_mul] at eq ⊢
    linear_combination eq
  have hb : Bits (reflect G.natDegree G*(nm t m l L T*E)) :=
    flip_bits le_rfl le_rfl (by rw [ef,mul_assoc] at hf;exact hf)
  have q : act a (reflect U.natDegree R) (reflect U.natDegree W)*B =
      liftR (reflect G.natDegree G*(nm t m l L T*E)) := by
    dsimp only [R,W]
    rw [deg,reflect_mul _ _ le_rfl (reflected_le dl),reflect_mul _ _ le_rfl (reflected_le dt),
        twice,twice]
    simp only [act,liftR,Polynomial.map_mul] at split ⊢
    linear_combination Polynomial.map (Int.castRingHom ℝ) (reflect G.natDegree G) * split
  rw [q]
  intro i
  rw [lift_coeff]
  simpa using hb i
end G104
