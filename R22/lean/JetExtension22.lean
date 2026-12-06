import JetAgreement22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21
namespace Green28R22

theorem fourth_difference {P R D : ℤ[X]} {l i : ℕ} (same : ∀j<l,P.coeff j=R.coeff j)
    (low : i<2*l) :
    (R^4*D).coeff i-(P^4*D).coeff i=4*((R-P)*(P^3*D)).coeff i:=by
  have van (j) (lt : j<l) : (R-P).coeff j=0:=by rw [coeff_sub,same j lt,sub_self]
  obtain ⟨K,eq⟩:=X_pow_dvd_iff.mpr van
  have r : R=P+X^l*K:=by rw [←eq];ring
  let E:=K^2*(C 6*P^2+C 4*P*(X^l*K)+(X^l*K)^2)*D
  have expansion : R^4*D-P^4*D=C 4*((R-P)*(P^3*D))+X^(2*l)*E:=by
    dsimp [E];rw [r,show 2*l=l*2 by omega,pow_mul];norm_num;ring
  have v:=congrArg (fun U:ℤ[X]=>U.coeff i) expansion
  simpa only [coeff_sub,coeff_add,coeff_C_mul,coeff_X_pow_mul',if_neg (not_le_of_gt low),add_zero] using v

theorem prefix_multiply {P U V : ℤ[X]} {j : ℕ} (agree : ∀i≤j,U.coeff i=V.coeff i) :
    (P*U).coeff j=(P*V).coeff j:=by
  have q:=first_mul (U-V) P j (fun i hi=>by rw [coeff_sub,agree i hi.le,sub_self])
  rw [coeff_sub,agree j le_rfl,sub_self,zero_mul,mul_comm, mul_sub,coeff_sub] at q
  exact sub_eq_zero.mp q

theorem Side.weighted_jet {A B : Poly} {t s a} {m P D : ℤ[X]} (H : Side A B t s 0 m P D)
    (at' : a<t) (far : 2*t+a<s) (tr : m.coeff 3= -1) (sec : m.coeff 2=1) {j} (limit : j≤3*t+a) :
    (P*residual m P D t s).coeff j=shifted (P*jet P D t) t j+
      (-m.coeff 1-1)*shifted (P^2*D) (3*t) j-4*((P.reverse-P)*(P^4*D)).coeff j := by
  let I:=residual m P D t s
  let U:=jet P D t
  let c:= -m.coeff 1-1
  let delta:=P.reverse-P
  let V:=X^t*U+C c*(X^(3*t)*(P*D))-C 4*(delta*(P^3*D))
  have early:=H.jet_agreement (by omega) tr sec
  have matchV (i) (lt : i≤j) : I.coeff i=V.coeff i:=by
    have row:=residual_row (P:=P) (t:=t) H.top tr sec (j:=i) (by omega) (by omega : i<2*s) H.p0 H.r0 H.d0
      (fun _ z l=>(early z (by omega)).1)
    have powers:=fourth_difference (D:=D) (l:=3*t) (i:=i) (fun z l=>(early z l).1) (by omega)
    rw [powers] at row
    simpa only [I,V,coeff_sub,coeff_add,coeff_C_mul,shift_coeff,U,delta,c] using row
  have prod:=prefix_multiply (P:=P) matchV
  have form : P*V=X^t*(P*U)+C c*(X^(3*t)*(P^2*D))-C 4*(delta*(P^4*D)):=by dsimp [V];ring
  rw [form,coeff_sub,coeff_add,coeff_C_mul,coeff_C_mul,shift_coeff,shift_coeff] at prod
  exact prod

end Green28R22
