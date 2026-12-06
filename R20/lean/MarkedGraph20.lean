import RowDegrees20
noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18 Green28R19
namespace Green28R20

def incoming (D E : Finset ℤ) (y : ℤ) := E.filter (fun j=>y-j∈D)
def outgoing (D E : Finset ℤ) (j : ℤ) := E.filter (fun y=>y-j∈D)

structure FirstGraph (D E W : Finset ℤ) (K : ℕ) : Prop where
  sub : W⊆E
  cap : ∀ y,(incoming D E y).card≤K+1
  inside : ∀ y,2≤(incoming D E y).card → y∈E
  high : ∀ y,3≤(incoming D E y).card → y∈W
  rows : ∀ y∈E,(incoming D E y).card=if y∈W then K+1 else 2
  full : ∀ y∈W,K≤(incoming D W y).card
  extra : ∃ y∈E,y∉W ∧ (incoming D W y).Nonempty
  idle : ∃ x∈E,(outgoing D E x).card=0

theorem actual_first_graph {A B : Poly} {t w K} (P : Single A B t) (three : (weightValues B).card=3)
    (alpha : Alphabet (A.coeff t) w) (wt : w∈weightValues B)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w)
    (F : Family.Matches (A.coeff t) w (.first K)) : ∃ D E W, FirstGraph D E W K := by
  obtain ⟨Q,eu,et,hb⟩:=actual_word P three alpha wt all
  let V:=mark B (1-A.coeff t)
  let W:=mark B w
  let E:=V∪W
  let D:=steps Q
  have vm (y : ℤ) : y∈V ↔ Q.β y=1-A.coeff t := by rw [hb]; exact mem_mark (sub_pos.mpr alpha.ub).ne'
  have wm (y : ℤ) : y∈W ↔ Q.β y=w := by rw [hb]; exact mem_mark alpha.wp.ne'
  have em (y : ℤ) : y∈E ↔ y∈V ∨ y∈W:=mem_union
  have counts (y : ℤ) : (incoming D E y).card=Q.cnt y (1-A.coeff t)+Q.cnt y w:=
    pred_pair Q hb (sub_pos.mpr alpha.ub).ne' alpha.wp.ne' alpha.wv.symm y
  have ws (y : ℤ) : (incoming D W y).card=Q.cnt y w:=pred_mark Q hb alpha.wp.ne' y
  have tw : Q.β (t:ℤ)=1-A.coeff t:=(congrArg (fun n : ℕ=>Q.β (n:ℤ)) et).symm.trans Q.at_t
  have tm : (t:ℤ)∈E:=(em _).mpr (Or.inl ((vm _).mpr tw))
  have bound:=F.1
  refine ⟨D,E,W,fun y h=>(em y).mpr (Or.inr h),?_,?_,?_,?_,?_,?_,?_⟩
  · intro y
    rw [counts]
    by_cases wj : Q.β y=w
    · exact (first_w_rule Q F wj).1.le
    by_cases vj : Q.β y=1-A.coeff t
    · rw [(first_v_rule Q F vj).1];omega
    exact le_trans (first_else_rule Q F wj vj) (by omega)
  · intro y n
    rw [counts] at n
    by_contra no
    have m:=not_or.mp (fun h=>(no ((em _).mpr h)))
    have low:=first_else_rule Q F (fun e=>m.2 ((wm _).mpr e)) (fun e=>m.1 ((vm _).mpr e))
    omega
  · intro y n
    rw [counts] at n
    by_contra no
    have nw:=fun e=>no ((wm _).mpr e)
    by_cases v : Q.β y=1-A.coeff t
    · have low:=(first_v_rule Q F v).1;omega
    have low:=first_else_rule Q F nw v
    omega
  · intro y e
    rw [counts]
    split_ifs with m
    · exact (first_w_rule Q F ((wm _).mp m)).1
    exact (first_v_rule Q F ((vm _).mp (((em _).mp e).resolve_right m))).1
  · intro y hy
    rw [ws]
    exact (first_w_rule Q F ((wm _).mp hy)).2
  · refine ⟨t,tm,fun h=>alpha.wv (((wm _).mp h).symm.trans tw),card_pos.mp ?_⟩
    rw [ws]
    exact (first_v_rule Q F tw).2
  · refine ⟨t,tm,card_eq_zero.mpr (eq_empty_iff_forall_not_mem.mpr ?_)⟩
    intro y inY
    obtain ⟨ym,edge⟩:=mem_filter.mp inY
    have frac : Q.β y≠0 ∧ Q.β y≠1 := by
      rcases (em _).mp ym with v|w'
      · rw [(vm _).mp v]
        exact ⟨(sub_pos.mpr alpha.ub).ne',by have:=alpha.up;linarith⟩
      · rw [(wm _).mp w'];exact ⟨alpha.wp.ne',alpha.wb.ne⟩
    rw [hb] at frac
    exact inactive_first P Q eu et frac edge

structure SecondGraph (D E W : Finset ℤ) (K : ℕ) : Prop where
  sub : W⊆E
  cap : ∀ y,(incoming D E y).card≤K
  inside : ∀ y,2≤(incoming D E y).card → y∈E
  full : ∀ y∈W,(incoming D W y).card=K
  extra : ∃ y∈E,y∉W ∧ (incoming D W y).Nonempty

theorem actual_second_graph {A B : Poly} {t w K} (P : Single A B t) (three : (weightValues B).card=3)
    (alpha : Alphabet (A.coeff t) w) (wt : w∈weightValues B)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w)
    (F : Family.Matches (A.coeff t) w (.second K)) (large : 3≤K) : ∃ D E W, SecondGraph D E W K := by
  obtain ⟨Q,_,_,hb⟩:=actual_word P three alpha wt all
  let R:=mark B (A.coeff t)
  let W:=mark B w
  let E:=R∪W
  let D:=steps Q
  have rm (y : ℤ) : y∈R ↔ Q.β y=A.coeff t := by rw [hb];exact mem_mark alpha.up.ne'
  have wm (y : ℤ) : y∈W ↔ Q.β y=w := by rw [hb];exact mem_mark alpha.wp.ne'
  have em (y : ℤ) : y∈E ↔ y∈R ∨ y∈W:=mem_union
  have counts (y : ℤ) : (incoming D E y).card=Q.cnt y (A.coeff t)+Q.cnt y w:=
    pred_pair Q hb alpha.up.ne' alpha.wp.ne' alpha.wu.symm y
  have ws (y : ℤ) : (incoming D W y).card=Q.cnt y w:=pred_mark Q hb alpha.wp.ne' y
  refine ⟨D,E,W,fun y h=>(em y).mpr (Or.inr h),?_,?_,?_,?_⟩
  · intro y
    rw [counts]
    by_cases wj : Q.β y=w
    · exact (second_w_degree Q F wj).1.le
    exact le_trans (second_else_rule Q F wj) (by omega)
  · intro y n
    rw [counts] at n
    by_cases wj : Q.β y=w
    · exact (em _).mpr (Or.inr ((wm _).mpr wj))
    have low:=second_else_rule Q F wj
    omega
  · intro y hy
    rw [ws];exact (second_w_degree Q F ((wm _).mp hy)).2 large
  · obtain ⟨z,rz,_⟩:=Q.first _ (Or.inl rfl)
    refine ⟨z,(em _).mpr (Or.inl ((rm _).mpr rz)),fun m=>alpha.wu (((wm _).mp m).symm.trans rz),card_pos.mp ?_⟩
    rw [ws]
    exact second_u_needs_w Q F large rz

end Green28R20
