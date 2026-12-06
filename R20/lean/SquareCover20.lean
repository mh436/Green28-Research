import Incidence20

noncomputable section
open Finset
namespace Green28R20

theorem unit_capacity_cover {D E W : Finset ℤ} {K : ℕ} (sub : W⊆E)
    (cap : ∀y,(pred D E y).card≤K+1) (inside : ∀y,2≤(pred D E y).card→y∈E)
    (high : ∀y,K+1≤(pred D E y).card→y∈W)
    (rows : ∀y∈E,(pred D E y).card=K+(if y∈W then 1 else 0)) :
    (∀x∈E,K≤(succ D E x).card) ∧
      ∀y∈W,∃ x∈E,(succ D E x).card=K+1 ∧ top D E x=y := by
  classical
  let S:=E.filter (fun x=>(succ D E x).card=K+1)
  let I:=S.image (top D E)
  have inject : (S : Set ℤ).InjOn (top D E):=by
    intro x hx y hy eq
    exact full_top_inj cap inside (mem_filter.mp hx).1 (mem_filter.mp hy).1
      (mem_filter.mp hx).2 (mem_filter.mp hy).2 eq
  have image_card : I.card=S.card:=card_image_of_injOn inject
  have inc : I⊆W:=by
    intro y mem
    obtain ⟨x,xs,rfl⟩:=mem_image.mp mem
    have b:=cube_corner_count inside (mem_filter.mp xs).1 (S:=successorSteps D E x) (Subset.rfl)
    rw [steps_card,(mem_filter.mp xs).2] at b
    exact high _ b
  have cnt:=card_le_card inc
  have point (x) (xe : x∈E) :
      (succ D E x).card≤K+(if (succ D E x).card=K+1 then 1 else 0) := by
    have lim:=cube_out_bound cap inside xe
    split <;> omega
  have lower:=sum_congr rfl rows
  rw [←edge_count,one_above] at lower
  have fl : E.filter (·∈W)=W:=by ext i;simp only [mem_filter];exact ⟨And.right, fun h=>⟨sub h,h⟩⟩
  rw [fl] at lower
  have upper:=sum_le_sum point
  rw [one_above] at upper
  change _≤E.card*K+S.card at upper
  have eq : I=W := eq_of_subset_of_card_le inc (by omega)
  constructor
  · intro x xe
    by_contra! short
    have strict := sum_lt_sum point ⟨x,xe,show (succ D E x).card<K+(if (succ D E x).card=K+1 then 1 else 0) by
      split <;> omega⟩
    rw [one_above] at strict
    change _<E.card*K+S.card at strict
    omega
  · intro y yw
    have yi : y∈I:=eq.symm ▸ yw
    obtain ⟨x,xs,m⟩:=mem_image.mp yi
    exact ⟨x,(mem_filter.mp xs).1,(mem_filter.mp xs).2,m⟩

theorem golden_square_cover {D E W : Finset ℤ} (sub : W⊆E)
    (cap : ∀y,(pred D E y).card≤2) (high : ∀y,2≤(pred D E y).card→y∈W)
    (rows : ∀y∈E,(pred D E y).card=1+(if y∈W then 1 else 0)) :
    (∀x∈E,1≤(succ D E x).card) ∧
      ∀y∈W,∃ x∈E,(succ D E x).card=2 ∧ top D E x=y :=
  unit_capacity_cover sub cap (fun y h=>sub (high y h)) high rows
/-- Dual closure holds for every signed source, including indices outside the physical supports. -/
theorem golden_square_dual {D E W : Finset ℤ} (sub : W⊆E)
    (cap : ∀y,(pred D E y).card≤2) (high : ∀y,2≤(pred D E y).card→y∈W)
    (rows : ∀y∈E,(pred D E y).card=1+(if y∈W then 1 else 0)) (x : ℤ) :
    (succ D E x).card≤2 ∧ (2≤(succ D E x).card→x∈E) := by
  classical
  have inside (y : ℤ) (n : 2≤(pred D E y).card) : y∈E:=sub (high y n)
  have close (n : 2≤(succ D E x).card) : x∈E:=by
    obtain ⟨p,mp,q,mq,pq⟩:=one_lt_card.mp n
    obtain ⟨pe,pd⟩:=mem_filter.mp mp
    obtain ⟨qe,qd⟩:=mem_filter.mp mq
    let b:=p+q-x
    have p_in : p∈pred D E b:=mem_filter.mpr ⟨pe,by rwa [show b-p=q-x by dsimp [b];omega]⟩
    have q_in : q∈pred D E b:=mem_filter.mpr ⟨qe,by rwa [show b-q=p-x by dsimp [b];omega]⟩
    have b_in:=high b (one_lt_card.mpr ⟨p,p_in,q,q_in,pq⟩)
    obtain ⟨y,ye,fy,by'⟩:=(golden_square_cover sub cap high rows).2 b b_in
    have f:=full_pred cap inside ye fy
    rw [by'] at f
    let S : Finset ℤ:={p-x,q-x}
    have distinct : p-x≠q-x:=by omega
    have ns : S.card=2:=by simp [S,distinct]
    have inc : faces b S⊆pred D E b:=by
      intro j hj
      obtain ⟨d,md,rfl⟩:=mem_image.mp hj
      rcases mem_insert.mp md with h|h
      · rw [h,show b-(p-x)=q by dsimp [b];omega];exact q_in
      · rw [mem_singleton.mp h,show b-(q-x)=p by dsimp [b];omega];exact p_in
    have f' : faces b S=pred D E b:=eq_of_subset_of_card_le inc (by rw [faces_card,ns];exact cap _)
    have es : successorSteps D E y=S:=
      image_injective (f:=(b-·)) (fun i j e=>by change b-i=b-j at e;omega) (f.trans f'.symm)
    unfold top corner at by'
    rw [es] at by'
    simp [S,distinct] at by'
    have eq : y=x:=by dsimp [b] at by';omega
    exact eq ▸ ye
  refine ⟨?_,close⟩
  by_cases two : 2≤(succ D E x).card
  · exact cube_out_bound cap inside (close two)
  · omega
end Green28R20
