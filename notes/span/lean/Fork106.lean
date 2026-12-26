import Digit106

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}

variable {l b : ℕ}
structure Far (s t k l : ℕ) (U V R W : ZP) : Prop where
  c : Cut s t U V R W (2*t+k)
  pos : 0<k
  long : 2*t+k<l
  agree : Low (2*t+k+1) (R-U)
  dim : U.natDegree=s+t+k+l

def triple (s i m : ℕ) : ZP := X^s+X^(s+i)+X^(s+m)
theorem triple_at (s i m j : ℕ) :
    (triple s i m).coeff (s+j)= (if j=0 then 1 else 0)+(if i=j then 1 else 0)+(if m=j then 1 else 0) := by
  simp only [triple,coeff_add,coeff_X_pow]
  split_ifs <;> omega

theorem devat (U V : ZP) (s j : ℕ) :
    (dev s U V).coeff (s+j)=V.coeff (s+j)-U.coeff j := by
  rw [dev,coeff_sub,mul_comm,coeff_mul_X_pow',if_pos (by omega),Nat.add_sub_cancel_left]

theorem value (U V : ZP) (s j : ℕ) :
    (err s U V).coeff (2*s+j)=V.coeff (s+j)-U.coeff j := by
  rw [errat (by omega),show 2*s+j-s=s+j by omega,Nat.add_sub_cancel_left]
theorem whenLow (f : Low (2*s+i) (err s U V)) (h : j<i) :
    U.coeff j=V.coeff (s+j) := by
  have q := f (2*s+j) (by omega)
  rw [value,sub_eq_zero] at q
  exact q.symm
theorem far_pre (f : Far s t k l U V R W) (j : ℕ) (h : j<2*t+k-2*s) :
    U.coeff j=V.coeff (s+j) := by
  have a := f.c.st
  exact whenLow (i:=2*t+k-2*s) (by rw [Nat.add_sub_of_le (show 2*s≤2*t+k by omega)];exact f.c.f) h

namespace Bridge
variable (d : Bridge U V R W)
include d
theorem half (c : Cut s t U V R W n) (r : reflect U.natDegree U=R)
    (small : U.natDegree≤2*n) (three : V.support.card=3) : False := by
  have pre := (d.exactAt c).2.2.2
  have j : ∀ i, i≤n → (reflect U.natDegree U).coeff i=U.coeff i := by
    intro i h
    rw [r]
    exact sub_eq_zero.mp (by rw [←coeff_sub];exact pre i (by omega))
  have sym : reflect U.natDegree U=U := by
    ext k
    by_cases l : k≤n
    · exact j k l
    by_cases h : k≤U.natDegree
    · have t := j (U.natDegree-k) (by omega)
      rw [coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self h] at t
      rw [coeff_reflect,revAt_le h,t]
    rw [coeff_reflect,revAt_eq_self_of_lt (by omega)]
  exact G103.three_light d.f.raw.pos d.f.cubic U V d.f.raw.hu d.f.raw.hv d.f.raw.u sym
    d.f.raw.dv three d.f.B (nz0 d.f.raw.b) d.f.raw.hb d.f.raw.bin

theorem fork (hs : First s V) (ht : First t W) (st : s<t) (three : V.support.card=3) :
    ∃ k l, Far s t k l U V R W ∧
      (V=triple s l (k+l) ∧ W=triple t k (k+l) ∨ V=triple s k (k+l) ∧ W=triple t l (k+l)) := by
  obtain ⟨n,c⟩ := cut (U:=U) (R:=R) hs ht st
  obtain ⟨w,r⟩ := d.turn hs ht st three
  have big : 2*n<U.natDegree := lt_of_not_ge (fun h => d.half c r.symm h three)
  have z := d.arrives c
  have lt := (errSign ht d.h.raw.hu d.h.raw.hv d.h.raw.u z).1
  have eq := (d.exactAt c).2.2.2
  let k := n-2*t
  let l := U.natDegree-s-t-k
  have kn : 2*t+k=n := by dsimp only [k];omega
  have dl : U.natDegree=s+t+k+l := by dsimp only [l];omega
  have h : Far s t k l U V R W := ⟨by rwa [kn],by omega,by omega,by rwa [kn],dl⟩
  have q := far_pre h k (by omega)
  have u := eq k (by omega)
  rw [coeff_sub] at u
  rw [←kn,value] at z
  obtain ⟨i,si,il,v⟩ := threePos hs d.f.raw.hv three
  have b := d.width ht
  rw [show V.natDegree=s+(k+l) by omega] at v
  rw [v,reflect_add,reflect_add,monoRef (by omega),monoRef (by omega),monoRef (by omega),
    show U.natDegree-(s+(k+l))=t by omega,show U.natDegree-s=t+(k+l) by omega] at w
  have opt : i=s+k ∨ i=s+l := by
    rw [v] at q
    rw [w] at z
    simp only [coeff_add,coeff_X_pow] at q z
    split_ifs at q z <;> omega
  refine ⟨k,l,h,?_⟩
  rcases opt with a|a
  · right
    rw [a] at v
    rw [show U.natDegree-i=t+l by omega] at w
    exact ⟨v,by rw [w];unfold triple;ring⟩
  left
  rw [a] at v
  rw [show U.natDegree-i=t+k by omega] at w
  exact ⟨v,by rw [w];unfold triple;ring⟩
end Bridge
end G105
