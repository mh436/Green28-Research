import OriginalGrid26

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26

theorem step_coeff {P:ℤ[X]} {a n:ℕ} (fit:a≤n) :
    (P*stepMask a).coeff n=P.coeff n-P.coeff (n-a) :=by rw [mul_comm,step_one,shifted,if_pos fit]

theorem prefix_multiples {P:ℤ[X]} {i a:ℕ} (ap:0<a)
    (before:∀j<i,(P*stepMask a).coeff j=(1:ℤ[X]).coeff j) :
    ∀j<i,P.coeff j=if a∣j then 1 else 0 :=by
  intro j
  induction j using Nat.strong_induction_on with
  | h j ih =>
    intro low
    have e:=before j low
    by_cases early:j<a
    · rw [mul_comm,step_one,shifted,if_neg (not_le.mpr early),sub_zero] at e
      by_cases z:j=0
      · subst j;simpa using e
      have nd:¬a∣j:=fun dv=>(not_le_of_gt early) (Nat.le_of_dvd (Nat.pos_of_ne_zero z) dv)
      simpa [nd,coeff_one,z] using e
    have fit:a≤j:=by omega
    have sub:j-a<j:=by omega
    have same:a∣j-a ↔ a∣j:=by rw [Nat.dvd_iff_mod_eq_zero,Nat.dvd_iff_mod_eq_zero,Nat.mod_eq_sub_mod fit]
    rw [step_coeff fit,coeff_one,if_neg (show j≠0 by omega),sub_eq_zero] at e
    rw [e,ih _ sub (sub.trans low)]
    by_cases v:a∣j <;> simp [v,same]

/-- The first prefix discrepancy has both a missing grid unit and an observed quadratic lead. -/
theorem first_loss {A B:Poly} {r a N:ℕ} (G:Grid A B r a) (cap:N≤r)
    (no:¬InverseAt (unitMask A) (stepMask a) N) :
    ∃i<N,a<i ∧ (unitMask A).coeff (i-a)=1 ∧ (unitMask A).coeff i=0 ∧
      2≤(G.I^2*G.G).coeff i ∧
      ∀j<i,((unitMask A)*stepMask a).coeff j=(1:ℤ[X]).coeff j :=by
  classical
  let P:=unitMask A
  have bad:∃i:ℕ,i<N ∧ (P*stepMask a).coeff i≠(1:ℤ[X]).coeff i:=by
    by_contra! ok
    obtain ⟨T,e⟩:=X_pow_dvd_iff.mpr (show ∀i<N,(P*stepMask a-1).coeff i=0 by intro i lo;rw [coeff_sub,ok i lo,sub_self])
    apply no;refine ⟨T,?_⟩;change P*stepMask a=_;rw [←e];ring
  let i:=Nat.find bad
  have hit:i<N ∧ (P*stepMask a).coeff i≠(1:ℤ[X]).coeff i:=Nat.find_spec bad
  have before (j) (lo:j<i):(P*stepMask a).coeff j=(1:ℤ[X]).coeff j:=by
    by_contra ne
    exact Nat.find_min bad lo ⟨by omega,ne⟩
  refine ⟨i,hit.1,?_⟩
  by_contra missing
  have pre:=prefix_by_missing G (N:=i+1) (by omega) (by
    intro j jlt gt past empty high
    by_cases same:j=i
    · subst j;exact missing ⟨gt,past,empty,high,before⟩
    have eq:=before j (by omega)
    rw [step_coeff gt.le,coeff_one,if_neg (show j≠0 by omega)] at eq
    change P.coeff j=0 at empty
    change P.coeff (j-a)=1 at past
    omega)
  exact hit.2 (by simpa only [one_mul] using pre.prefix 1 (show i<i+1 by omega))

theorem first_loss_polynomial {P:ℤ[X]} {a i:ℕ} (ai:a<i)
    (before:∀j<i,(P*stepMask a).coeff j=(1:ℤ[X]).coeff j)
    (prev:P.coeff (i-a)=1) (absent:P.coeff i=0) (bits:∀j,IsBit (P.coeff j)) (ap:0<a) :
    ∃L:ℤ[X],P*stepMask a=1+X^i*L ∧ L.coeff 0= -1 ∧ ∀z,0<z → z≤a → 0≤L.coeff z :=by
  obtain ⟨L,e⟩:=X_pow_dvd_iff.mpr (show ∀j<i,(P*stepMask a-1).coeff j=0 by intro j lo;rw [coeff_sub,before j lo,sub_self])
  have shape:P*stepMask a=1+X^i*L:=by rw [←e];ring
  have label (z:ℕ):L.coeff z=P.coeff (i+z)-P.coeff (i+z-a):=by
    have v:=congrArg (fun R:ℤ[X]=>R.coeff (i+z)) shape
    simpa only [step_coeff (show a≤i+z by omega),coeff_add,coeff_one,if_neg (show i+z≠0 by omega),
      coeff_X_pow_mul',if_pos (show i≤i+z by omega),Nat.add_sub_cancel_left,zero_add] using v.symm
  have pat:=prefix_multiples ap before
  have pd:a∣i-a:=by by_contra n;rw [pat _ (by omega),if_neg n] at prev;contradiction
  refine ⟨L,shape,by simp [label,prev,absent],?_⟩
  intro z pos fit
  rw [label]
  have zero:P.coeff (i+z-a)=0:=by
    rcases lt_or_eq_of_le fit with lt|rfl
    · have e:i+z-a=(i-a)+z:=by omega
      have nd:¬a∣((i-a)+z):=by
        intro div
        have dz:a∣z:=(Nat.dvd_add_right pd).mp div
        exact (not_le_of_gt lt) (Nat.le_of_dvd pos dz)
      rw [e,pat _ (by omega),if_neg nd]
    · simpa using absent
  rw [zero,sub_zero]
  exact (bit_bounds (bits _)).1

end Green28R26
