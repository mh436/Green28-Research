import Deficit27
import Case04x07K18
import Case04x08K18
import Case04x09K18
import Case04x10K18
import Case04x11K18
import Case04x12K18

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
namespace Green28R27

theorem four_rows {c s} (G : Grid 4 c s) (M : Mass G)
    (low : 7≤c) (cap : s≤18) : False := by
  have dim:=G.three_extra
  rcases (show c=7 ∨ c=8 ∨ c=9 ∨ c=10 ∨ c=11 ∨ c=12 by omega) with h|h|h|h|h|h
  · subst c;exact Case04x07K18.closed G cap
  · subst c;exact Case04x08K18.closed G cap
  · subst c;exact Case04x09K18.closed G cap M
  · subst c;exact Case04x10K18.closed G cap
  · subst c;exact Case04x11K18.closed G cap
  · subst c;exact Case04x12K18.closed G cap

theorem normalized_five_rows {A B : Poly} (H : Normalized A B)
    (size : (A*B).support.card≤18) (na : ¬Binary A) (nb : ¬Binary B) :
    5≤A.support.card := by
  have a:=multi_fraction H.ma H.mb H.ha H.hb H.bits size na
  have b:=multi_fraction H.mb H.ma H.hb H.ha (by rw [mul_comm];exact H.bits) (by rwa [mul_comm]) nb
  have lower:=eleven_inputs H a b
  let g:=gridOf A B H na nb
  have top : 0<A.natDegree:=by
    obtain ⟨i,hi⟩:=card_pos.mp (show 0<(fracs A).card by omega)
    have mem:=mem_fracs.mp hi
    have nz : i≠0:=fun e=>mem.2 (e ▸ H.a0)
    have :=le_natDegree_of_ne_zero mem.1
    omega
  have count : 2≤(units A).card:=one_lt_card.mpr
    ⟨0,mem_units.mpr H.a0,A.natDegree,mem_units.mpr H.ma.coeff_natDegree,top.ne⟩
  by_contra! small
  have partsA:=split_card A
  have shape : A.support.card=4:=by omega
  have exact_size : ∀ {r c s} (D : Grid r c s), Mass D → r=4 → 7≤c → s≤18 → False:=by
    intro r c s D m e lo hi
    subst r
    exact four_rows D m lo hi
  exact exact_size g (grid_mass H na nb) shape (by omega) size

/-- Original unshifted factors. One support of size at most four suffices at cap 18. -/
theorem binary_pair_of_four {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (size : (A*B).support.card≤18)
    (small : A.support.card≤4 ∨ B.support.card≤4) : Binary A ∧ Binary B := by
  obtain ⟨a,b,U,V,su,sv,H⟩:=split_lowest ma mb ha hb bits
  have prod : X^(a+b)*(U*V)=A*B:=by rw [←su,←sv,pow_add];ac_rfl
  rw [←prod,card_support_shift] at size
  rw [←su,←sv,card_support_shift,card_support_shift] at small
  have rev : Normalized V U:=
    ⟨H.mb,H.ma,H.hb,H.ha,by rw [mul_comm];exact H.bits,H.b0,H.a0⟩
  have bu : Binary U:=by
    by_contra bad
    by_cases bv : Binary V
    · exact bad (binary_cofactor _ _ H.mb bv H.ha H.hb H.bits)
    have u:=normalized_five_rows H size bad bv
    have v:=normalized_five_rows rev (by rwa [mul_comm]) bv bad
    omega
  exact ⟨shifted_binary su bu,shifted_binary sv (binary_cofactor _ _ H.ma bu H.hb H.ha rev.bits)⟩

end Green28R27
