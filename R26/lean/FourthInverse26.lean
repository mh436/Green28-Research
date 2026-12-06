import ActualEnds26

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26

theorem four_band_inverse {A B:Poly} {r a N:ℕ} {I L:ℤ[X]} (S:Single A B r)
    (v:InverseAt (unitMask A) I N) (band:unitMask A-1=X^a+X^(2*a)*L)
    {i:ℤ} (fit:i<N) (low:i<5*(a:ℤ)) :
    atZ (asReal I*B) i=atZ B i-tailRead A B i+2*tailRead A B (i-a)-atZ B (i-2*a)-
      atZ B (i-3*a)+atZ (asReal (1-3*L+L^2)*B) (i-4*a) :=by
  let P:=unitMask A
  let Z:=P-1
  let x:ℤ[X]:=X^a
  let J:ℤ[X]:=1-3*L+L^2
  let T:=1-Z+2*x*Z-x^2-x^3+x^4*J
  have powers (k:ℕ):x^k=X^(k*a):=by dsimp [x];rw [←pow_mul,Nat.mul_comm]
  have rel:Z=x+x^2*L:=by rw [powers];exact band
  have form:P=1+(x+x^2*L):=by rw [←rel];dsimp [Z];ring
  have inv:InverseAt P T (5*a):=by
    refine ⟨(-1+2*L)*L+(1+x*L)*J,?_⟩
    dsimp only [T];rw [←powers,rel,form];dsimp [J];ring
  have eq:asReal T*B=B-asReal Z*B+C (2:ℝ)*(X^a*(asReal Z*B))-X^(2*a)*B-X^(3*a)*B+X^(4*a)*(asReal J*B):=by
    dsimp only [T];rw [powers,powers,powers];dsimp [x];simp [asReal];rw [show C (2:ℝ)=(2:Poly) by exact map_ofNat _ _];ring
  rw [inverse_agree v inv B fit (by exact_mod_cast low),eq,atZ_add,atZ_sub,atZ_sub,atZ_add,atZ_sub,
    atZ_scalar,atZ_shift,atZ_shift,atZ_shift,atZ_shift,tail_as_polynomial S,tail_as_polynomial S]
  push_cast;ring

theorem mask_tail_gap {A B:Poly} {t a e:ℕ} (H:Reads A B t a)
    (gap:∀p∈units A,2*a<p → 2*a+e<p) :
    let z:=(unitMask A).coeff (2*a)
    ∃R:ℤ[X],unitMask A-1=X^a+X^(2*a)*(C z+X^(e+1)*R) :=by
  obtain ⟨L,band⟩:=mask_second H.S H.au H.ap.ne' H.least H.pal
  let z:=(unitMask A).coeff (2*a)
  have ap:=H.ap
  have read (i:ℕ): (unitMask A).coeff (2*a+i)=L.coeff i:=by
    have q:=congrArg (fun U:ℤ[X]=>U.coeff (2*a+i)) band
    simpa only [coeff_sub,coeff_one,if_neg (show 2*a+i≠0 by omega),sub_zero,coeff_add,coeff_X_pow,
      if_neg (show 2*a+i≠a by omega),if_neg (show a≠2*a+i by omega),coeff_X_pow_mul',
      if_pos (show 2*a≤2*a+i by omega),Nat.add_sub_cancel_left,zero_add] using q
  have mul:X^(e+1)∣L-C z:=by
    apply X_pow_dvd_iff.mpr;intro i il
    rw [coeff_sub,coeff_C]
    by_cases iz:i=0
    · subst i;simp only [if_true,←read,Nat.add_zero,z,sub_self]
    rw [if_neg (by omega),sub_zero,←read,unitMask_coeff,if_neg]
    intro v
    have h:=gap _ (mem_units.mpr v) (by omega);omega
  obtain ⟨R,eq⟩:=mul
  exact ⟨R,by change unitMask A-1=X^a+X^(2*a)*(C z+X^(e+1)*R);rw [←eq];ring_nf at band ⊢;exact band⟩

theorem tail_coefficients {L R:ℤ[X]} {e:ℕ} {z:ℤ} (eq:L=C z+X^(e+1)*R) (bit:IsBit z)
    (B:Poly) : atZ (asReal L*B) (e:ℤ)=(z:ℝ)*B.coeff e ∧
      atZ (asReal (1-3*L+L^2)*B) (e:ℤ)=(1-2*(z:ℝ))*B.coeff e :=by
  have old:asReal L=C (z:ℝ)+X^(e+1)*asReal R:=by simp [eq,asReal]
  have a:asReal L*B=C (z:ℝ)*B+X^(e+1)*(asReal R*B):=by rw [old];ring
  have b:asReal (1-3*L+L^2)*B=C (1-2*(z:ℝ))*B+
      X^(e+1)*((2*C (z:ℝ)-3+X^(e+1)*asReal R)*asReal R*B):=by
    have eq':asReal (1-3*L+L^2)=1-3*asReal L+(asReal L)^2:=by simp [asReal]
    rw [eq',old];rcases bit with h|h <;> rw [h] <;> norm_num <;> ring
  have early (V:Poly):atZ (X^(e+1)*V) (e:ℤ)=0:=by rw [atZ_shift,atZ_neg _ (by omega)]
  constructor
  · rw [a,atZ_add,early,add_zero,atZ_scalar,atZ_nat]
  · rw [b,atZ_add,early,add_zero,atZ_scalar,atZ_nat]

end Green28R26
