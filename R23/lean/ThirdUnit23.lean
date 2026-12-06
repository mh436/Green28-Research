import QuarticResult23

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R17 Green28R21 Green28R22
namespace Green28R23

theorem third_band_witness {A B : Poly} {t a p : ℕ} (S : Single A B t)
    (pal : unitMask A=(unitMask A).reverse) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (deep : 3*a≤t) (pu : p∈units A) (lo : 2*a≤p) (up : p<3*a)
    (dg : (minpoly ℤ (A.coeff t)).natDegree=4) : B.coeff (p-2*a)=1 := by
  let P:=unitMask A
  let Z:=P-1
  let m:=minpoly ℤ (A.coeff t)
  obtain ⟨D,H⟩:=side_exists (k:=0) S dg
  have hi:=factor_integral S.ma S.mb S.bits t
  obtain ⟨tr',sec⟩:=quartic_trace_and_second S.ma S.mb S.ha S.hb S.bits S.sole ((rational_min_degree hi).trans dg)
  have tr : m.coeff 3= -1:=by change -m.coeff 3=1 at tr';omega
  have gap (i) (low : i<2*a) (ne : i≠a) : Z.coeff i=0:=by
    by_cases small : i<a
    · dsimp [Z,P];rw [coeff_sub,mask_prefix_one S.a0 least small i le_rfl,sub_self]
    · have missing:=no_unit_between S pal au ap least (by omega : a<i) low
      have notunit : A.coeff i≠1:=fun one=>missing (mem_units.mpr one)
      simp [Z,P,unitMask_coeff,notunit,coeff_sub,coeff_one,show i≠0 by omega,show 0≠i by omega]
  have za : Z.coeff a=1:=by simp [Z,P,unitMask_coeff,mem_units.mp au,coeff_sub,coeff_one,ap,Ne.symm ap]
  obtain ⟨L,shape⟩:=second_mask_band za gap
  let E:=P^2*D
  let M:=P^3*D
  have ep : E.coeff p=0:=by
    have b:=reciprocal_contact_hole S pal au ap least pu (by omega) (by omega)
    rw [Nat.add_comm p t] at b
    have m0 : M.coeff (t+p)=0:=by by_contra nz;exact H.read_nonzero tr _ (by omega) nz b
    have e:=H.first_two tr (t+p) (by omega)
    change B.coeff (t+p)=(M.coeff (t+p):ℝ)+(1-A.coeff t)*(shifted E t (t+p):ℝ) at e
    rw [b,m0,Int.cast_zero,zero_add,shift_at] at e
    exact_mod_cast (mul_eq_zero.mp e.symm).resolve_left (sub_ne_zero.mpr S.fraction.2.symm)
  have mp : M.coeff p=0:=by
    have e:=(H.low p (by omega)).1
    rw [opposite_unit_hole S (by omega) (mem_units.mp pu)] at e;exact_mod_cast e.symm
  have full : (P^4*D).coeff p=1:=by
    have nz:=nonzero_sum A B S.ha S.hb (mem_units.mp pu ▸ one_ne_zero) (S.b0 ▸ one_ne_zero)
    have row:=(S.bits p).resolve_left (by simpa using nz)
    have e:=H.real_coeff p;rw [row] at e
    rw [←low_norm_word (m:=m) (t:=t) H.top tr sec (by omega)];exact_mod_cast e.symm
  have pol : E=C 2*M-P^4*D+Z^2*E:=by dsimp [E,M,Z];norm_num;ring
  have factor : Z^2*E=X^(2*a)*E+X^(3*a)*((C 2*L+X^a*L^2)*E):=by
    rw [shape,show 2*a=a*2 by omega,show 3*a=a*3 by omega,pow_mul,pow_mul];norm_num;ring
  have read:=congrArg (fun R:ℤ[X]=>R.coeff p) pol
  dsimp only at read
  rw [factor,coeff_add,coeff_sub,coeff_C_mul,mp,full,ep,coeff_add,coeff_X_pow_mul',if_pos lo,
    coeff_X_pow_mul',if_neg (not_le_of_gt up)] at read
  have e1 : E.coeff (p-2*a)=1:=by omega
  have eq:=equal_prefix_powers H.p0 H.d0 (t:=p-2*a) (mask_prefix_one S.a0 least (by omega))
  have low:=(H.low (p-2*a) (by omega)).1
  change B.coeff (p-2*a)=(M.coeff (p-2*a):ℝ) at low
  have equal : M.coeff (p-2*a)=E.coeff (p-2*a):=(eq _ 3 le_rfl).trans (eq _ 2 le_rfl).symm
  simpa [equal,e1] using low

theorem third_band_unique {A B : Poly} {t a p q : ℕ} (S : Single A B t)
    (pal : unitMask A=(unitMask A).reverse) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (deep : 3*a≤t) (dg : (minpoly ℤ (A.coeff t)).natDegree=4)
    (pu : p∈units A) (pl : 2*a≤p) (pr : p<3*a)
    (qu : q∈units A) (ql : 2*a≤q) (qr : q<3*a) : p=q := by
  have bp:=third_band_witness S pal au ap least deep pu pl pr dg
  have bq:=third_band_witness S pal au ap least deep qu ql qr dg
  exact unit_pair_unique A B S.ha S.hb S.bits q (p-2*a) p (q-2*a) (mem_units.mp qu) bp
    (mem_units.mp pu ▸ one_ne_zero) (bq ▸ one_ne_zero) (by omega)

end Green28R23
