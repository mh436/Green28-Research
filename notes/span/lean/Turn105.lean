import Bridge105
noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V G L T F E : ZP} {B : RP} {a : ℝ}

theorem deg_norm (dv : T.natDegree<L.natDegree) : (norm L T).natDegree=3*L.natDegree := by
  have e : norm L T=L^3+(L*T^2+T^3) := by simp [norm,nm,add_assoc]
  rw [e,natDegree_add_eq_left_of_natDegree_lt,natDegree_pow]
  apply lt_of_le_of_lt (natDegree_add_le _ _)
  apply max_lt
  · apply lt_of_le_of_lt natDegree_mul_le
    rw [natDegree_pow,natDegree_pow];omega
  rw [natDegree_pow,natDegree_pow];omega

theorem refl_mul_deg (d : T.natDegree≤L.natDegree) (el : U=G*L)
    (u : U.coeff 0=1) (v : (G*T).coeff 0=0) (nv : G*T≠0) :
    (G*reflect L.natDegree L).natDegree=U.natDegree ∧
    (G*reflect L.natDegree T).natDegree<U.natDegree := by
  have nu := nz0 u
  rw [el] at u nu ⊢
  obtain ⟨ng,nl⟩ := mul_ne_zero_iff.mp nu
  rw [coeff_mul_zero] at u v
  have ht : T.coeff 0=0 :=
    (mul_eq_zero.mp v).resolve_left (left_ne_zero_of_mul (u.trans_ne one_ne_zero))
  have lt : L.coeff 0≠0 := right_ne_zero_of_mul (u.trans_ne one_ne_zero)
  have dl : (reflect L.natDegree L).natDegree=L.natDegree := by
    apply le_antisymm (reflected_le le_rfl)
    apply le_natDegree_of_ne_zero
    rw [coeff_reflect,revAt_le le_rfl,Nat.sub_self];exact lt
  have hn := nonzero_reverse (mul_ne_zero_iff.mp nv).2 L.natDegree
  have dt := lt_of_le_of_ne (reflected_le d) (by
    intro z
    apply leadingCoeff_ne_zero.mpr hn
    rw [leadingCoeff,z,coeff_reflect,revAt_le le_rfl,Nat.sub_self,ht])
  rw [natDegree_mul ng (nonzero_reverse nl _),natDegree_mul ng nl,dl,natDegree_mul ng hn]
  omega

theorem flip_eqns (c : Input a U V B) (eq : act a U V*B=liftR F)
    (ng : G≠0) (el : U=G*L) (et : V=G*T) (dt : T.natDegree<L.natDegree)
    (ef : F=G*norm L T*E) :
    act a (reflect U.natDegree (G*reflect L.natDegree L))
      (reflect U.natDegree (G*reflect L.natDegree T))*B =
        liftR (reflect G.natDegree G*(norm L T*E)) ∧
    act a (G*reflect L.natDegree L) (G*reflect L.natDegree T)*B.reverse =
      liftR (G*norm (reflect L.natDegree L) (reflect L.natDegree T)*E.reverse) := by
  have split : act a L T * B = liftR (norm L T*E) := by
    have nz : liftR G≠0 := (Polynomial.map_ne_zero_iff (Int.cast_injective (α:=ℝ))).mpr ng
    apply mul_left_cancel₀ nz
    rw [el,et,ef] at eq
    simp only [act,liftR,Polynomial.map_mul] at eq ⊢
    linear_combination eq
  have nu := nz0 c.u
  rw [el] at nu
  have du : U.natDegree=G.natDegree+L.natDegree := by
    rw [el,natDegree_mul ng (mul_ne_zero_iff.mp nu).2]
  constructor
  · rw [du,reflect_mul _ _ le_rfl (reflected_le le_rfl),reflect_mul _ _ le_rfl
        (reflected_le dt.le),twice,twice]
    simp only [act,liftR,Polynomial.map_mul] at split ⊢
    linear_combination Polynomial.map (Int.castRingHom ℝ) (reflect G.natDegree G) * split
  have df : F.natDegree=U.natDegree+B.natDegree := by
    have h := congrArg natDegree eq
    rw [natDegree_mul (nz0 c.a0) (nz0 c.b),(act_degree a c.hu c.u c.dv).1,
      show (liftR F).natDegree = F.natDegree from natDegree_map_eq_of_injective
        (Int.cast_injective (α:=ℝ)) _] at h
    exact h.symm
  have nf : F≠0 := by
    intro z;rw [z,show liftR 0=0 by simp [liftR]] at eq
    exact mul_ne_zero (nz0 c.a0) (nz0 c.b) eq
  rw [ef] at nf df
  obtain ⟨gn,ne⟩ := mul_ne_zero_iff.mp nf
  rw [natDegree_mul gn ne,natDegree_mul ng (mul_ne_zero_iff.mp gn).2,deg_norm dt,du] at df
  have h := congrArg (reflect (L.natDegree+B.natDegree)) split
  have dx : (act a L T).natDegree≤L.natDegree :=
    (natDegree_add_le _ _).trans (max_le (natDegree_map_le _ _)
      ((natDegree_C_mul_le _ _).trans ((natDegree_map_le _ _).trans dt.le)))
  rw [reflect_mul _ _ dx le_rfl,←flip_act,
      show L.natDegree+B.natDegree=3*L.natDegree+E.natDegree by omega] at h
  have r : reflect (3*L.natDegree+E.natDegree) (liftR (norm L T*E)) =
      liftR (norm (reflect L.natDegree L) (reflect L.natDegree T)*E.reverse) := by
    rw [show norm (reflect L.natDegree L) (reflect L.natDegree T)=
      reflect (3*L.natDegree) (norm L T) from (nm_flip _ _ _ le_rfl dt.le).symm,
      Polynomial.reverse,←reflect_mul _ _ (deg_norm dt).le le_rfl]
    ext i;rw [coeff_reflect,lift_coeff,lift_coeff,coeff_reflect]
  rw [r] at h
  simp only [act,liftR,Polynomial.map_mul,Polynomial.reverse] at h ⊢
  linear_combination Polynomial.map (Int.castRingHom ℝ) G * h

end G105
