import ActualThird22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21
namespace Green28R22

theorem least_positive_unit {A B : Poly} {t : ℕ} (S : Single A B t) :
    ∃ a, a∈units A ∧ a≠0 ∧ ∀i∈units A,i≠0 → a≤i := by
  let J:=(units A).erase 0
  have ends:=S.ends
  have occ : A.natDegree∈J:=mem_erase.mpr ⟨by omega,mem_units.mpr S.ma.coeff_natDegree⟩
  let a:=J.min' ⟨_,occ⟩
  obtain ⟨ap,au⟩:=mem_erase.mp (show a∈J from min'_mem _ _)
  exact ⟨a,au,ap,fun i hi nz=>min'_le _ i (mem_erase.mpr ⟨nz,hi⟩)⟩

theorem mask_prefix_one {A : Poly} {a t : ℕ} (a0 : A.coeff 0=1)
    (least : ∀i∈units A,i≠0 → a≤i) (late : t<a) (i) (it : i≤t) :
    (unitMask A).coeff i=(1:ℤ[X]).coeff i := by
  by_cases iz : i=0
  · subst i;simp [unitMask_coeff,a0]
  · have h : A.coeff i≠1:=fun one=> (show ¬a≤i by omega) (least i (mem_units.mpr one) iz)
    simp [unitMask_coeff,h,coeff_one,iz,Ne.symm iz]

theorem zero_trace_late {A B : Poly} {t k a : ℕ} {D : ℤ[X]} (S : Single A B t)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (H : ThirdData (minpoly ℤ (A.coeff t)) (unitMask A) D k t (A.natDegree-t))
    (e : intMask (A*B).support=mix (minpoly ℤ (A.coeff t)) (unitMask A) (-X^t) (k+4)*D)
    (tr : (minpoly ℤ (A.coeff t)).coeff (k+3)=0) (sec : (minpoly ℤ (A.coeff t)).coeff (k+2)=1) :
    t<a := by
  let m:=minpoly ℤ (A.coeff t)
  let P:=unitMask A
  have uone:=mem_units.mp au
  have ne : a≠t:=by intro h;exact S.fraction.2 (h ▸ uone)
  by_contra! le
  have early (i) (pos : 0<i) (lt : i<a) : P.coeff i=0:=by
    change (unitMask A).coeff i=0
    rw [unitMask_coeff,if_neg]
    intro one;have :=least i (mem_units.mpr one) pos.ne';omega
  have at_a : (A*B).coeff a=1:=by
    have nz:=nonzero_sum A B S.ha S.hb (uone ▸ one_ne_zero) (S.b0 ▸ one_ne_zero)
    exact (S.bits a).resolve_left (by simpa using nz)
  have nz : B.coeff (a+t)≠0:=(S.least_unit_contact au ap least).2 ▸ S.fraction.1
  have jj : 2*t+a=t+(a+t):=by omega
  have fill (i) (val : (A*B).coeff i=1) : (mix m P (-X^t) (k+4)*D).coeff i=1:=by
    rw [←e];simp [mask_coeff,mem_support_iff,val]
  exact zero_trace_early_impossible (k:=k+1) H.mon tr sec H.short (Nat.pos_of_ne_zero ap)
    (by omega) H.p0 H.r0 H.d0 (by simp [P,unitMask_coeff,uone]) early H.mask (reverse_bitZ H.mask)
    H.forward H.reflected (fill _ at_a)
    (fill _ (jj ▸ S.live (mem_support_iff.mpr nz))) (jj ▸ occupied_unit_zero S nz)

theorem equal_prefix_powers {P D : ℤ[X]} {t : ℕ} (p0 : P.coeff 0=1) (d0 : D.coeff 0=1)
    (gap : ∀j≤t,P.coeff j=(1:ℤ[X]).coeff j) (i n : ℕ) (le : i≤t) :
    (P^n*D).coeff i=D.coeff i := by
  have z:=power_gap P 1 D i n p0 (by simp) d0 (fun j hj=>gap j (hj.le.trans le))
  rw [gap i le,sub_self,mul_zero,one_pow,one_mul] at z
  exact sub_eq_zero.mp z

/-- All-degree constraints on the third elementary symmetric coefficient at trace zero. -/
theorem short_zero_third {A B : Poly} {t k : ℕ} (S : Single A B t)
    (orient : t<A.natDegree-t) (deg : (minpoly ℤ (A.coeff t)).natDegree=k+4)
    (tr : (minpoly ℤ (A.coeff t)).coeff (k+3)=0) :
    let m:=minpoly ℤ (A.coeff t)
    (m.coeff (k+2)=0 → IsBit (-m.coeff (k+1))) ∧
    (m.coeff (k+2)=1 → -1≤ -m.coeff (k+1) ∧ -m.coeff (k+1)≤1) := by
  let m:=minpoly ℤ (A.coeff t)
  let P:=unitMask A
  let s:=A.natDegree-t
  obtain ⟨D,H,e⟩:=actual_third_data S orient deg
  have pt : 0<t:=S.ends.1
  have gb:=H.reflected (3*t)
  constructor
  · intro sec
    have off (v j : ℕ) : offsets m P D k v j=0:=by simp [offsets,m,tr,sec]
    have eq:=H.endpoint (fun j _=>by change -2≤offsets m P D k t j-offsets m P D k s j ∧ offsets m P D k t j-offsets m P D k s j≤2;rw [off,off];decide)
    change 1-_= -m.coeff (k+1)+offsets m P D k t (3*t)-offsets m P D k s (3*t) at eq
    rw [off,off] at eq
    change IsBit (-m.coeff (k+1))
    rcases gb with h|h <;> rw [h] at eq <;> unfold IsBit <;> omega
  · intro sec
    obtain ⟨a,au,ap,least⟩:=least_positive_unit S
    have late:=zero_trace_late S au ap least H e tr sec
    have poweq:=equal_prefix_powers H.p0 H.d0 (mask_prefix_one S.a0 least late)
    obtain ⟨_,_,_,ae⟩:=mask_data S
    have be : A*B=asReal (mix m P (-X^t) (k+4)*D):=by rw [←e];exact (binary_lift S.bits).symm
    obtain ⟨lo,mt,_⟩:=actual_low (k:=k+1) S H.mon H.p0 H.d0 ae be
    have cap (i) (lt : i<t) : IsBit ((P^(k+2)*D).coeff i):=by
      obtain ⟨h,v⟩:=lo i lt
      rw [poweq _ _ lt.le] at h ⊢
      rw [h] at v
      change D.coeff i=0 ∨ D.coeff i=1
      exact_mod_cast v
    have off (v j : ℕ) : offsets m P D k v j=shifted (P^(k+2)*D) (2*v) j:=by simp [offsets,m,tr,sec]
    have ub (v j) (l : j<2*v+t) : IsBit (offsets m P D k v j):=by
      rw [off];apply shifted_bit;intro fit;apply cap;omega
    have eq:=H.endpoint (fun j lt=>by
      have l:=bit_bounds (ub t j (by omega))
      have r:=bit_bounds (ub s j (by omega))
      change -2≤offsets m P D k t j-offsets m P D k s j ∧ offsets m P D k t j-offsets m P D k s j≤2
      omega)
    have mt' : (P^(k+2)*D).coeff t=1:=by
      rw [poweq _ _ le_rfl] at mt ⊢
      rw [tr] at mt;omega
    have eo : offsets m P D k t (3*t)=1:=by
      rw [off];simp [shifted,show 2*t≤3*t by omega,show 3*t-2*t=t by omega,mt']
    have rev:=bit_bounds (ub s (3*t) (by omega))
    change 1-_= -m.coeff (k+1)+offsets m P D k t (3*t)-offsets m P D k s (3*t) at eq
    rw [eo] at eq
    change -1≤ -m.coeff (k+1) ∧ -m.coeff (k+1)≤1
    rcases gb with h|h <;> rw [h] at eq <;> omega

end Green28R22
