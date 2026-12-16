import Sizes31
import Catalog31
import Eighteen28

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17 Green28R27 Green28R29
namespace Green28R31

open Green28R28

/-- Only the support geometry is external. No real variables occur here. -/
def CoverAt (s : ℕ) : Prop :=
  ∀ X Y U V : Finset ℕ, Candidate X Y U V → (occupied X Y).card=s →
    ∃ P∈catalog, Occurs X Y U V P

def Cover : Prop := ∀ s : ℕ, 19≤s → s≤23 → CoverAt s

def Miss (r c s : ℕ) : Prop :=
  Sizes r c s ∧ ∃ X Y U V : Finset ℕ,
    X.card=r ∧ Y.card=c ∧ (occupied X Y).card=s ∧ Candidate X Y U V ∧
    ∀ P∈catalog, ¬Occurs X Y U V P

theorem normalized_miss {A B : Poly} (H : Normalized A B)
    (lo : 19≤(A*B).support.card) (hi : (A*B).support.card≤23)
    (na : ¬Binary A) (nb : ¬Binary B) (order : A.support.card≤B.support.card) :
    Miss A.support.card B.support.card (A*B).support.card := by
  have cand:=extract_candidate H na nb order lo hi
  have size:=cand.2.2.1
  have card:=congrArg Finset.card (occupied_eq H.ha H.hb)
  rw [card] at size
  refine ⟨size,A.support,B.support,units A,units B,rfl,rfl,card,cand,?_⟩
  intro P hp occ
  exact realize H occ (catalog_closed hp)

/-- Unconditional reduction. A counterexample supplies a missed, correctly
    ordered support diagram at its own cardinality, even with initial zeros. -/
theorem uncovered_of_nonbinary {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (hi : (A*B).support.card≤23) (bad : ¬(Binary A ∧ Binary B)) :
    Miss (min A.support.card B.support.card) (max A.support.card B.support.card)
      (A*B).support.card := by
  have lo : 19≤(A*B).support.card:=by
    by_contra! low
    exact bad (Green28R28.binary_factors A B ma mb ha hb bits (by omega))
  obtain ⟨i,j,P,Q,ap,bq,H⟩:=split_lowest ma mb ha hb bits
  have badP : ¬Binary P:=by
    intro bp
    have a:=shifted_binary ap bp
    exact bad ⟨a,binary_cofactor B A ma a hb ha (by rw [mul_comm];exact bits)⟩
  have badQ : ¬Binary Q:=by
    intro bq'
    have b:=shifted_binary bq bq'
    exact bad ⟨binary_cofactor A B mb b ha hb bits,b⟩
  have prod : X^(i+j)*(P*Q)=A*B:=by rw [←ap,←bq,pow_add];ac_rfl
  have all : (A*B).support.card=(P*Q).support.card:=by rw [←prod,card_support_shift]
  have l : A.support.card=P.support.card:=by rw [←ap,card_support_shift]
  have r : B.support.card=Q.support.card:=by rw [←bq,card_support_shift]
  rw [all] at lo hi
  rw [l,r,all]
  rcases le_total P.support.card Q.support.card with h|h
  · rw [min_eq_left h,max_eq_right h]
    exact normalized_miss H lo hi badP badQ h
  rw [min_eq_right h,max_eq_left h,mul_comm P Q]
  have rev : Normalized Q P:=⟨H.mb,H.ma,H.hb,H.ha,by rw [mul_comm];exact H.bits,H.b0,H.a0⟩
  rw [mul_comm P Q] at lo hi
  exact normalized_miss rev lo hi badQ badP h

theorem factors_outside_sizes {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (hi : (A*B).support.card≤23)
    (outside : ¬Sizes (min A.support.card B.support.card)
      (max A.support.card B.support.card) (A*B).support.card) :
    Binary A ∧ Binary B := by
  by_contra bad
  exact outside (uncovered_of_nonbinary ma mb ha hb bits hi bad).1

theorem fair_of_cover_at (F : Poly) (bits : Binary F) (hi : F.support.card≤23)
    (cover : CoverAt F.support.card) : Fair F := by
  intro A B ma mb ha hb eq
  subst F
  by_contra bad
  obtain ⟨_,X',Y,U,V,_,_,card,cand,missing⟩:=uncovered_of_nonbinary ma mb ha hb bits hi bad
  obtain ⟨p,hp,occ⟩:=cover X' Y U V cand card
  exact missing p hp occ

theorem fair_through_23 (cover : Cover) (F : Poly) (bits : Binary F)
    (hi : F.support.card≤23) : Fair F := by
  by_cases lo : 19≤F.support.card
  · exact fair_of_cover_at F bits hi (cover _ lo hi)
  exact fair_of_support_card_le_eighteen F bits (by omega)

end Green28R31
