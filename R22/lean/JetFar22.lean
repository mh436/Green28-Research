import JetExtension22

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R17 Green28R21
namespace Green28R22

theorem Side.first_square {A B : Poly} {t s a} {m P D : ℤ[X]} (H : Side A B t s 0 m P D)
    (at' : a<t) (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (tr : m.coeff 3= -1) (sec : m.coeff 2=1) : (P^2*D).coeff a= -1 := by
  have S:=H.real_factor
  have oa:=mem_units.mp au
  have f1 : (word m P D 0 t).coeff a=1:=by
    have h:=nonzero_sum A B S.ha S.hb (oa ▸ one_ne_zero) (S.b0 ▸ one_ne_zero)
    have one:=(S.bits a).resolve_left (by simpa using h)
    have eq:=H.real_coeff a;rw [one] at eq;exact_mod_cast eq.symm
  have gap (i) (lt : i<a) : P.coeff i=(1:ℤ[X]).coeff i:=by rw [H.mask];exact mask_prefix_one S.a0 least lt i le_rfl
  have pa : P.coeff a=1:=by rw [H.mask];simp [unitMask_coeff,oa]
  have d (n : ℕ) : (P^n*D).coeff a-D.coeff a=n:=by
    simpa [pa,coeff_one,ap,Ne.symm ap] using power_gap P 1 D a n H.p0 (by simp) H.d0 gap
  have base:=jet_base (P:=P) (D:=D) H.top tr sec (j:=a) (by omega : a<4*t)
  rw [f1] at base
  simp [shifted,not_le_of_gt at',show ¬3*t≤a by omega] at base
  have d2:=d 2
  have d4:=d 4
  norm_num at d2 d4
  linarith only [base,d2,d4]

theorem Side.no_negative_count {A B : Poly} {t s a} {m P D : ℤ[X]} (H : Side A B t s 0 m P D)
    (at' : a<t) (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (same : ∀i≤3*t,P.coeff i=P.reverse.coeff i) :
    0≤((P.reverse-P)*(P^4*D)).coeff (3*t+a) := by
  have S:=H.real_factor
  have nz : B.coeff (2*t+a)≠0:=(mem_fracs.mp (fractional_rep S (by decide : 0<2)
    (by have :=normalized_degree_ge_four S;omega) (by decide) (second_tower S au ap least 2))).1
  have masks : bitZ P:=H.mask ▸ unitMask_bits A
  rw [coeff_mul]
  apply sum_nonneg
  rintro ⟨p,r⟩ h
  have sum:=mem_antidiagonal.mp h
  change 0≤(P.reverse-P).coeff p*(P^4*D).coeff r
  rw [coeff_sub]
  by_cases early : p≤3*t
  · rw [same p early,sub_self,zero_mul]
  · have lt : r<a:=by change p+r=3*t+a at sum;omega
    have pref (j) (lj : j≤r) : P.coeff j=(1:ℤ[X]).coeff j:=by rw [H.mask];exact mask_prefix_one S.a0 least lt j lj
    have one:=equal_prefix_powers H.p0 H.d0 pref
    have e:=(H.low r (lt.trans at')).1
    change B.coeff r=((P^3*D).coeff r:ℝ) at e
    rw [one r 3 le_rfl,←one r 4 le_rfl] at e
    rcases low_bit S (lt.trans at') with z|z
    · have b : (P^4*D).coeff r=0:=by exact_mod_cast e.symm.trans z
      rw [b,mul_zero]
    · have b : (P^4*D).coeff r=1:=by exact_mod_cast e.symm.trans z
      rw [b,mul_one]
      have pz : P.coeff p=0:=by
        rcases masks p with o|o
        · exact o
        · rw [H.mask,unitMask_coeff] at o
          have actual : A.coeff p=1:=by by_contra no;simp [no] at o
          have hit:=unit_pair_unique A B S.ha S.hb S.bits p r t (2*t+a) actual z S.fraction.1 nz
            (by change p+r=3*t+a at sum;omega)
          omega
      rw [pz,sub_zero];exact (bit_bounds (reverse_bitZ masks p)).1

theorem Side.far_bounds {A B : Poly} {t s a} {m P D : ℤ[X]} (H : Side A B t s 0 m P D)
    (at' : a<t) (far : 2*t+a<s) (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (tr : m.coeff 3= -1) (sec : m.coeff 2=1) (endp : P.coeff (3*t)=P.reverse.coeff (3*t)) :
    0≤ -m.coeff 1 ∧ -m.coeff 1≤2:=by
  let S:=H.real_factor
  let I:=residual m P D t s
  let U:=jet P D t
  let V:=(P.reverse-P)*(P^4*D)
  let F:=word m P D 0 t
  let c:= -m.coeff 1
  have early:=H.jet_agreement (by omega) tr sec
  have pair (i) (l : i≤3*t) : P.coeff i=P.reverse.coeff i:=by
    rcases lt_or_eq_of_le l with lt|eq
    · exact (early i lt).1
    · exact eq ▸ endp
  have pos1 :=(mem_fracs.mp S.first_weight.1).1
  have pos2 : B.coeff (2*t)≠0:=(mem_fracs.mp (fractional_rep S (by decide : 0<2)
    (by have :=normalized_degree_ge_four S;omega) (by decide) (first_tower S 2))).1
  have nz : B.coeff (2*t+a)≠0:=(mem_fracs.mp (fractional_rep S (by decide : 0<2)
    (by have :=normalized_degree_ge_four S;omega) (by decide) (second_tower S au ap least 2))).1
  have copy:=(S.least_unit_contact au ap least).2
  have fill2 : F.coeff (2*t)=1:=by rw [two_mul];exact H.live_entry _ pos1
  have fill3 : F.coeff (3*t)=1:=by rw [show 3*t=t+2*t by omega];exact H.live_entry _ pos2
  have fillA : F.coeff (2*t+a)=1:=by rw [show 2*t+a=t+(a+t) by omega];exact H.live_entry _ (copy ▸ S.fraction.1)
  have fillB : F.coeff (3*t+a)=1:=by rw [show 3*t+a=t+(2*t+a) by omega];exact H.live_entry _ nz
  have is3 : 0≤I.coeff (3*t):=(H.residual_range (j:=3*t) (by omega)).2 fill3
  have isA : 0≤I.coeff (3*t+a):=(H.residual_range (j:=3*t+a) (by omega)).2 fillB
  have non (j) (le : j≤3*t+a) (ij : 0≤I.coeff j) : 0≤(P*I).coeff j:=by
    have eq:=mask_mul_row S.a0 I j
    rw [←H.mask] at eq
    rw [eq];apply add_nonneg ij
    apply sum_nonneg;intro p hp
    obtain ⟨pn,un⟩:=mem_erase.mp hp
    have la:=least p un pn
    apply shifted_nonneg_if;intro fit
    rcases lt_or_eq_of_le (show j-p≤3*t by omega) with lt|eq
    · exact (early _ lt).2
    · rwa [eq]
  have v0 : V.coeff (3*t)=0:=by
    rw [show V=(P.reverse-P)*(P^4*D) from rfl,
      first_mul _ _ _ (fun i hi=>by rw [coeff_sub,pair i hi.le,sub_self]),
      coeff_sub,endp,sub_self,zero_mul]
  have vA : 0≤V.coeff (3*t+a):=H.no_negative_count at' au ap least pair
  have small : (P^2*D).coeff a= -1:=H.first_square at' au ap least tr sec
  have p0:=part_zero H.p0 H.d0 2
  have read (j) (lt : j<3*t) : (P*U).coeff j=F.coeff j:=jet_product H.top tr sec lt
  have row0:=H.weighted_jet at' far tr sec (j:=3*t) (by omega)
  have rowA:=H.weighted_jet at' far tr sec (j:=3*t+a) le_rfl
  change (P*I).coeff (3*t)=shifted (P*U) t (3*t)+(c-1)*shifted (P^2*D) (3*t) (3*t)-4*V.coeff (3*t) at row0
  change (P*I).coeff (3*t+a)=shifted (P*U) t (3*t+a)+(c-1)*shifted (P^2*D) (3*t) (3*t+a)-4*V.coeff (3*t+a) at rowA
  rw [show shifted (P*U) t (3*t)=(P*U).coeff (2*t) by rw [show 3*t=t+2*t by omega,shift_at],
    read _ (by omega),fill2,show shifted (P^2*D) (3*t) (3*t)=(P^2*D).coeff 0 by simp [shifted],p0,v0] at row0
  rw [show shifted (P*U) t (3*t+a)=(P*U).coeff (2*t+a) by rw [show 3*t+a=t+(2*t+a) by omega,shift_at],
    read _ (by omega),fillA,shift_at,small] at rowA
  change 0≤c ∧ c≤2
  have low:=non _ (by omega) is3
  have high:=non _ le_rfl isA
  constructor <;> linarith only [row0,rowA,low,high,vA]

end Green28R22
