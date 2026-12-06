import DoubleRead23

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R23

theorem last_read_contradiction {A B : Poly} {r s a} {m P D : ℤ[X]} (H : Side A B r s 0 m P D)
    (long : 2*a<r) (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (tr : m.coeff 3= -1) (sec : m.coeff 2=1)
    (letters : ∀j,D.coeff j=0 ∨ D.coeff j=1 ∨ D.coeff j= -3 ∨ D.coeff j=D.coeff (2*a))
    (squares : ∀j,shifted D r j=0 → (P*D).coeff j=0 ∨ (P*D).coeff j=1 ∨ (P*D).coeff j= -2) : False := by
  let Z:=P-1
  let M:=P^3*D
  have S:=H.real_factor
  have zn (i) : 0≤Z.coeff i:=by dsimp only [Z];rw [H.mask];exact mask_tail_nonnegative S i
  have mn (i) (le : i≤3*a) : 0≤M.coeff i:=(bit_bounds (long_mass_bit H long least tr le)).1
  have za : Z.coeff a=1:=by simp [Z,coeff_sub,H.mask,unitMask_coeff,mem_units.mp au,coeff_one,ap,Ne.symm ap]
  have m0 : M.coeff 0=1:=part_zero H.p0 H.d0 3
  have ma : M.coeff a=0:=by
    have e:=(H.low a (by omega)).1
    rw [opposite_unit_hole S (Nat.pos_of_ne_zero ap) (mem_units.mp au)] at e
    exact_mod_cast e.symm
  obtain ⟨K,form,k0⟩:=first_mask_factor S.a0 au ap least
  rw [←H.mask] at form
  have zp : Z=X^a*K:=by dsimp [Z];rw [form];ring
  have pow:=tail_powers (M:=M) zp k0 m0
  have double:=double_read H long au ap least tr sec
  change 0≤M.coeff (2*a) ∧ 0≤(Z*M).coeff (2*a) ∧ M.coeff (2*a)+(Z*M).coeff (2*a)≤1 ∧
    D.coeff (2*a)=M.coeff (2*a)-3*(Z*M).coeff (2*a)+6 ∧
    (P*D).coeff (2*a)=M.coeff (2*a)-2*(Z*M).coeff (2*a)+3 at double
  have allowed:=squares (2*a) (by simp [shifted,not_le_of_gt long])
  have d2 : D.coeff (2*a)=3:=by omega
  have z2 : (Z*M).coeff (2*a)=1:=by omega
  have inv (j) (lt : j<4*a) :
      D.coeff j=M.coeff j-3*(Z*M).coeff j+6*(Z^2*M).coeff j-10*(Z^3*M).coeff j ∧
      (P*D).coeff j=M.coeff j-2*(Z*M).coeff j+3*(Z^2*M).coeff j-4*(Z^3*M).coeff j:=
    inverse_band form lt
  have row (j) (le : j≤3*a) :
      0≤M.coeff j ∧ 0≤(Z*M).coeff j ∧ 0≤shifted M r j ∧ M.coeff j+(Z*M).coeff j+shifted M r j≤1:=
    long_mass_row H long least tr sec le
  have van (p) (lt : p<2*a) (ne : p≠a) : Z.coeff p=0:=by
    by_cases low : p<a
    · simp [zp,coeff_X_pow_mul',not_le_of_gt low]
    · by_contra live
      have pn : p≠0:=by omega
      have one : Z.coeff p=1:=by
        have bits : IsBit (P.coeff p):=H.mask ▸ unitMask_bits A p
        have eq : Z.coeff p=P.coeff p:=by simp [Z,coeff_sub,coeff_one,pn,Ne.symm pn]
        rcases bits with b|b <;> omega
      let j:=a+p
      have before : j<3*a:=by dsimp [j];omega
      have sq:=two_orders (Z:=Z) (M:=M) (j:=j) (by omega : a<p) rfl za one zn m0 (fun i x=>mn i (by omega))
      have cube:=(pow 3).2 j before
      have z:=row j before.le
      have e:=(inv j (by omega)).1
      have cat:=letters j
      omega
  obtain ⟨K',sh⟩:=second_mask_band za van
  have sq:=second_mask_powers (Nat.pos_of_ne_zero ap) sh m0 ma z2
  have cube:=(pow 3).1
  have e:=inv (3*a) (by omega)
  have endcap:=row (3*a) le_rfl
  have d3:=letters (3*a)
  have mz : M.coeff (3*a)=1:=by omega
  have j3 : (P*D).coeff (3*a)=3:=by omega
  have unused : shifted M r (3*a)=0:=by omega
  have clean : shifted D r (3*a)=0:=by
    by_cases fit : r≤3*a
    · have small : 3*a-r<a:=by omega
      have same:=equal_prefix_powers H.p0 H.d0 (t:=3*a-r) (by rw [H.mask];exact mask_prefix_one S.a0 least small)
      rw [shifted,if_pos fit] at unused ⊢
      exact (same _ 3 le_rfl).symm.trans unused
    · simp [shifted,fit]
  have finalSlot:=squares (3*a) clean
  omega

end Green28R23
