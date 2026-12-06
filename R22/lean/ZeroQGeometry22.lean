import NormSide22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21
namespace Green28R22

abbrev firstPart (P D : ℤ[X]) (k : ℕ) := P^(k+3)*D
abbrev thirdPart (P D : ℤ[X]) (k : ℕ) := P^(k+1)*D

theorem zero_q_row {m P D : ℤ[X]} {k r} (top : m.coeff (k+4)=1)
    (tr : m.coeff (k+3)= -1) (sec : m.coeff (k+2)=0) {j} (lo : j<4*r) :
    (word m P D k r).coeff j=(P^(k+4)*D).coeff j+shifted (firstPart P D k) r j+
      (-m.coeff (k+1))*shifted (thirdPart P D k) (3*r) j:=by
  simpa only [word,firstPart,thirdPart,tr,neg_neg,one_mul,sec,zero_mul,add_zero] using
    third_row m P D k r j top lo

theorem Side.zero_q_delta {A B : Poly} {r v k} {m P D : ℤ[X]} (H : Side A B r v k m P D)
    (tr : m.coeff (k+3)= -1) (sec : m.coeff (k+2)=0) {j} (jr : j<4*r) (jv : j<4*v)
    (same : ∀i<j,P.coeff i=P.reverse.coeff i) :
    (word m P.reverse D k v).coeff j-(word m P D k r).coeff j=
      ((k+4:ℕ):ℤ)*(P.reverse.coeff j-P.coeff j)+
      (shifted (firstPart P D k) v j-shifted (firstPart P D k) r j)+
      (-m.coeff (k+1))*(shifted (thirdPart P D k) (3*v) j-shifted (thirdPart P D k) (3*r) j) := by
  rw [zero_q_row H.top tr sec jv,zero_q_row H.top tr sec jr]
  rw [show shifted (firstPart P.reverse D k) v j=shifted (firstPart P D k) v j from
    shift_agree _ H.p0 H.r0 H.d0 (by omega) same,
    show shifted (thirdPart P.reverse D k) (3*v) j=shifted (thirdPart P D k) (3*v) j from
    shift_agree _ H.p0 H.r0 H.d0 (by omega) same]
  linarith only [power_gap P P.reverse D j (k+4) H.p0 H.r0 H.d0 same]

theorem Side.zero_q_ordinary {A B : Poly} {r v k} {m P D : ℤ[X]} (H : Side A B r v k m P D)
    (tr : m.coeff (k+3)= -1) (sec : m.coeff (k+2)=0) {j} (lt : j<3*r) :
    (word m P D k r).coeff j=(firstPart P D k).coeff j+
      ∑p∈(units A).erase 0,shifted (firstPart P D k) p j+shifted (firstPart P D k) r j:=by
  rw [zero_q_row H.top tr sec (by omega)]
  have mul : P^(k+4)*D=P*firstPart P D k:=by
    dsimp only [firstPart];rw [show k+4=k+3+1 by omega,pow_succ',mul_assoc]
  rw [mul,H.mask,mask_mul_row H.real_factor.a0]
  simp [shifted,not_le_of_gt lt]

theorem mask_agreement_zero_q {A B : Poly} {t k : ℕ} (S : Single A B t) (orient : t<A.natDegree-t)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=k+4)
    (tr : (minpoly ℤ (A.coeff t)).coeff (k+3)= -1) (sec : (minpoly ℤ (A.coeff t)).coeff (k+2)=0) :
    ∀j≤3*t,(unitMask A).coeff j=(unitMask A).reverse.coeff j := by
  let P:=unitMask A
  let s:=A.natDegree-t
  let m:=minpoly ℤ (A.coeff t)
  obtain ⟨D,H⟩:=back_side S deg
  change Side A.reverse B.reverse s t k m P.reverse D at H
  have Dp : P.natDegree=A.natDegree:=(mask_data S).2.1
  have rr : P.reverse.reverse=P:=reverse_again (mask_data S).2.2.1
  have pt:=S.ends.1
  intro j
  induction j using Nat.strong_induction_on with
  | h j ih =>
    intro le
    by_cases endp : j=3*t
    · obtain ⟨_,raw,_⟩:=actual_third_data S orient deg
      exact endp ▸ raw.ends_eq
    by_cases high : s≤j
    · by_cases fit : j≤P.natDegree
      · have low : P.natDegree-j<j:=by dsimp [s] at high orient;omega
        have e:=ih _ low (low.le.trans le)
        change P.coeff (P.natDegree-j)=P.reverse.coeff (P.natDegree-j) at e
        rw [coeff_reverse,revAt_le (by omega),show P.natDegree-(P.natDegree-j)=j by omega] at e
        change P.coeff j=P.reverse.coeff j
        rw [coeff_reverse,revAt_le fit];exact e.symm
      · change P.coeff j=P.reverse.coeff j
        rw [coeff_eq_zero_of_natDegree_lt (lt_of_not_ge fit),
          coeff_eq_zero_of_natDegree_lt ((reverse_natDegree_le P).trans_lt (lt_of_not_ge fit))]
    · have earlier (i) (ij : i<j) : P.reverse.coeff i=P.reverse.reverse.coeff i:=by
        rw [rr];exact (ih i ij (ij.le.trans le)).symm
      have hz:=H.zero_q_delta tr sec (j:=j) (by omega) (by omega) earlier
      change (word m P.reverse.reverse D k t).coeff j-(word m P.reverse D k s).coeff j=
        ((k+4:ℕ):ℤ)*(P.reverse.reverse.coeff j-P.reverse.coeff j)+_+_ at hz
      let M:=firstPart P.reverse D k
      rw [show shifted M s j=0 by simp [shifted,high],show shifted (thirdPart P.reverse D k) (3*s) j=0 by simp [shifted,show ¬3*s≤j by omega],
        show shifted (thirdPart P.reverse D k) (3*t) j=0 by simp [shifted,show ¬3*t≤j by omega],sub_self,mul_zero,add_zero,sub_zero] at hz
      have bz : IsBit (shifted M t j):=shifted_bit (fun fit=>by
        obtain ⟨e,bit⟩:=H.low (j-t) (by omega)
        rw [e] at bit;change M.coeff (j-t)=0 ∨ M.coeff (j-t)=1;exact_mod_cast bit)
      have bounds:=bit_bounds bz
      have fb:=bit_bounds (H.bits j)
      have gb:=bit_bounds (H.flip j)
      change (word m P.reverse.reverse D k t).coeff j-(word m P.reverse D k s).coeff j=
        ((k+4:ℕ):ℤ)*(P.reverse.reverse.coeff j-P.reverse.coeff j)+shifted M t j at hz
      have four : (4:ℤ)≤(k+4:ℕ):=by push_cast;omega
      rw [rr] at hz gb
      change P.coeff j=P.reverse.coeff j
      rcases unitMask_bits A j with p|p <;> rcases reverse_bitZ (unitMask_bits A) j with r|r <;>
        change P.coeff j=_ at p <;> change P.reverse.coeff j=_ at r <;> rw [p,r] at hz ⊢ <;> omega

end Green28R22
