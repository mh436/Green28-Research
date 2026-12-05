import WeightSpan

noncomputable section
open Finset Green28 Polynomial
namespace Green28R17.Single
variable {A B : Poly} {t : Nat} (H : Single A B t)
include H

theorem two_independent {x y : ℝ} (hx : 0<x) (pair : weightValues B={x,y})
    (a b : ℤ) (linear : (a:ℝ)*x+(b:ℝ)*y=0) : a=0 ∧ b=0 := by
  classical
  have no (i j : ℤ) (jp : 0<j) (rel : (i:ℝ)*x+(j:ℝ)*y=0) : False := by
    have pos : (0:ℝ)<j := by exact_mod_cast jp
    have base : (j:ℝ)*(x/(j:ℝ))=x := by rw [mul_comm,div_mul_cancel₀ _ pos.ne']
    apply H.no_common_step (x/(j:ℝ)) (div_pos hx pos)
    intro w hw
    rw [pair,mem_insert,mem_singleton] at hw
    rcases hw with e|e
    · exact ⟨j,e.trans base.symm⟩
    · refine ⟨-i,e.trans ?_⟩
      rw [Int.cast_neg]
      apply mul_left_cancel₀ pos.ne'
      calc
        (j:ℝ)*y= -(i:ℝ)*x := by linarith only [rel]
        _= -(i:ℝ)*((j:ℝ)*(x/(j:ℝ))) := by rw [base]
        _=_ := by ring
  have bz : b=0 := by
    rcases lt_trichotomy b 0 with neg|eq|pos
    · exact (no (-a) (-b) (by omega) (by push_cast;linarith only [linear])).elim
    · exact eq
    · exact (no a b pos linear).elim
  subst b
  simp only [Int.cast_zero,zero_mul,add_zero] at linear
  have zero : (a:ℝ)=0 := (mul_eq_zero.mp linear).resolve_right hx.ne'
  exact ⟨by exact_mod_cast zero,rfl⟩

theorem two_values_not_half (card : (weightValues B).card=2) : A.coeff t≠1/2 := by
  classical
  let u:=A.coeff t
  obtain ⟨j,hj,wj⟩:=H.compensating
  have ut : u∈weightValues B := mem_image.mpr ⟨j,hj,wj⟩
  have small : ((weightValues B).erase u).card=1 := by rw [card_erase_of_mem ut,card]
  obtain ⟨y,ey⟩:=card_eq_one.mp small
  have yn : y≠u := (mem_erase.mp (show y∈(weightValues B).erase u by rw [ey];simp)).1
  have pair : weightValues B={u,y} := by rw [←ey,insert_erase ut]
  obtain ⟨row,E⟩:=H.integer_weight_rows u ut
  rw [pair,sum_insert (by simpa using Ne.symm yn),sum_singleton] at E
  change (row u:ℝ)*u+(row y:ℝ)*y=u*u at E
  intro half
  have hh : u=1/2 := half
  have prod : 2*(u*u)=u := by rw [hh];norm_num
  have rel : ((2*row u-1:ℤ):ℝ)*u+((2*row y:ℤ):ℝ)*y=0 := by push_cast;nlinarith only [E,prod]
  have ⟨bad,_⟩:=H.two_independent H.positive pair (2*row u-1) (2*row y) rel
  omega

private theorem pair_counts {u v : ℝ} (pair : weightValues B={u,v}) (w) (hw : w∈weightValues B) :
    ∃ a b : Nat,A.coeff t*w+(a:ℝ)*u+(b:ℝ)*v=1 := by
  classical
  obtain ⟨i,fi,wi⟩:=mem_image.mp hw
  let S:=fiber (units A) (fracs B) (t+i)
  let U:=S.filter (fun j=>B.coeff j=u)
  let V:=S\U
  have sub : U⊆S := filter_subset _ _
  have evalU : (∑ j∈U,B.coeff j)=(U.card:ℝ)*u := by
    calc
      _=∑ _j∈U,u := sum_congr rfl (fun _ hj=>(mem_filter.mp hj).2)
      _=_ := by simp
  have evalV : (∑ j∈V,B.coeff j)=(V.card:ℝ)*v := by
    calc
      _=∑ _j∈V,v := by
        apply sum_congr rfl;intro j hj
        obtain ⟨js,nu⟩:=mem_sdiff.mp hj
        have m : B.coeff j∈weightValues B := mem_image_of_mem _ (mem_fiber.mp js).1
        rw [pair,mem_insert,mem_singleton] at m
        exact m.resolve_left (fun e=>nu (mem_filter.mpr ⟨js,e⟩))
      _=_ := by simp
  have eq:=H.equation (mem_support_iff.mpr (mem_fracs.mp fi).1)
  have split:=sum_sdiff sub (f:=B.coeff)
  change (∑ j∈V,B.coeff j)+(∑ j∈U,B.coeff j)=∑ j∈S,B.coeff j at split
  change (∑ j∈S,B.coeff j)+A.coeff t*B.coeff i=1 at eq
  rw [evalV,evalU] at split
  rw [wi] at eq
  exact ⟨U.card,V.card,by linarith only [eq,split]⟩

/-- With exactly two distinct fractional weights, the unique fractional row has golden-ratio conjugate value. -/
theorem golden_if_two (card : (weightValues B).card=2) :
    (A.coeff t)^2+A.coeff t=1 := by
  classical
  let u:=A.coeff t
  let v:=1-u
  have up : 0<u := H.positive
  have vp : 0<v := sub_pos.mpr H.below
  obtain ⟨ft,wf,_⟩:=H.first_weight
  obtain ⟨p,fp,wp⟩:=H.compensating
  have ut : u∈weightValues B := mem_image.mpr ⟨p,fp,wp⟩
  have vt : v∈weightValues B := mem_image.mpr ⟨t,ft,wf⟩
  have ne : u≠v := by intro e;apply H.two_values_not_half card;change u=1/2;dsimp [v] at e;linarith
  have sub : ({u,v}:Finset ℝ)⊆weightValues B := by
    intro z hz
    rcases mem_insert.mp hz with h|h
    · exact h ▸ ut
    · exact (mem_singleton.mp h) ▸ vt
  have pair : weightValues B={u,v} := (eq_of_subset_of_card_le sub (by rw [card];simp [ne])).symm
  obtain ⟨a,b,U⟩:=H.pair_counts pair u ut
  obtain ⟨c,d,V⟩:=H.pair_counts pair v vt
  change u*u+(a:ℝ)*u+(b:ℝ)*v=1 at U
  change u*v+(c:ℝ)*u+(d:ℝ)*v=1 at V
  have total : u+v=1 := by dsimp [v];ring
  have mix : u*u+u*v=u := by rw [←mul_add,total,mul_one]
  have rel : (((a:ℤ)+c-1:ℤ):ℝ)*u+(((b:ℤ)+d-2:ℤ):ℝ)*v=0 := by
    push_cast;nlinarith only [U,V,mix,total]
  obtain ⟨rowU,rowV⟩:=H.two_independent up pair _ _ rel
  have cc : c=0 ∨ c=1 := by omega
  have dd : d=0 ∨ d=1 ∨ d=2 := by omega
  have tight : u*v+u<1 := by
    have lt:=mul_lt_of_lt_one_right vp (show u<1 from H.below)
    linarith only [lt,total,show v*u=u*v from mul_comm _ _]
  have tight' : u*v+v<1 := by
    have lt:=mul_lt_of_lt_one_right up (show v<1 by dsimp [v];linarith only [up])
    linarith only [lt,total]
  have hit : c=0 ∧ d=2 := by
    rcases cc with h|h <;> rcases dd with k|k|k <;> simp only [h,k,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat,zero_mul,one_mul] at V ⊢ <;>
      first | decide | nlinarith only [V,tight,tight',total,mul_pos up vp,vp]
  have aa : a=1 := by omega
  have bb : b=0 := by omega
  rw [aa,bb,Nat.cast_one,Nat.cast_zero,one_mul,zero_mul,add_zero] at U
  exact (by simpa only [pow_two] using U)
end Green28R17.Single
