import ThreeValues20
import GoldFour20

noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18 Green28R19
namespace Green28R20

theorem num_coeff_shift (B : Poly) (b : ℕ) (w : ℝ) :
    num (fracs (X^b*B)) (X^b*B).coeff w=num (fracs B) B.coeff w := by
  have f (i : ℕ) : (X^b*B).coeff (b+i)=B.coeff i:=by
    rw [coeff_X_pow_mul',if_pos (by omega),show b+i-b=i by omega]
  have e : sites (fracs (X^b*B)) (X^b*B).coeff w=(sites (fracs B) B.coeff w).image (b+·):=by
    ext n
    simp only [sites,mem_filter,fracs_shift,mem_image]
    constructor
    · rintro ⟨⟨j,m,rfl⟩,h⟩
      exact ⟨j,⟨m,(f j).symm.trans h⟩,rfl⟩
    · rintro ⟨j,⟨m,h⟩,rfl⟩
      exact ⟨⟨j,m,rfl⟩,(f j).trans h⟩
  unfold num
  rw [e,card_image_of_injective _ (show Function.Injective (b+·) from fun _ _ e=>Nat.add_left_cancel e)]

theorem normalized_strong {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3) :
    let u:=A.coeff t
    58≤(A*B).support.card ∧ (num (fracs B) B.coeff (u*(1-u))=2 →
      4≤num (fracs B) B.coeff u ∧ 89≤(A*B).support.card) := by
  obtain ⟨w,al,wt,all⟩:=alphabet_of_three P three
  obtain ⟨q,co⟩:=normalized_golden P three al wt all
  have F : Family.Matches (A.coeff t) w (.second 2):=⟨by decide,by norm_num;linarith only [q],co⟩
  obtain ⟨l,r⟩:=normalized_sides P three al wt all F
  change 3≤_ at l r
  have hsum:=unit_sides_sum (show t∉units A from fun h=>P.fraction.2 (mem_units.mp h))
  obtain ⟨C,cm,_,cr,_⟩:=actual_multiplicities P three al wt all
  let h : ℤ:=(units A).card
  let S : ℤ:=(A*B).support.card
  let J:=C.J 2
  obtain ⟨mass,size,lo,at55,hi⟩:=golden_counts C al q co (by omega)
  have branch (two : num (fracs B) B.coeff w=2) :
      4≤num (fracs B) B.coeff (A.coeff t) ∧ 89≤(A*B).support.card := by
    have pair : AtTwoSites B w:=two_from_count al.wp al.wb two
    have four:=normalized_r_four P three al wt all pair
    obtain ⟨x,y⟩:=normalized_pair_sides P three al wt all pair
    have :=C.units
    have hbig:=hi (by omega) (by omega)
    exact ⟨four,by exact_mod_cast hbig⟩
  have pos : 1≤J:=by
    by_contra! small
    have bad:=mul_nonpos_of_nonpos_of_nonneg (show J≤0 by omega) (show 0≤h-2 by dsimp [h];omega)
    change J*(h-2)=_ at mass
    have :=C.units;have :=C.copies_u;have:=C.copies_w
    omega
  have ex : S≠55:=by
    intro se
    obtain ⟨_,_,_,_,mw,_⟩:=at55 se
    have :=(branch (by omega)).2
    dsimp [S] at se
    omega
  change S=J*(h^2-h-1) at size
  have h6 : 6≤h:=by dsimp [h];omega
  have step (a : ℤ) (bound : a≤h) (ap : 1≤a) : a^2-a-1≤h^2-h-1:=by
    have k:=mul_nonneg (show 0≤h-a by omega) (show 0≤h+a-1 by omega)
    nlinarith only [k]
  have big : 58≤S:=by
    by_cases one : J=1
    · rw [one,one_mul] at size
      by_cases hh : h≤8
      · have k:=mul_nonneg (show 0≤8-h by omega) (show 0≤8+h-1 by omega)
        change 55≤S at lo
        exfalso
        apply ex
        nlinarith only [k,size,lo]
      · have :=step 9 (by omega) (by decide)
        omega
    · have b:=step 6 h6 (by decide)
      have k:=mul_le_mul_of_nonneg_right (show 2≤J by omega) (show 0≤h^2-h-1 by omega)
      nlinarith only [k,b,size]
  dsimp only
  rw [←co]
  dsimp [S] at big
  exact ⟨by exact_mod_cast big,branch⟩

theorem three_value_support_and_two_sites {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (sole : fracs A={t}) (three : (weightValues B).card=3) :
    let u:=A.coeff t
    58≤(A*B).support.card ∧ (num (fracs B) B.coeff (u*(1-u))=2 →
      4≤num (fracs B) B.coeff u ∧ 89≤(A*B).support.card) := by
  obtain ⟨a,b,U,V,su,sv,N⟩:=split_lowest ma mb ha hb bits
  have inj : Function.Injective (a+·):=fun _ _ e=>Nat.add_left_cancel e
  have one : (fracs A).card=1:=by rw [sole,card_singleton]
  rw [←su,fracs_shift,card_image_of_injective _ inj] at one
  obtain ⟨k,only⟩:=card_eq_one.mp one
  have et : a+k=t:=by simpa [←su,fracs_shift,only] using sole
  have ca : A.coeff t=U.coeff k:=by rw [←su,←et,coeff_X_pow_mul',if_pos (by omega),show a+k-a=k by omega]
  have prod : X^(a+b)*(U*V)=A*B:=by rw [←su,←sv,pow_add];ac_rfl
  rw [←sv,weightValues_shift] at three
  dsimp only
  rw [ca,←prod,Green28R16.card_support_shift,←sv,num_coeff_shift,num_coeff_shift]
  exact normalized_strong (show Single U V k from ⟨N,only⟩) three

theorem four_values_through_57 {A B : Poly} (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (one : (fracs A).card=1) (small : (A*B).support.card≤57) : 4≤(weightValues B).card := by
  have base:=(single_fraction_obstructions ma mb ha hb bits one).2.1
  obtain ⟨t,ht⟩:=card_eq_one.mp one
  by_contra! few
  have :=(three_value_support_and_two_sites ma mb ha hb bits ht (by omega)).1
  omega
end Green28R20
