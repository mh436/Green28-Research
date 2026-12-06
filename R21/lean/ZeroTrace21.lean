import SingleResults21

noncomputable section
open Finset Polynomial Green28 Green28R17
namespace Green28R21

/-- The reflected prefix with first two symmetric coefficients 0,1 works in every
    degree at least three. A least early unit would read a signed -1 at the last row. -/
theorem zero_trace_early_impossible {m P R D : ℤ[X]} {k t s a : ℕ}
    (top : m.coeff (k+3)=1) (tr : m.coeff (k+2)=0) (sec : m.coeff (k+1)=1)
    (ts : t<s) (ap : 0<a) (at' : a<t) (p0 : P.coeff 0=1) (r0 : R.coeff 0=1)
    (d0 : D.coeff 0=1) (pa : P.coeff a=1) (early : ∀i,0<i → i<a → P.coeff i=0)
    (pb : bitZ P) (rb : bitZ R) (fb : bitZ (mix m P (-X^t) (k+3)*D))
    (gb : bitZ (mix m R (-X^s) (k+3)*D))
    (fa : (mix m P (-X^t) (k+3)*D).coeff a=1)
    (fx : (mix m P (-X^t) (k+3)*D).coeff (2*t+a)=1) (px : P.coeff (2*t+a)=0) : False := by
  let x:=2*t+a
  let F:=mix m P (-X^t) (k+3)*D
  let G:=mix m R (-X^s) (k+3)*D
  have row (S : ℤ[X]) (v i : ℕ) (lo : i<3*v) :
      (mix m S (-X^v) (k+3)*D).coeff i=(S^(k+3)*D).coeff i+shifted (S^(k+1)*D) (2*v) i:=by
    simpa only [tr,neg_zero,zero_mul,add_zero,sec,one_mul] using second_row m S D k v i top lo
  have matchOne (i) (lt : i<a) : P.coeff i=(1:ℤ[X]).coeff i:=by
    by_cases z : i=0
    · subst i;simp [p0]
    · simp [coeff_one,z,Ne.symm z,early i (Nat.pos_of_ne_zero z) lt]
  have fromOne (i n : ℕ) (le : i≤a) :
      (P^n*D).coeff i-D.coeff i=(n:ℤ)*(P.coeff i-(1:ℤ[X]).coeff i):=by
    simpa only [one_pow,one_mul] using power_gap P 1 D i n p0 (by simp) d0 (fun j hj=>matchOne j (hj.trans_le le))
  have plain (i) (lo : i≤a) : F.coeff i=(P^(k+3)*D).coeff i:=by
    simpa [F,shifted,show ¬2*t≤i by omega] using row P t i (by omega)
  have earlyPow (i n : ℕ) (lt : i<a) : (P^n*D).coeff i=D.coeff i:=by
    have e:=fromOne i n lt.le;rw [matchOne i lt,sub_self,mul_zero] at e;exact sub_eq_zero.mp e
  have earlyBit (i) (lt : i<a) : D.coeff i=0 ∨ D.coeff i=1:=by
    have e:=(plain i lt.le).trans (earlyPow _ _ lt)
    exact e ▸ fb i
  have neg : (P^(k+1)*D).coeff a= -1:=by
    have e:=fromOne a (k+3) le_rfl
    have f:=fromOne a (k+1) le_rfl
    rw [←plain a le_rfl,show F.coeff a=1 from fa] at e
    simp [pa,coeff_one,ap.ne',Ne.symm ap.ne'] at e f;omega
  have rshift (j) (le : j≤x) (same : ∀i<j,P.coeff i=R.coeff i) :
      shifted (R^(k+1)*D) (2*s) j=0 ∨ shifted (R^(k+1)*D) (2*s) j=1 := by
    by_cases l : 2*s≤j
    · let i:=j-2*s
      have ij : i<j:=by dsimp [i];omega
      have ia : i<a:=by dsimp [i];dsimp [x] at le;omega
      have e:=power_gap P R D i (k+1) p0 r0 d0 (fun z hz=>same z (hz.trans ij))
      rw [same i ij,sub_self,mul_zero] at e
      have eq:=(sub_eq_zero.mp e).symm.trans (earlyPow i (k+1) ia)
      rw [shifted,if_pos l];exact eq.symm ▸ earlyBit i ia
    · simp [shifted,l]
  have diff (j) (le : j≤x) (same : ∀i<j,P.coeff i=R.coeff i) :
      F.coeff j-G.coeff j=((k+3:ℕ):ℤ)*(P.coeff j-R.coeff j)+
        shifted (P^(k+1)*D) (2*t) j-shifted (R^(k+1)*D) (2*s) j:=by
    dsimp [x] at le
    dsimp only [F,G];rw [row P t j (by omega),row R s j (by omega)]
    linarith only [power_gap P R D j (k+3) p0 r0 d0 same]
  have nn : (3:ℤ)≤(k+3:ℕ):=by push_cast;omega
  have ident (j : ℕ) : j<x → P.coeff j=R.coeff j:=by
    induction j using Nat.strong_induction_on with
    | h j ih =>
      intro lo
      have same (i) (lt : i<j):=ih i lt (lt.trans lo)
      have e:=diff j lo.le same
      have rf:=rshift j lo.le same
      have lf : shifted (P^(k+1)*D) (2*t) j=0 ∨ shifted (P^(k+1)*D) (2*t) j=1:=by
        by_cases fit : 2*t≤j
        · have ij : j-2*t<a:=by dsimp [x] at lo;omega
          rw [shifted,if_pos fit,earlyPow _ _ ij];exact earlyBit _ ij
        · simp [shifted,fit]
      have f : F.coeff j=0 ∨ F.coeff j=1:=fb j
      have g : G.coeff j=0 ∨ G.coeff j=1:=gb j
      rcases pb j with p|p <;> rcases rb j with r|r <;> rw [p,r] at e ⊢ <;> omega
  have e:=diff x le_rfl ident
  have rf:=rshift x le_rfl ident
  have left : shifted (P^(k+1)*D) (2*t) x= -1:=by
    simp [shifted,x,neg]
  have f : F.coeff x=1:=fx
  have g : G.coeff x=0 ∨ G.coeff x=1:=gb x
  have p : P.coeff x=0:=px
  rcases rb x with r|r <;> rw [p,r] at e <;> omega

theorem short_zero_trace_bound {A B : Poly} {t k : ℕ} (S : Single A B t) (orient : t<A.natDegree-t)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=k+3)
    (tr : (minpoly ℤ (A.coeff t)).coeff (k+2)=0)
    (sec : (minpoly ℤ (A.coeff t)).coeff (k+1)=1) : A.coeff t<1/2 := by
  let m:=minpoly ℤ (A.coeff t)
  let P:=unitMask A
  let F:=intMask (A*B).support
  have mon : m.Monic:=minpoly.monic (factor_integral S.ma S.mb S.bits t)
  obtain ⟨pm,_,p0,_⟩:=mask_data S
  obtain ⟨D,e,d0,fb,gb⟩:=normalized_masks S
  have eq : F=mix m P (-X^t) (k+3)*D:=by simpa only [F,P,m,maskNorm,deg] using e
  let J:=(units A).erase 0
  have ends:=S.ends
  have occ : A.natDegree∈J:=mem_erase.mpr ⟨by omega,mem_units.mpr S.ma.coeff_natDegree⟩
  let a:=J.min' ⟨_,occ⟩
  have ⟨ap,au⟩:=mem_erase.mp (show a∈J from min'_mem _ _)
  have least (i) (h : i∈units A) (nz : i≠0) : a≤i:=min'_le _ i (mem_erase.mpr ⟨nz,h⟩)
  have uone:=mem_units.mp au
  have ne : a≠t:=by intro h;exact S.fraction.2 (h ▸ uone)
  by_cases late : t<a
  · apply lt_of_le_of_ne (long_first_unit S au late least).2
    simpa using Green28R18.fractional_irrational S (1/2)
  exfalso
  have early (i) (pos : 0<i) (lt : i<a) : P.coeff i=0:=by
    change (unitMask A).coeff i=0
    rw [unitMask_coeff,if_neg]
    intro one;have :=least i (mem_units.mpr one) pos.ne';omega
  have at_a : (A*B).coeff a=1:=by
    have nz:=nonzero_sum A B S.ha S.hb (uone ▸ one_ne_zero) (S.b0 ▸ one_ne_zero)
    exact (S.bits a).resolve_left (by simpa using nz)
  have nz : B.coeff (a+t)≠0:=(S.least_unit_contact au ap least).2 ▸ S.fraction.1
  have jj : 2*t+a=t+(a+t):=by omega
  have fill (i) (val : (A*B).coeff i=1) : (mix m P (-X^t) (k+3)*D).coeff i=1:=by
    rw [←eq];simp [F,mask_coeff,mem_support_iff,val]
  exact zero_trace_early_impossible (deg ▸ mon.coeff_natDegree) tr sec orient
    (Nat.pos_of_ne_zero ap) (by omega) p0 (by simpa only [coeff_zero_reverse] using pm) d0
    (by simp [P,unitMask_coeff,uone]) early (unitMask_bits _) (reverse_bitZ (unitMask_bits _)) (eq ▸ fb)
    (by simpa only [maskNorm,deg,m,P] using gb) (fill _ at_a)
    (fill _ (jj ▸ S.live (mem_support_iff.mpr nz))) (jj ▸ occupied_unit_zero S nz)

theorem single_fraction_lt_half {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t}) :
    let m:=minpoly ℤ (A.coeff t)
    m.coeff (m.natDegree-1)=0 → m.coeff (m.natDegree-2)=1 → A.coeff t<1/2 := by
  obtain ⟨U,V,j,S,c,_⟩:=normalize_single ma mb ha hb bits sole
  obtain ⟨J,K,i,H,short,v⟩:=orient_single S
  rw [←c,←v]
  let m:=minpoly ℤ (J.coeff i)
  have low : 3≤m.natDegree:=single_degree_ge_three H
  let k:=m.natDegree-3
  have deg : m.natDegree=k+3:=by dsimp [k];omega
  change m.coeff (m.natDegree-1)=0 → m.coeff (m.natDegree-2)=1 → J.coeff i<1/2
  rw [show m.natDegree-1=k+2 by omega,show m.natDegree-2=k+1 by omega]
  exact short_zero_trace_bound H short deg

end Green28R21
