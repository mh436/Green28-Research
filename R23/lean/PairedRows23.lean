import UnitShift23

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R23

/-- Both reflected slots are retained, even if the quadratic slot reads index zero. -/
def corrected (m P D : ℤ[X]) (t s : ℕ) : ℤ[X] :=
  word m P D 0 t + X^s*(P^3*D) + X^(2*s)*(P^2*D) - word m P.reverse D 0 s

theorem corrected_row {m P D : ℤ[X]} {t s j : ℕ} (top : m.coeff 4=1)
    (tr : m.coeff 3= -1) (sec : m.coeff 2=1) (pal : P=P.reverse)
    (front : j<4*t) (back : j<3*s) :
    (corrected m P D t s).coeff j = shifted (jet P D t) t j+
      (-m.coeff 1-1)*shifted (P*D) (3*t) j := by
  have f:=jet_base (P:=P) (D:=D) top tr sec front
  have g:=third_row m P D 0 s j top (by omega)
  rw [tr,sec,neg_neg,one_mul,one_mul,pow_one,
    show shifted (P*D) (3*s) j=0 by simp [shifted,not_le_of_gt back],mul_zero,add_zero] at g
  simp only [corrected,←pal,coeff_sub,coeff_add,shift_coeff]
  change _+_+_-(word m P D 0 s).coeff j=_
  linarith only [f,g]

theorem corrected_product {m P D : ℤ[X]} {t s j : ℕ} (top : m.coeff 4=1)
    (tr : m.coeff 3= -1) (sec : m.coeff 2=1) (pal : P=P.reverse)
    (front : j<4*t) (back : j<3*s) :
    (P*corrected m P D t s).coeff j = shifted (P*jet P D t) t j+
      (-m.coeff 1-1)*shifted (P^2*D) (3*t) j := by
  let V:=X^t*jet P D t+C (-m.coeff 1-1)*(X^(3*t)*(P*D))
  have eq (i) (le : i≤j) : (corrected m P D t s).coeff i=V.coeff i:=by
    simpa only [V,coeff_add,coeff_C_mul,shift_coeff] using
      (corrected_row (D:=D) top tr sec pal (by omega : i<4*t) (by omega : i<3*s))
  have product:=prefix_multiply (P:=P) eq
  have form : P*V=X^t*(P*jet P D t)+C (-m.coeff 1-1)*(X^(3*t)*(P^2*D)):=by dsimp [V];ring
  simpa only [form,coeff_add,coeff_C_mul,shift_coeff] using product

theorem paired_bounds {A B : Poly} {t s a : ℕ} {m P D : ℤ[X]} (H : Side A B t s 0 m P D)
    (at' : a<t) (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (tr : m.coeff 3= -1) (sec : m.coeff 2=1) (pal : P=P.reverse) (endp : 3*t+a<3*s)
    (nonneg : ∀j≤3*t+a,0≤shifted (P^3*D) s j+shifted (P^2*D) (2*s) j) :
    0≤ -m.coeff 1 ∧ -m.coeff 1≤2 := by
  let I:=corrected m P D t s
  let F:=word m P D 0 t
  let U:=jet P D t
  have S:=H.real_factor
  have pos1:=(mem_fracs.mp S.first_weight.1).1
  have pos2 : B.coeff (2*t)≠0:=(mem_fracs.mp (fractional_rep S (by decide : 0<2)
    (by have :=normalized_degree_ge_four S;omega) (by decide) (first_tower S 2))).1
  have nza : B.coeff (2*t+a)≠0:=(mem_fracs.mp (fractional_rep S (by decide : 0<2)
    (by have :=normalized_degree_ge_four S;omega) (by decide) (second_tower S au ap least 2))).1
  have copy:=(S.least_unit_contact au ap least).2
  have fill2 : F.coeff (2*t)=1:=by rw [two_mul];exact H.live_entry _ pos1
  have fill3 : F.coeff (3*t)=1:=by rw [show 3*t=t+2*t by omega];exact H.live_entry _ pos2
  have fillA : F.coeff (2*t+a)=1:=by rw [show 2*t+a=t+(a+t) by omega];exact H.live_entry _ (copy ▸ S.fraction.1)
  have fillB : F.coeff (3*t+a)=1:=by rw [show 3*t+a=t+(2*t+a) by omega];exact H.live_entry _ nza
  have filled (j) (le : j≤3*t+a) (one : F.coeff j=1) : 0≤I.coeff j:=by
    have g:=(bit_bounds (H.flip j)).2
    have sum:=nonneg j le
    change (word m P D 0 t).coeff j=1 at one
    simp only [I,corrected,coeff_sub,coeff_add,shift_coeff,one]
    omega
  have early (j) (lt : j<3*t) : 0≤I.coeff j:=by
    by_cases z : shifted U t j=0
    · have e:=corrected_row (D:=D) H.top tr sec pal (by omega : j<4*t) (by omega : j<3*s)
      change I.coeff j=shifted U t j+_ at e
      rw [z,show shifted (P*D) (3*t) j=0 by simp [shifted,not_le_of_gt lt],mul_zero,add_zero] at e
      omega
    · exact filled j (by omega) (H.shift_jet_live tr lt z).1
  have weighted (j) (le : j≤3*t+a) (ij : 0≤I.coeff j) : 0≤(P*I).coeff j:=by
    have e:=mask_mul_row S.a0 I j
    rw [←H.mask] at e
    rw [e];apply add_nonneg ij
    apply sum_nonneg;intro p hp
    obtain ⟨pn,pu⟩:=mem_erase.mp hp
    have low:=least p pu pn
    apply shifted_nonneg_if;intro fit
    rcases lt_or_eq_of_le (show j-p≤3*t by omega) with lt|eq
    · exact early _ lt
    · rw [eq];exact filled _ (by omega) fill3
  have read (j) (lt : j<3*t) : (P*U).coeff j=F.coeff j:=jet_product H.top tr sec lt
  have first:=corrected_product (D:=D) H.top tr sec pal (by omega : 3*t<4*t) (by omega : 3*t<3*s)
  have last:=corrected_product (D:=D) H.top tr sec pal (by omega : 3*t+a<4*t) endp
  change (P*I).coeff (3*t)=shifted (P*U) t (3*t)+_ at first
  change (P*I).coeff (3*t+a)=shifted (P*U) t (3*t+a)+_ at last
  rw [show shifted (P*U) t (3*t)=(P*U).coeff (2*t) by rw [show 3*t=t+2*t by omega,shift_at],
    read _ (by omega),fill2,show shifted (P^2*D) (3*t) (3*t)=(P^2*D).coeff 0 by simp [shifted],
    part_zero H.p0 H.d0 2] at first
  rw [show shifted (P*U) t (3*t+a)=(P*U).coeff (2*t+a) by rw [show 3*t+a=t+(2*t+a) by omega,shift_at],
    read _ (by omega),fillA,shift_at,H.first_square at' au ap least tr sec] at last
  have lb:=weighted _ (by omega) (filled _ (by omega) fill3)
  have ub:=weighted _ le_rfl (filled _ le_rfl fillB)
  constructor <;> linarith only [first,last,lb,ub]

end Green28R23
