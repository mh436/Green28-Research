import ProductSupport19
import OriginalTwo19
noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18 Green28R19
namespace Green28R20

theorem actual_multiplicities {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3)
    {w} (alpha : Alphabet (A.coeff t) w) (wt : w∈weightValues B)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w) :
    ∃ C : Counts (A.coeff t) w (units A).card (A*B).support.card,
      C.m=(num (fracs B) B.coeff w:ℤ) ∧ C.s=(num (fracs B) B.coeff (1-A.coeff t):ℤ) ∧
      C.r=(num (fracs B) B.coeff (A.coeff t):ℤ) ∧ C.z=((units B).card:ℤ) := by
  classical
  let u:=A.coeff t
  let S:=fracs B
  let n:=num S B.coeff
  have twice {x} (m : x∈weightValues B) : 2≤n x := by
    obtain ⟨j,jf,ej⟩:=mem_image.mp m
    have nx : x≠0 ∧ x≠1:=ej ▸ mem_fracs.mp jf
    obtain ⟨i,k,lt,ei,ek⟩:=three_values_repeat P three m
    exact one_lt_card.mpr ⟨i,mem_filter.mpr ⟨mem_fracs.mpr (ei ▸ nx),ei⟩,k,mem_filter.mpr ⟨mem_fracs.mpr (ek ▸ nx),ek⟩,lt.ne⟩
  obtain ⟨j,jf,ej⟩:=P.compensating
  have ru:=twice (mem_image.mpr ⟨j,jf,ej⟩)
  have rv:=twice (mem_image.mpr ⟨t,P.first_weight.1,P.first_weight.2.1⟩)
  have rw':=twice wt
  have big : 2≤(units B).card:=by
    have tpos:=P.ends.1
    have td:=le_natDegree_of_ne_zero (mem_fracs.mp P.first_weight.1).1
    exact one_lt_card.mpr ⟨0,mem_units.mpr P.b0,B.natDegree,mem_units.mpr P.mb.coeff_natDegree,by omega⟩
  have sc:=count_mass S B.coeff alpha (fun j hj=>Or.inr (Or.inr (all _ (mem_image_of_mem _ hj))))
  have no : n 1=0:=by
    by_contra nz
    obtain ⟨j,jm,eq⟩:=find_counted (Nat.pos_of_ne_zero nz)
    exact (mem_fracs.mp jm).2 eq
  change (∑ j∈S,B.coeff j)=(n 1:ℝ)+(n u:ℝ)*u+(n (1-u):ℝ)*(1-u)+(n w:ℝ)*w at sc
  rw [no,Nat.cast_zero,zero_add] at sc
  refine ⟨⟨(units B).card,n u,n (1-u),n w,by exact_mod_cast big,by exact_mod_cast ru,by exact_mod_cast rv,by exact_mod_cast rw',?_⟩,rfl,rfl,rfl,rfl⟩
  push_cast
  rw [binary_mass P.bits,eval_mul,eval_weights A,P.sole,sum_singleton,eval_weights B,sc]
  dsimp [u]
  ring


theorem two_from_count {B : Poly} {w : ℝ} (wp : 0<w) (wb : w<1)
    (two : num (fracs B) B.coeff w=2) :
    ∃ l h : ℕ,l<h ∧ B.coeff l=w ∧ B.coeff h=w ∧ ∀ j,B.coeff j=w → j=l ∨ j=h := by
  obtain ⟨i,j,ne,eq⟩:=card_eq_two.mp two
  have mem (n : ℕ) : B.coeff n=w ↔ n=i ∨ n=j := by
    have iff : n∈sites (fracs B) B.coeff w ↔ B.coeff n=w := by
      rw [sites,mem_filter]
      exact ⟨And.right,fun e=>⟨mem_fracs.mpr ⟨by rw [e];exact wp.ne',by rw [e];exact wb.ne⟩,e⟩⟩
    rw [←iff,eq,mem_insert,mem_singleton]
  have ei:=(mem i).2 (Or.inl rfl)
  have ej:=(mem j).2 (Or.inr rfl)
  rcases lt_or_gt_of_ne ne with lt|lt
  · exact ⟨i,j,lt,ei,ej,fun n=>(mem n).1⟩
  · exact ⟨j,i,lt,ej,ei,fun n e=>((mem n).1 e).symm⟩

theorem at_least_three_copies {A B : Poly} {t w} (P : Single A B t) (three : (weightValues B).card=3)
    (al : Alphabet (A.coeff t) w) (wt : w∈weightValues B)
    (other : ¬((A.coeff t)^2+A.coeff t=1 ∧ w=A.coeff t*(1-A.coeff t))) :
    3≤num (fracs B) B.coeff w := by
  obtain ⟨i,j,lt,ei,ej⟩:=three_values_repeat P three wt
  have inS (n) (e : B.coeff n=w) : n∈sites (fracs B) B.coeff w :=
    mem_filter.mpr ⟨mem_fracs.mpr ⟨by rw [e];exact al.wp.ne',by rw [e];exact al.wb.ne⟩,e⟩
  have base : 1<num (fracs B) B.coeff w:=one_lt_card.mpr ⟨_,inS _ ei,_,inS _ ej,lt.ne⟩
  by_contra! small
  obtain ⟨l,h,ord,el,eh,only⟩:=two_from_count al.wp al.wb (by omega : num (fracs B) B.coeff w=2)
  obtain ⟨q,co,_⟩:=two_third_positions P.ma P.mb P.ha P.hb P.bits P.sole three wt al.wu al.wv ord el eh only
  exact other ⟨q,co⟩
end Green28R20
