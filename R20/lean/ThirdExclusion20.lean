import Cube20
import RowSets20
import Sides19

noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18 Green28R19
namespace Green28R20

theorem third_row {u w} (Q : Word u w) (F : Family.Matches u w .golden) (y : ℤ) :
    Q.cnt y (1-u)+Q.cnt y w≤4 ∧
      ((Q.β y≠1-u ∧ Q.β y≠w) → Q.cnt y (1-u)+Q.cnt y w≤1 ∧ Q.cnt y w=0) := by
  by_cases live : Q.Live y
  · have law (X Y : ℤ) (ctr : Q.β y=(X:ℝ)+(Y:ℝ)*u) :=
      (Q.coordinates live (T:=-1) (N:=-1) (a:=2) (c:=-3) (X:=X) (Y:=Y)
        (by push_cast;nlinarith only [F.1]) (by push_cast;nlinarith only [F.1,F.2]) ctr).1
    rcases Q.values y with e|e|e|e|e
    · have :=law 0 0 (by simpa using e);omega
    · have :=law 1 0 (by simpa using e);omega
    · have :=law 0 1 (by simpa using e);omega
    · have :=law 1 (-1) (by rw [e];push_cast;ring)
      exact ⟨by omega,fun h=>(h.1 e).elim⟩
    · have :=law 2 (-3) (by rw [e];push_cast;nlinarith only [F.1,F.2])
      exact ⟨by omega,fun h=>(h.2 e).elim⟩
  · have v : Q.cnt y (1-u)=0:=by
      by_contra h
      exact live (live_of_count Q (sub_pos.mpr Q.alpha.ub) (by have:=Q.alpha.up;linarith) (Nat.pos_of_ne_zero h))
    have k : Q.cnt y w=0:=by
      by_contra h
      exact live (live_of_count Q Q.alpha.wp Q.alpha.wb (Nat.pos_of_ne_zero h))
    omega

theorem no_third {A B : Poly} {t w} (P : Single A B t) (three : (weightValues B).card=3)
    (alpha : Alphabet (A.coeff t) w) (wt : w∈weightValues B)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w)
    (F : Family.Matches (A.coeff t) w .golden) : False := by
  obtain ⟨Q,eu,_,word⟩:=actual_word P three alpha wt all
  let E:=mark B (1-A.coeff t)∪mark B w
  let D:=steps Q
  have vne : 1-A.coeff t≠0:=(sub_pos.mpr alpha.ub).ne'
  have eq (y : ℤ) : (pred D E y).card=Q.cnt y (1-A.coeff t)+Q.cnt y w :=
    pred_pair Q word vne alpha.wp.ne' alpha.wv.symm y
  have wi (y : ℤ) : y∈E ↔ Q.β y=1-A.coeff t ∨ Q.β y=w := by
    rw [word];simp only [E,mem_union,mem_mark vne,mem_mark alpha.wp.ne']
  have cap y : (pred D E y).card≤4:=by rw [eq];exact (third_row Q F y).1
  have inside y (big : 2≤(pred D E y).card) : y∈E := by
    by_contra no
    rw [wi,not_or] at no
    have :=((third_row Q F y).2 no).1
    rw [eq] at big
    omega
  obtain ⟨b,wb,_⟩:=Q.first w (Or.inr (Or.inr rfl))
  have bound:=cube_out_bound cap inside ((wi b).2 (Or.inr wb))
  have step (i) (mi : i∈Q.U) : b+i-Q.t∈succ D E b := by
    have di : (b+i-Q.t)-b∈D:=mem_image.mpr ⟨i,mi,by omega⟩
    apply mem_filter.mpr
    refine ⟨?_,di⟩
    by_contra no
    rw [wi,not_or] at no
    have zero:=((third_row Q F _).2 no).2
    have pos:=Q.cn_pos (z:=b+i-Q.t) mi (x:=w) (by
      unfold Word.slot;rw [show (Q.t:ℤ)+(b+i-Q.t)-i=b by omega];exact wb)
    omega
  have size : Q.U.card≤(succ D E b).card:=card_le_card_of_injOn (fun i : ℕ=>b+i-Q.t) step
    (fun _ _ _ _ he=>by dsimp at he;omega)
  obtain ⟨l,r⟩:=normalized_sides P three alpha wt all F
  have total:=unit_sides_sum (show t∉units A from fun h=>P.fraction.2 (mem_units.mp h))
  change 3≤_ at l r
  rw [eu] at size
  omega
end Green28R20
