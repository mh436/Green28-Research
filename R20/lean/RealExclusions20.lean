import MarkedGraph20
import Incidence20

noncomputable section
open Finset Green28 Green28R17 Green28R18 Green28R19
namespace Green28R20

theorem no_first {A B : Poly} {t w K} (P : Single A B t) (three : (weightValues B).card=3)
    (alpha : Alphabet (A.coeff t) w) (wt : w∈weightValues B)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w)
    (F : Family.Matches (A.coeff t) w (.first K)) : False := by
  obtain ⟨D,E,W,G⟩:=actual_first_graph P three alpha wt all F
  by_cases k2 : K=2
  · subst K
    apply first_two_exclusion G.sub G.cap G.inside G.high _ G.idle
    intro y hy
    have h:=G.rows y hy
    by_cases mem : y∈W <;> simpa [mem,pred,incoming] using h
  · have lower:=F.1
    exact first_large_exclusion (by omega : 3≤K) G.sub G.cap G.inside G.high G.full G.extra

theorem no_second_large {A B : Poly} {t w K} (P : Single A B t) (three : (weightValues B).card=3)
    (alpha : Alphabet (A.coeff t) w) (wt : w∈weightValues B)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w)
    (F : Family.Matches (A.coeff t) w (.second K)) (large : 3≤K) : False := by
  obtain ⟨_,_,_,G⟩:=actual_second_graph P three alpha wt all F large
  exact second_exclusion G.sub G.cap G.inside G.full G.extra
end Green28R20
