import FractionRows

noncomputable section
namespace Green28R17
open Finset

def Sub3 (s a b c : ℝ) : Prop :=
  s=0 ∨ s=a ∨ s=b ∨ s=c ∨ s=a+b ∨ s=a+c ∨ s=b+c ∨ s=a+b+c

private theorem peel (f : Nat→ℝ) (S : Finset Nat) (i : Nat) :
    (∑ j∈S,f j)=(∑ j∈S.erase i,f j)+(if i∈S then f i else 0) := by
  by_cases h : i∈S
  · rw [if_pos h,sum_erase_add _ _ h]
  · simp [h,erase_eq_of_not_mem h]

theorem three_choices (f : Nat→ℝ) (S : Finset Nat) (a b c : Nat) (sub : S⊆{a,b,c}) :
    Sub3 (∑ i∈S,f i) (f a) (f b) (f c) := by
  classical
  have ep : (((S.erase a).erase b).erase c)=∅ := by
    apply eq_empty_iff_forall_not_mem.mpr
    intro x h
    obtain ⟨nc,h⟩:=mem_erase.mp h;obtain ⟨nb,h⟩:=mem_erase.mp h;obtain ⟨na,h⟩:=mem_erase.mp h
    simpa [na,nb,nc] using sub h
  have A:=peel f S a;have B:=peel f (S.erase a) b;have C:=peel f ((S.erase a).erase b) c
  rw [ep,sum_empty,zero_add] at C
  rw [B,C] at A
  rw [A];unfold Sub3
  split_ifs <;> simp [add_comm,add_left_comm,add_assoc]

private theorem half_options {x y:ℝ} (x0 : 0<x) (x1 : x<1) (y0 : 0≤y)
    (h : Sub3 (1-x/2) (1/2) (1/2) y) : 1-x/2=y ∨ 1-x/2=1/2+y := by
  rcases h with e|e|e|e|e|e|e|e
  · exfalso;linarith only [e,x1]
  · exfalso;linarith only [e,x1]
  · exfalso;linarith only [e,x1]
  · exact Or.inl e
  · exfalso;linarith only [e,x0]
  · exact Or.inr e
  · exact Or.inr e
  · exfalso;linarith only [e,x0,y0]

theorem half_four {p q : ℝ} (hp : 0<p) (p1 : p<1) (hq : 0≤q) (q1 : q<1)
    (ends : Sub3 (3/4) (1/2) p q)
    (rowP : Sub3 (1-p/2) (1/2) (1/2) q)
    (rowQ : 0<q → Sub3 (1-q/2) (1/2) (1/2) p) : False := by
  have a:=half_options hp p1 hq rowP
  have qp : 0<q := by rcases a with e|e <;> linarith only [p1,e]
  have b:=half_options qp q1 hp.le (rowQ qp)
  rcases a with x|x <;> rcases b with y|y
  · have h : p=2/3 := by linarith only [x,y]
    have k : q=2/3 := by linarith only [x,y]
    norm_num [Sub3,h,k] at ends
  · linarith only [x,y,hp,qp,p1,q1]
  · linarith only [x,y,hp,qp,p1,q1]
  · have h : p=1/3 := by linarith only [x,y]
    have k : q=1/3 := by linarith only [x,y]
    norm_num [Sub3,h,k] at ends

private theorem end_options {u q : ℝ} (hu : 0<u) (u1 : u<1) (hq : 0≤q)
    (h : Sub3 (1-u*(1-u)) (1-u) u q) : q=1-u*(1-u) ∨ q=u^2 ∨ q=(1-u)^2 := by
  have v : 0<1-u := by linarith
  have xx:=mul_pos hu hu;have yy:=mul_pos v v;have xy:=mul_pos hu v
  rcases h with e|e|e|e|e|e|e|e
  · exfalso;nlinarith only [e,v,xx]
  · exfalso;nlinarith only [e,xx]
  · exfalso;nlinarith only [e,yy]
  · exact Or.inl e.symm
  · exfalso;nlinarith only [e,xy]
  · right;left;nlinarith only [e]
  · right;right;nlinarith only [e]
  · exfalso;nlinarith only [e,xy,hq]

private theorem middle_options {u q : ℝ} (hu : 0<u) (u1 : u<1) (hq : 0≤q)
    (h : Sub3 (1-u*u) (1-u) (1-u) q) : q=1-u^2 ∨ q=u*(1-u) := by
  have v : 0<1-u := by linarith
  have yy:=mul_pos v v;have xy:=mul_pos hu v
  rcases h with e|e|e|e|e|e|e|e
  · exfalso;nlinarith only [e,v,xy]
  · exfalso;nlinarith only [e,xy]
  · exfalso;nlinarith only [e,xy]
  · left;nlinarith only [e]
  · exfalso;nlinarith only [e,yy]
  · right;nlinarith only [e]
  · right;nlinarith only [e]
  · exfalso;nlinarith only [e,yy,hq]

theorem unequal_four {u q : ℝ} (hu : 0<u) (u1 : u<1) (half : u≠1/2) (hq : 0≤q)
    (ends : Sub3 (1-u*(1-u)) (1-u) u q)
    (rowP : Sub3 (1-u*u) (1-u) (1-u) q)
    (rowQ : 0<q → Sub3 (1-u*q) (1-u) (1-u) u) : False := by
  have v : 0<1-u := by linarith
  have xy:=mul_pos hu v
  have neq : u^2≠u*(1-u) := by
    intro h;have e : u*(2*u-1)=0 := by nlinarith only [h]
    have val:= (mul_eq_zero.mp e).resolve_left hu.ne';apply half;linarith only [val]
  have neq' : (1-u)^2≠u*(1-u) := by
    intro h;have e : (1-u)*(1-2*u)=0 := by nlinarith only [h]
    have val:= (mul_eq_zero.mp e).resolve_left v.ne';apply half;linarith only [val]
  have endSet:=end_options hu u1 hq ends
  have midSet:=middle_options hu u1 hq rowP
  have sq : u^2=1/2 ∧ q=1/2 := by
    rcases endSet with e|e|e <;> rcases midSet with f|f
    · exfalso;apply neq;nlinarith only [e,f]
    · exfalso;nlinarith only [e,f,sq_nonneg (u-1/2)]
    · constructor <;> nlinarith only [e,f]
    · exact (neq (e.symm.trans f)).elim
    · exfalso;nlinarith only [xy,e,f]
    · exact (neq' (e.symm.trans f)).elim
  have big : 2/3<u := by
    by_contra! h
    have prod:=mul_nonneg (sub_nonneg.mpr h) (show 0≤2/3+u by linarith)
    nlinarith only [prod,sq.1]
  have qpos : 0<q := by rw [sq.2];norm_num
  have eq:=rowQ qpos
  rw [sq.2] at eq
  rcases eq with e|e|e|e|e|e|e|e <;> linarith only [e,big,u1]
end Green28R17
