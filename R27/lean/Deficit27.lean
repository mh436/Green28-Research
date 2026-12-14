import TwoEnds27

open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17
namespace Green28R27

theorem two_term_deficit {P : Poly} (cap : ∀ i, P.coeff i≤1)
    (many : 2≤(fracs P).card) {t i : Nat} (ht : t∈fracs P) (hi : i∈fracs P)
    (low : ∀ k∈fracs P,t≤k) (high : ∀ k∈fracs P,k≤i) :
    P.eval 1+2≤(P.support.card:ℝ)+P.coeff t+P.coeff i := by
  have diff : i≠t:=by
    intro eq
    have sub : fracs P⊆{t}:=by
      intro j hj
      have :=low j hj
      have :=high j hj
      exact mem_singleton.mpr (by omega)
    have :=card_le_card sub
    rw [card_singleton] at this
    omega
  have inside:=mem_erase.mpr (And.intro diff hi)
  let E:=((fracs P).erase t).erase i
  have cut : (∑j∈E,P.coeff j)≤(E.card:ℝ):=by
    calc
      _≤∑ _j∈E,(1:ℝ):=sum_le_sum (fun j _=>cap j)
      _=_:=by simp
  have n : (E.card:ℝ)+2=(fracs P).card:=by
    have q:=card_erase_add_one ht
    have r:=card_erase_add_one inside
    exact_mod_cast (show E.card+2=(fracs P).card by dsimp [E];omega)
  rw [eval_weights,split_card,Nat.cast_add,←sum_erase_add _ P.coeff ht,
      ←sum_erase_add _ P.coeff inside]
  change (units P).card+((∑j∈E,P.coeff j)+P.coeff i+P.coeff t)+2≤_
  linarith

/-- Two end classes, each of mass one, cost two units of total deficit. -/
theorem combined_deficit {A B : Poly} (H : Normalized A B)
    (a : 2≤(fracs A).card) (b : 2≤(fracs B).card) :
    A.eval 1+B.eval 1+2≤(A.support.card:ℝ)+(B.support.card:ℝ) := by
  have ne : (fracs A).Nonempty:=card_pos.mp (by omega)
  obtain ⟨t,ta,tb,first,la,lb⟩:=first_deficit H ne
  obtain ⟨i,ia,j,jb,last,ua,ub⟩:=last_deficit H ne
  have p:=two_term_deficit H.ua a ta ia la ua
  have q:=two_term_deficit H.ub b tb jb lb ub
  linarith

/-- A support lower bound for counterexamples, using only the historical sixteen-term theorem. -/
theorem eleven_inputs {A B : Poly} (H : Normalized A B)
    (a : 2≤(fracs A).card) (b : 2≤(fracs B).card) :
    11≤A.support.card+B.support.card := by
  by_contra! small
  have e : (A.support.card:ℝ)+(B.support.card:ℝ)≤10:=by
    exact_mod_cast (show A.support.card+B.support.card≤10 by omega)
  have upper : A.eval 1+B.eval 1≤8:=by linarith [combined_deficit H a b]
  have nonneg (P : Poly) (nn : Nonneg P) : 0≤P.eval 1:=by
    rw [eval_weights]
    exact add_nonneg (Nat.cast_nonneg _) (sum_nonneg (fun i _=>nn i))
  have lo:=add_nonneg (nonneg A H.ha) (nonneg B H.hb)
  have sq:=mul_self_le_mul_self lo upper
  have prod : ((A*B).support.card:ℝ)≤16:=by
    rw [binary_mass H.bits,Polynomial.eval_mul]
    nlinarith only [sq,sq_nonneg (A.eval 1-B.eval 1)]
  have fair:=fair_of_support_card_le_sixteen _ H.bits (by exact_mod_cast prod)
  obtain ⟨t,ht⟩:=(card_pos.mp (show 0<(fracs A).card by omega))
  have bad:=mem_fracs.mp ht
  exact ((fair A B H.ma H.mb H.ha H.hb rfl).1 t).elim bad.1 bad.2

end Green28R27
