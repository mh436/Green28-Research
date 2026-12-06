import GridTable24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23
namespace Green28R24

def stepMask (a : ℕ) : ℤ[X]:=1-X^a

theorem first_departure {P I G : ℤ[X]} {i a N : ℕ} (v : InverseAt P I N)
    (p0 : P.coeff 0=1) (g0 : G.coeff 0=1) (ap : a≠0) (fit : i<N)
    (before : ∀j<i,(P*stepMask a).coeff j=(1:ℤ[X]).coeff j) (k : ℕ) :
    ((stepMask a)^k*G).coeff i-(I^k*G).coeff i=(k:ℤ)*((P*stepMask a).coeff i-(1:ℤ[X]).coeff i) := by
  have i0:=v.constant p0 (by omega)
  have y0 : (I^k*G).coeff 0=1:=by simp [mul_coeff_zero,zero_pow_coeff I i0,g0]
  have p : (P*stepMask a).coeff 0=1:=by simp [stepMask,mul_coeff_zero,p0,coeff_X_pow,ap,Ne.symm ap]
  have result:=power_gap (P*stepMask a) 1 (I^k*G) i k p (by simp) y0 before
  have adj : (P*stepMask a)^k*(I^k*G)=(P*I)^k*((stepMask a)^k*G):=by simp only [mul_pow];ring
  obtain ⟨T,shape⟩:=v
  have match':=pow_early_int shape k ((stepMask a)^k*G) (i:=(i:ℤ)) (by exact_mod_cast fit)
  simp only [atZ_nat] at match'
  simpa only [adj,match',one_pow,one_mul] using result

theorem step_one (G : ℤ[X]) (a i:ℕ) : (stepMask a*G).coeff i=G.coeff i-shifted G a i := by
  rw [stepMask,sub_mul,one_mul,coeff_sub,shift_coeff]

theorem step_two (G : ℤ[X]) (a i:ℕ) : ((stepMask a)^2*G).coeff i=G.coeff i-2*shifted G a i+shifted G (2*a) i := by
  have p : (stepMask a)^2*G=G-C 2*(X^a*G)+X^(2*a)*G:=by
    dsimp only [stepMask];rw [show 2*a=a*2 by omega,pow_mul];norm_num;ring
  simp only [p,coeff_add,coeff_sub,coeff_C_mul,shift_coeff]

theorem Grid.prefix {A B : Poly} {r a : ℕ} (H : Grid A B r a) (cap : (weightValues B).card=8) :
    InverseAt (unitMask A) (stepMask a) r := by
  let P:=unitMask A
  have ap:=H.ap
  have p0 : P.coeff 0=1:=(mask_data H.S).2.2.1
  have z0:=H.mask_coeffs.1
  obtain ⟨_,_,_,_,v,table⟩:=H.equality_data cap
  have isunit (j) (bit:P.coeff j=1) : j∈units A:=by
    change (unitMask A).coeff j=1 at bit
    rw [unitMask_coeff] at bit;split at bit
    · apply mem_units.mpr;assumption
    · contradiction
  have zero (j:ℕ) (lo:j<r) (unit:j∈units A) (pos:0<j) : H.G.coeff j=0:=by
    have w:=H.real_early lo
    rw [opposite_unit_hole H.S pos (mem_units.mp unit)] at w
    exact_mod_cast w
  have agree (i:ℕ) : i<r → (P*stepMask a).coeff i=(1:ℤ[X]).coeff i:=by
    induction i using Nat.strong_induction_on with
    | h i ih =>
      intro low
      have step : (P*stepMask a).coeff i=P.coeff i-shifted P a i:=by rw [mul_comm,step_one]
      by_cases small : i<a
      · rw [step,show P.coeff i=(1:ℤ[X]).coeff i from mask_prefix_one H.S.a0 H.least small i le_rfl]
        simp [shifted,not_le_of_gt small]
      by_cases atA : i=a
      · subst i
        rw [step,show P.coeff a=1 by simp [P,unitMask_coeff,mem_units.mp H.au]]
        simp [shifted,p0,coeff_one,ap]
      have first : a<i:=by omega
      have pos : i≠0:=by omega
      have st : (P*stepMask a).coeff i=P.coeff i-P.coeff (i-a):=by rw [step,shifted,if_pos first.le]
      have o : (1:ℤ[X]).coeff i=0:=by simp [coeff_one,pos]
      have readings (k:ℕ):=first_departure H.inv p0 z0 ap (i:=i) (by omega) (fun j lt=>ih j lt (lt.trans low)) k
      have top:=unitMask_bits A i
      have past:=unitMask_bits A (i-a)
      change IsBit (P.coeff i) at top
      change IsBit (P.coeff (i-a)) at past
      rw [st,o]
      rcases top with empty|fill <;> rcases past with gap|prev
      · omega
      · have old:=zero (i-a) (by omega) (isunit _ prev) (by omega)
        have eq:=readings 2
        rw [step_two,st,o,empty,prev,show shifted H.G a i=H.G.coeff (i-a) by simp [shifted,first.le],old] at eq
        have non (j) (lo:j<r) : 0≤H.G.coeff j:=by exact_mod_cast (show (0:ℝ)≤H.G.coeff j by rw [H.real_early lo];exact H.S.hb _)
        have last:=shifted_nonneg_if (U:=H.G) (v:=2*a) (j:=i) (fun _=>non _ (by omega))
        norm_num at eq
        have nn:=non i low
        have large : 2≤(H.I^2*H.G).coeff i:=by omega
        have rep:=H.put low (k:=2) (by decide)
        rw [show (-1:ℤ)^2=1 by decide,one_mul] at rep
        have which:=grid_square (table _ _ _ (by decide : 0<2) (by decide) (by omega) rep).1
        omega
      · have u:=isunit _ fill
        have g:=zero i low u (by omega)
        have row:=unit_three H.S (mem_units.mpr H.S.a0) H.au u (by omega) (by omega) (by omega) (i:ℤ)
        simp only [Nat.cast_zero,sub_zero,sub_self,atZ_nat,show (i:ℤ)-a=((i-a:ℕ):ℤ) by omega] at row
        rw [show atZ B 0=1 by simpa [atZ] using H.S.b0] at row
        have cp:=signed_bit_cap H.S.bits (i:ℤ)
        rw [atZ_nat] at cp
        have b : B.coeff (i-a)=0:=by linarith only [row,cp,H.S.hb i,H.S.hb (i-a)]
        have old:=H.real_early (i:=i-a) (by omega)
        rw [b] at old
        have zz : H.G.coeff (i-a)=0:=by exact_mod_cast old
        have eq:=readings 1
        rw [pow_one,step_one,st,o,fill,gap,show shifted H.G a i=H.G.coeff (i-a) by simp [shifted,first.le],g,zz] at eq
        norm_num at eq
        have coeff : (H.I^1*H.G).coeff i= -1:=by simpa only [pow_one] using (show (H.I*H.G).coeff i= -1 by omega)
        have rep:=H.put low (k:=1) (by decide)
        rw [coeff] at rep
        have nz:=(mem_fracs.mp (fractional_rep H.S (by decide) (by rw [H.dg];decide) (by decide) rep)).1
        have hole:=reciprocal_contact_hole H.S H.pal H.au ap H.least u pos (by omega)
        rw [one_mul,Nat.add_comm,hole] at nz
        contradiction
      · omega
  obtain ⟨T,e⟩:=X_pow_dvd_iff.mpr (show ∀i<r,(P*stepMask a-1).coeff i=0 by intro i lo;rw [coeff_sub,agree i lo,sub_self])
  refine ⟨T,?_⟩
  change P*stepMask a=_
  rw [←e];ring

end Green28R24
