import FourthInverse26

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26.Reads
variable {A B:Poly} {t a:ℕ} (H:Reads A B t a)

/-- The two real inverse reads with no new unit between 2a and 2a+e, where t=3a+e. -/
theorem inverse_pair {e:ℕ} (place:t=3*a+e) (small:e<a)
    (gap:∀p∈units A,2*a<p → 2*a+e<p) :
    let z:ℝ:=((unitMask A).coeff (2*a):ℤ)
    let E:=B.coeff (a+e)+(2*z-1)*B.coeff e
    H.U 1 (t:ℤ)=1-A.coeff t+E ∧ H.U 1 ((t:ℤ)+a)=2*A.coeff t-1-E :=by
  let z:ℤ:=(unitMask A).coeff (2*a)
  obtain ⟨R,shape⟩:=mask_tail_gap H gap
  let L:=C z+X^(e+1)*R
  change unitMask A-1=X^a+X^(2*a)*L at shape
  have bit:IsBit z:=unitMask_bits A (2*a)
  obtain ⟨elo,ehi⟩:=tail_coefficients (L:=L) rfl bit B
  have zread:tailRead A B ((t:ℤ)-a)=B.coeff (a+e)+(z:ℝ)*B.coeff e:=by
    have form:asReal (unitMask A-1)*B=X^a*B+X^(2*a)*(asReal L*B):=by rw [shape];simp [asReal];ring
    rw [←tail_as_polynomial H.S,form,atZ_add,atZ_shift,atZ_shift,
      show (t:ℤ)-a-a=((a+e:ℕ):ℤ) by omega,atZ_nat,
      show (t:ℤ)-a-((2*a:ℕ):ℤ)=e by omega,elo]
  obtain ⟨bt,ba,zt,bta,za⟩:=H.initial_values
  have first:=H.small4 (i:=(t:ℤ)) (by omega)
  rw [bt,zt,zread,show (t:ℤ)-2*a=((a+e:ℕ):ℤ) by omega,atZ_nat,
    show (t:ℤ)-3*a=e by omega,atZ_nat] at first
  have next:=four_band_inverse H.S H.inv shape (i:=(t:ℤ)+a) (by omega) (by omega)
  change atZ (asReal H.I*B) _=_ at next
  rw [ba,za,add_sub_cancel_right,zt,show (t:ℤ)+a-2*a=t-a by ring,bta,
    show (t:ℤ)+a-3*a=((a+e:ℕ):ℤ) by omega,atZ_nat,
    show (t:ℤ)+a-4*a=e by omega,ehi] at next
  dsimp only
  change H.U 1 (t:ℤ)=1-A.coeff t+(B.coeff (a+e)+(2*(z:ℝ)-1)*B.coeff e) ∧ _
  refine ⟨by linarith only [first],?_⟩
  simp only [U,pow_one]
  change _=2*A.coeff t-1-(B.coeff (a+e)+(2*(z:ℝ)-1)*B.coeff e)
  linarith only [next]

theorem quotient_options {E:ℝ}
    (first:H.U 1 (t:ℤ)=1-A.coeff t+E) (second:H.U 1 ((t:ℤ)+a)=2*A.coeff t-1-E)
    (size:E= -1 ∨ 0≤E ∧ E≤1) :
    (E= -1 ∧ H.Q 1 (2*(t:ℤ))=0 ∧ H.Q 1 (2*(t:ℤ)+a)=1) ∨
      (0≤E ∧ H.Q 1 (2*(t:ℤ))=1 ∧ H.Q 1 (2*(t:ℤ)+a)=0) :=by
  have ap:=H.ap
  have dep:=H.deep
  obtain ⟨bt,ba,_,_,_⟩:=H.initial_values
  have f:=H.first (i:=2*(t:ℤ)) (by omega)
  rw [show 2*(t:ℤ)-t=t by ring,first] at f
  have g:=H.first (i:=2*(t:ℤ)+a) (by omega)
  rw [show 2*(t:ℤ)+a-t=t+a by ring,second] at g
  have cap:=(mass_bounds H.S (2*(t:ℤ))).2
  rw [show 2*(t:ℤ)-t=t by ring,bt] at cap
  have nn:=(mass_bounds H.S (2*(t:ℤ))).1
  have all:=(mass_bounds H.S (2*(t:ℤ)+a)).2
  rw [show 2*(t:ℤ)+a-t=t+a by ring,ba] at all
  have pair:=tail_slot H.S H.au H.ap.ne' (2*(t:ℤ)+a)
  rw [add_sub_cancel_right] at pair
  have u0:=H.S.positive
  have u1:=H.S.below
  have nn2:=zread_nonneg H.S.hb (2*(t:ℤ))
  have nn3:=zread_nonneg H.S.hb (2*(t:ℤ)+a)
  rcases size with m|⟨lo,hi⟩
  · rw [m] at f g
    have p:(-1:ℝ)<H.Q 1 (2*(t:ℤ)):=by nlinarith only [f,nn2,mul_lt_mul_of_pos_right u1 u0,u1]
    have q:(H.Q 1 (2*(t:ℤ)):ℝ)<1:=by nlinarith only [f,zread_cap H.S (2*(t:ℤ)),sq_pos_of_pos u0]
    have p':(-1:ℤ)<H.Q 1 (2*(t:ℤ)):=by exact_mod_cast p
    have q':H.Q 1 (2*(t:ℤ))<1:=by exact_mod_cast q
    have zero:H.Q 1 (2*(t:ℤ))=0:=by omega
    rw [zero,Int.cast_zero] at f
    have low:(0:ℝ)<H.Q 1 (2*(t:ℤ)+a):=by nlinarith only [g,nn3,sq_pos_of_pos u0]
    have high:(H.Q 1 (2*(t:ℤ)+a):ℝ)≤1:=by nlinarith only [g,f,all,pair]
    have low':0<H.Q 1 (2*(t:ℤ)+a):=by exact_mod_cast low
    have high':H.Q 1 (2*(t:ℤ)+a)≤1:=by exact_mod_cast high
    exact Or.inl ⟨m,zero,by omega⟩
  · have low:(0:ℝ)<H.Q 1 (2*(t:ℤ)):=by
      linarith only [f,nn2,mul_pos u0 (show 0<1-A.coeff t+E by linarith only [u1,lo])]
    have high:(H.Q 1 (2*(t:ℤ)):ℝ)<2:=by nlinarith only [f,cap,nn,u1,mul_le_mul_of_nonneg_left hi u0.le]
    have low':0<H.Q 1 (2*(t:ℤ)):=by exact_mod_cast low
    have high':H.Q 1 (2*(t:ℤ))<2:=by exact_mod_cast high
    have one:H.Q 1 (2*(t:ℤ))=1:=by omega
    rw [one,Int.cast_one] at f
    have p:(-1:ℝ)<H.Q 1 (2*(t:ℤ)+a):=by
      nlinarith only [g,nn3,mul_le_mul_of_nonneg_left hi u0.le,sq_nonneg (2*A.coeff t-1)]
    have q:(H.Q 1 (2*(t:ℤ)+a):ℝ)≤0:=by nlinarith only [g,f,all,pair]
    have p':(-1:ℤ)<H.Q 1 (2*(t:ℤ)+a):=by exact_mod_cast p
    have q':H.Q 1 (2*(t:ℤ)+a)≤0:=by exact_mod_cast q
    exact Or.inr ⟨lo,one,by omega⟩

end Green28R26.Reads
