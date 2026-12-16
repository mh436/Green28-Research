import Prime31

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17
open Green28R27 Green28R28 Green28R29 Green28R31
namespace Green28R37

/-- Exact window for this extension. All bounds are on cardinalities. -/
def Window (r c s : ℕ) : Prop :=
  24≤s ∧ s≤25 ∧ 4≤r ∧ r≤c ∧ 12≤r+c ∧ 2*r+c≤s+2

def Diagram (X Y U V : Finset ℕ) : Prop :=
  Side X U ∧ Side Y V ∧ Window X.card Y.card (occupied X Y).card ∧
    ∀ i∈X, ∀ j∈Y, (i∈U ∧ j∈V) ↔ cells X Y (i+j)={(i,j)}

theorem caps {r c s : ℕ} (hw : Window r c s) :
    r≤9 ∧ c≤19 ∧ r+c≤23 := by
  unfold Window at hw
  omega

theorem actual {A B : Poly} (H : Normalized A B) (na : ¬Binary A) (nb : ¬Binary B)
    (order : A.support.card≤B.support.card) (lo : 24≤(A*B).support.card)
    (hi : (A*B).support.card≤25) :
    Diagram A.support B.support (units A) (units B) := by
  obtain ⟨x,y⟩ := no_single_through_25 H.ma H.mb H.ha H.hb H.bits hi
  rw [strict_eq H.mb H.ha H.hb H.bits] at x
  rw [strict_eq H.ma H.hb H.ha (by rw [mul_comm];exact H.bits : Binary (B*A))] at y
  obtain ⟨left,low,a⟩ := large_side H.ma H.a0 na x
  obtain ⟨right,_,b⟩ := large_side H.mb H.b0 nb y
  refine ⟨left,right,?_,fun _ u _ v => unit_iff_single H u v⟩
  rw [occupied_eq H.ha H.hb]
  exact ⟨lo,hi,low,order,mass_threshold H a b (by omega),orientation_bound H na order⟩

/-- Neither side can already be binary in a genuine miss, even before stripping. -/
theorem arranged {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (bad : ¬(Binary A ∧ Binary B)) :
    ∃ P Q : Poly, Normalized P Q ∧ ¬Binary P ∧ ¬Binary Q ∧
      P.support.card=min A.support.card B.support.card ∧
      Q.support.card=max A.support.card B.support.card ∧
      (P*Q).support.card=(A*B).support.card := by
  obtain ⟨i,j,P,Q,ap,bq,H⟩ := split_lowest ma mb ha hb bits
  have badP : ¬Binary P := by
    intro bp
    have a := shifted_binary ap bp
    exact bad ⟨a,binary_cofactor B A ma a hb ha (by rw [mul_comm];exact bits)⟩
  have badQ : ¬Binary Q := by
    intro bq'
    have b := shifted_binary bq bq'
    exact bad ⟨binary_cofactor A B mb b ha hb bits,b⟩
  have prod : X^(i+j)*(P*Q)=A*B := by rw [←ap,←bq,pow_add];ac_rfl
  have full : (A*B).support.card=(P*Q).support.card := by rw [←prod,card_support_shift]
  have l : A.support.card=P.support.card := by rw [←ap,card_support_shift]
  have r : B.support.card=Q.support.card := by rw [←bq,card_support_shift]
  rw [l,r,full]
  rcases le_total P.support.card Q.support.card with h|h
  · exact ⟨P,Q,H,badP,badQ,(min_eq_left h).symm,(max_eq_right h).symm,rfl⟩
  have swap : Normalized Q P := ⟨H.mb,H.ma,H.hb,H.ha,by rw [mul_comm];exact H.bits,H.b0,H.a0⟩
  exact ⟨Q,P,swap,badQ,badP,(min_eq_right h).symm,(max_eq_left h).symm,by rw [mul_comm Q P]⟩

end Green28R37
