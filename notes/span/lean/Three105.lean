import Span105

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}

theorem mems (hs : First s V) (h : V.coeff i=1) (l : s<i) (r : i<V.natDegree) :
    ({s,i,V.natDegree} : Finset ℕ) ⊆ V.support := by
  have nz := hs.at_s.trans_ne one_ne_zero
  have nv : V≠0 := fun e => nz (by rw [e,coeff_zero])
  intro x hx
  rw [mem_support_iff]
  simp only [mem_insert,mem_singleton] at hx
  rcases hx with rfl|rfl|rfl
  · exact nz
  · exact h.trans_ne one_ne_zero
  rw [←leadingCoeff];exact leadingCoeff_ne_zero.mpr nv

theorem threePos (hs : First s V) (bits : Bits V) (c : V.support.card=3) :
    ∃ i, s<i ∧ i<V.natDegree ∧ V=X^s+X^i+X^V.natDegree := by
  have nz := hs.at_s.trans_ne one_ne_zero
  have d := le_natDegree_of_ne_zero nz
  have e : ∃ i ∈ V.support, i≠s ∧ i≠V.natDegree := by
    by_contra! l
    have h : V.support ⊆ ({s,V.natDegree} : Finset ℕ) := by
      intro x hx
      simp only [mem_insert,mem_singleton]
      exact or_iff_not_imp_left.mpr (l x hx)
    have := (card_le_card h).trans (card_insert_le _ _)
    rw [card_singleton] at this
    omega
  obtain ⟨i,hi,is,id⟩ := e
  have h := mem_support_iff.mp hi
  have l : s<i := lt_of_le_of_ne (le_of_not_gt (fun w => h (hs.low i w))) is.symm
  have b := lt_of_le_of_ne (le_natDegree_of_ne_zero h) id
  have z := (bits _).resolve_left h
  have eq := eq_of_subset_of_card_le (mems hs z l b)
    (by rw [c,card_eq_three.mpr ⟨s,i,V.natDegree,l.ne,(l.trans b).ne,b.ne,rfl⟩])
  have y : V=mask V.support := by
    ext k
    rw [mask_at]
    rcases bits k with a|a <;> simp [mem_support_iff,a]
  refine ⟨i,l,b,y.trans ?_⟩
  rw [←eq,mask,sum_insert (by simp;omega),sum_insert (by simp;omega),sum_singleton,add_assoc]

theorem monoRef {D : ℕ} (le : i≤D) : reflect D (X^i:ZP) = X^(D-i) := by
  ext k
  rw [coeff_reflect, coeff_X_pow,coeff_X_pow]
  rw [show revAt D k=(if k≤D then D-k else k) by
    split
    · exact revAt_le (by omega)
    · exact revAt_eq_self_of_lt (by omega)]
  split_ifs <;> omega

theorem prod3 {D : ℕ} (h : s+t≤D) (e : s≤i) (r : i≤D-t)
    (eq : V=X^s+X^i+X^(D-t)) :
    V*reflect D V =
    (X^(s+t)+X^D+X^(D+(D-t-s))) + X^D + X^D +
      (1+X^(D-t-s))*(X^(i+t)+X^(s+(D-i))) := by
  rw [eq,reflect_add,reflect_add,monoRef (show s≤D by omega),monoRef (show i≤D by omega),
      monoRef (Nat.sub_le _ _),Nat.sub_sub_self (show t≤D by omega)]
  simp only [add_mul,mul_add,one_mul,←pow_add]
  simp only [show i+(D-s)=D-t-s+(i+t) by omega,show D-t+(D-i)=D-t-s+(s+(D-i)) by omega,
    show D-t+(D-s)=D+(D-t-s) by omega,show s+(D-s)=D by omega,
    show i+(D-i)=D by omega,show D-t+t=D by omega]
  ring

namespace Bridge
variable (d : Bridge U V R W)
include d
theorem small (hs : First s V) (ht : First t W) (st : s<t) : 3≤V.support.card := by
  obtain ⟨k,p,_,ne,e1,e2,_⟩ := d.rooted hs ht st
  rcases d.f.raw.hv (s+k) with z|z
  · have e : W.coeff (t+k)=1 := (d.h.raw.hv _).resolve_left (by omega)
    rw [←d.size]
    exact (card_eq_three.mpr ⟨_,_,_,show t≠t+k by omega,show t≠W.natDegree by omega,e2.ne,rfl⟩).symm.le.trans
      (card_le_card (mems ht e (by omega) e2))
  exact (card_eq_three.mpr ⟨_,_,_,show s≠s+k by omega,show s≠V.natDegree by omega,e1.ne,rfl⟩).symm.le.trans
    (card_le_card (mems hs z (by omega) e1))

theorem turn (hs : First s V) (ht : First t W) (st : s<t) (c : V.support.card=3) :
    W=reflect U.natDegree V ∧ R=reflect U.natDegree U := by
  obtain ⟨m,h,i,f⟩ := threePos hs d.f.raw.hv c
  obtain ⟨l,h',i',f'⟩ := threePos ht d.h.raw.hv (d.size.trans c)
  obtain ⟨k,_,_,ne,_⟩ := d.rooted hs ht st
  have a := d.width ht
  have b := d.rev.width hs
  rw [d.deg] at b
  rw [show V.natDegree=U.natDegree-t by omega] at f
  rw [show W.natDegree=U.natDegree-s by omega] at f'
  have p := d.corr
  rw [prod3 (s:=s) (t:=t) (by omega) h.le (by omega) f,
    prod3 (s:=t) (t:=s) (by omega) h'.le (by omega) f',
    show U.natDegree-s-t=U.natDegree-t-s by omega,Nat.add_comm t s, add_right_inj] at p
  have nz : 1+(X:ZP)^(U.natDegree-t-s)≠0 := by
    intro z
    have q := congrArg (Polynomial.eval 1) z
    simp at q
  have r := mul_left_cancel₀ nz p
  have e := congrArg (fun H : ZP => H.coeff (m+t)) r
  simp only [coeff_add,coeff_X_pow,if_pos rfl] at e
  have lm : l+s≠m+t := by
    intro l0
    rw [f,f'] at ne
    simp only [coeff_add,coeff_X_pow] at ne
    split_ifs at ne <;> omega
  have z : l=U.natDegree-m := by split_ifs at e <;> omega
  have eq : W=reflect U.natDegree V := by
    rw [f,f',reflect_add,reflect_add,monoRef (by omega),monoRef (by omega),
      monoRef (by omega),Nat.sub_sub_self (by omega),z]
    ring
  exact ⟨eq,d.transfer eq⟩
end Bridge

theorem minimum {a : ℝ} {B : RP} (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3) :
    3≤V.support.card := by
  obtain ⟨X,Y,R,W,s,t,⟨d⟩,hs,ht,st,e⟩ := orient c deg
  exact (d.small hs ht st).trans e.le
end G105
#check G105.minimum
#print axioms G105.minimum
#check G105.Bridge.turn
#print axioms G105.Bridge.turn
