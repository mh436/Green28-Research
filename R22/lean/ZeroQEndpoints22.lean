import ZeroQSigns22

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R17 Green28R21
namespace Green28R22

theorem part_zero {P D : ℤ[X]} (p0 : P.coeff 0=1) (d0 : D.coeff 0=1) (n : ℕ) :
    (P^n*D).coeff 0=1:=by rw [mul_coeff_zero,zero_pow_coeff P p0,d0,one_mul]

theorem Side.front_endpoint {A B : Poly} {t s k} {m P D : ℤ[X]} (H : Side A B t s k m P D)
    (ts : t<s) (tr : m.coeff (k+3)= -1) (sec : m.coeff (k+2)=0)
    (same : ∀i≤3*t,P.coeff i=P.reverse.coeff i) :
    -m.coeff (k+1)=1-(word m P.reverse D k s).coeff (3*t)+
      shifted (firstPart P D k) s (3*t)-(firstPart P D k).coeff (2*t) := by
  have S:=H.real_factor
  have pt:=S.ends.1
  have pos2 : B.coeff (2*t)≠0:=(mem_fracs.mp (fractional_rep S (by decide : 0<2)
    (by have :=normalized_degree_ge_four S;omega) (by decide) (first_tower S 2))).1
  have filled:=H.live_entry _ pos2
  rw [←show 3*t=t+2*t by omega] at filled
  have eq:=H.zero_q_agree tr sec (by omega) (by omega) same
  rw [filled,show shifted (firstPart P D k) t (3*t)=(firstPart P D k).coeff (2*t) by
    rw [show 3*t=t+2*t by omega,shift_at],
    show shifted (thirdPart P D k) (3*s) (3*t)=0 by simp [shifted,show ¬3*s≤3*t by omega],
    show shifted (thirdPart P D k) (3*t) (3*t)=1 by simp [shifted,thirdPart,part_zero H.p0 H.d0]] at eq
  linarith only [eq]

theorem Side.back_ceiling {A B : Poly} {s t k} {m R D : ℤ[X]} (H : Side A B s t k m R D)
    (ts : t<s) (pt : 0<t) (tr : m.coeff (k+3)= -1) (sec : m.coeff (k+2)=0)
    (same : ∀i≤3*t,R.coeff i=R.reverse.coeff i) :
    -m.coeff (k+1)≤1-(firstPart R D k).coeff (2*t) := by
  let F:=word m R D k s
  let G:=word m R.reverse D k t
  let L:=firstPart R D k
  have eq:=H.zero_q_agree tr sec (by omega) (by omega) same
  rw [show shifted L t (3*t)=L.coeff (2*t) by rw [show 3*t=t+2*t by omega,shift_at],
    show shifted (thirdPart R D k) (3*s) (3*t)=0 by simp [shifted,show ¬3*s≤3*t by omega],
    show shifted (thirdPart R D k) (3*t) (3*t)=1 by simp [shifted,thirdPart,part_zero H.p0 H.d0],
    sub_zero,mul_one] at eq
  have ub : shifted L s (3*t)≤1:=by
    by_cases fit : s≤3*t
    · rw [shifted,if_pos fit];exact H.back_upper ts tr sec same _ (by omega)
    · simp [shifted,fit]
  have g : G.coeff (3*t)≤1:=(bit_bounds (H.flip _)).2
  have f : 0≤F.coeff (3*t):=(bit_bounds (H.bits _)).1
  have consumed : shifted L s (3*t)≤F.coeff (3*t):=by
    by_cases nz : shifted L s (3*t)=0
    · rwa [nz]
    · rw [show F.coeff (3*t)=1 from H.live_integer_shift tr (by omega) nz];exact ub
  change G.coeff (3*t)-F.coeff (3*t)=L.coeff (2*t)-shifted L s (3*t)+(-m.coeff (k+1)) at eq
  change -m.coeff (k+1)≤1-L.coeff (2*t)
  omega

theorem opposite_unit_hole {A B : Poly} {s j} (S : Single A B s) (pos : 0<j) (unit : A.coeff j=1) :
    B.coeff j=0:=by
  by_contra nz
  have hit:=unit_pair_unique A B S.ha S.hb S.bits j 0 0 j unit S.b0 (S.a0 ▸ one_ne_zero) nz (by omega)
  omega

theorem Side.close_back_gap {A B : Poly} {s t k} {m R D : ℤ[X]} (H : Side A B s t k m R D)
    (ts : t<s) (st : s<2*t) (recip : R=R.reverse)
    (gap : ∀j≤s-t,R.coeff j=(1:ℤ[X]).coeff j) (end_unit : A.coeff (s+t)=1)
    (tr : m.coeff (k+3)= -1) (sec : m.coeff (k+2)=0) :
    -m.coeff (k+1)≤1 := by
  let h:=s-t
  let L:=firstPart R D k
  let J:=thirdPart R D k
  let G:=word m R.reverse D k t
  have pt : 0<t:=by omega
  have hs : t+h=s:=by dsimp [h];omega
  have same (i : ℕ) : R.coeff i=R.reverse.coeff i:=congrArg (fun U:ℤ[X]=>U.coeff i) recip
  have up:=H.back_ceiling ts pt tr sec (fun i _=>same i)
  change -m.coeff (k+1)≤1-L.coeff (2*t) at up
  by_contra! c
  have neg : L.coeff (2*t)<0:=by omega
  have fill:=H.live_entry (2*t) (H.read_nonzero tr _ (by omega) (ne_of_lt neg))
  have zd : L.coeff (s+t)=0:=by
    by_contra nz
    exact H.read_nonzero tr _ (by omega) nz (opposite_unit_hole H.real_factor (by omega) end_unit)
  have pref:=equal_prefix_powers H.p0 H.d0 gap
  have je : J.coeff h=L.coeff h:=(pref h _ le_rfl).trans (pref h _ le_rfl).symm
  have jnon : 0≤J.coeff h:=by
    obtain ⟨eq,_⟩:=H.low h (by omega)
    rw [je]
    have p:=H.real_factor.hb h;rw [eq] at p;exact_mod_cast p
  have eq:=H.zero_q_agree tr sec (j:=s+2*t) (by omega) (by omega) (fun i _=>same i)
  rw [fill,show shifted L t (s+2*t)=0 by simpa [shifted,show t≤s+2*t by omega,show s+2*t-t=s+t by omega] using zd,
    shift_at,show shifted J (3*t) (s+2*t)=J.coeff h by
      simp [shifted,show 3*t≤s+2*t by omega,show s+2*t-3*t=h by omega],
    show shifted J (3*s) (s+2*t)=0 by simp [shifted,show ¬3*s≤s+2*t by omega],sub_zero] at eq
  have fb : G.coeff (s+2*t)≤1:=(bit_bounds (H.flip _)).2
  have non:=mul_nonneg (show 0≤ -m.coeff (k+1) by omega) jnon
  change G.coeff (s+2*t)-1=0-L.coeff (2*t)+(-m.coeff (k+1))*J.coeff h at eq
  omega

end Green28R22
