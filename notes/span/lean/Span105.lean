import Arrival105
import Both105

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}

theorem existsFirst (b : Bits V) (v : V.coeff 0=0) (nv : V≠0) : ∃ s, First s V := by
  obtain ⟨s,h,l⟩ := first_one b nv
  exact ⟨s, Nat.pos_of_ne_zero (by intro e;rw [e,v] at h;contradiction),h,l⟩

theorem gapTop {D : ℕ} (v : Bits V) (nv : V≠0) (le : V.natDegree≤D)
    (e : First t (reflect D V)) : V.natDegree+t=D := by
  have h := e.at_s
  have d := (le_natDegree_of_ne_zero (h.trans_ne one_ne_zero)).trans (reflected_le le)
  rw [coeff_reflect,revAt_le d] at h
  have b := le_natDegree_of_ne_zero (h.trans_ne one_ne_zero)
  have w : t≤D-V.natDegree := by
    by_contra! r
    have m := e.low _ r
    rw [coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self le,(mono_of_bit v nv).coeff_natDegree] at m
    exact one_ne_zero m
  omega

theorem unique {a : ℝ} {B : RP} (c : Input a U V B) (h : Input a R W B)
    (ind : Indep a) (root : a^3+a=1) (hs : First s V) (ht : First t W) : s=t := by
  have aux {X Y : ZP} {i : ℕ} (f : Input a X Y B) (e : First i Y) :
      B.coeff i=1-a ∧ ∀ j, j<i → B.coeff j=0 ∨ B.coeff j=1 := by
    have rel : a^3-((0:ℤ):ℝ)*a^2+((1:ℤ):ℝ)*a+((-1:ℤ):ℝ)=0 := by push_cast;linarith
    have eq := as_int f.bin
    obtain ⟨b⟩ := mkTable rel ind (mono_of_bit f.hu (nz0 f.u)) f.dv eq
    have z := congrArg (fun P : RP => P.coeff 0) eq
    simp only [coeff_mul_zero,f.a0,f.b,one_mul,lift_coeff] at z
    obtain ⟨low,_,bp⟩ := np b f (by exact_mod_cast z.symm) e.at_s e.low e.pos
    refine ⟨bp,?_⟩
    intro j ji
    have g := low j ji
    rw [coeff_sub,sub_eq_zero,lift_coeff] at g
    have u := f.bound j
    have l := f.hb j
    rw [g] at u l ⊢
    norm_cast at *
    omega
  have y := aux c hs
  have z := aux h ht
  rcases lt_trichotomy s t with l|l|l
  · rcases z.2 _ l with g|g <;> linarith [y.1,c.pos,c.lt]
  · exact l
  rcases y.2 _ l with g|g <;> linarith [z.1,c.pos,c.lt]

namespace Bridge
variable (d : Bridge U V R W)
include d
theorem width (ht : First t W) : V.natDegree+t=U.natDegree := by
  have q := revin d.f.raw d.h.raw.hu d.h.raw.hv d.deg d.h.raw.u d.h.raw.v d.h.raw.nv
    d.h.raw.dv d.f.flip
  obtain ⟨k,z⟩ := existsFirst d.f.raw.reverse.hv d.f.raw.reverse.v d.f.raw.reverse.nv
  have h := unique d.f.raw.reverse q d.f.ind d.f.cubic z ht
  subst t
  exact gapTop d.f.raw.hv d.f.raw.nv d.f.raw.dv.le z
theorem size : W.support.card=V.support.card := by
  have z := congrArg (Polynomial.eval 1) d.corr
  simp only [eval_mul,eval_flip d.f.raw.dv.le,eval_flip (d.h.raw.dv.le.trans d.deg.le),
    sum_bits d.f.raw.hv,sum_bits d.h.raw.hv] at z
  have e : W.support.card*W.support.card=V.support.card*V.support.card := by exact_mod_cast z
  nlinarith
theorem different (hs : First s V) (ht : First t W) : s≠t := by
  rintro rfl
  have n : 0<d.f.B.coeff s := by rw [(d.f.b0 hs).2.2];exact sub_pos.mpr d.f.raw.lt
  have k := (d.f.raw.opposite d.twin n le_rfl hs.pos (by rw [Nat.sub_self,d.f.raw.b])).2
  change W.coeff s=0 at k
  rw [ht.at_s] at k
  exact one_ne_zero k

theorem rooted (hs : First s V) (ht : First t W) (st : s<t) :
    ∃ k, 0<k ∧ k+2*t≤5*s ∧ V.coeff (s+k)≠W.coeff (t+k) ∧
      s+k<V.natDegree ∧ t+k<W.natDegree ∧
      V.coeff (s+k)=U.coeff k ∧ Low (2*t+k+1) (R-U) := by
  obtain ⟨k,p,q,ne,eq,lo,_⟩ := d.distinguish hs ht st
  have e1 := d.width ht
  have e2 := d.rev.width hs
  rw [d.deg] at e2
  have a : s+k<V.natDegree := by
    by_contra! e
    rcases e.eq_or_lt with y|y
    · exact ne (by rw [←y,show t+k=W.natDegree by omega,(mono_of_bit d.f.raw.hv d.f.raw.nv).coeff_natDegree,
        (mono_of_bit d.h.raw.hv d.h.raw.nv).coeff_natDegree])
    exact ne (by rw [coeff_eq_zero_of_natDegree_lt y,coeff_eq_zero_of_natDegree_lt (show W.natDegree<t+k by omega)])
  exact ⟨k,p,q,ne,a,by omega,eq,lo⟩
end Bridge

theorem orient {a : ℝ} {B : RP} (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3) :
    ∃ X Y R W : ZP, ∃ s t : ℕ, Nonempty (Bridge X Y R W) ∧
      First s Y ∧ First t W ∧ s<t ∧ Y.support.card=V.support.card := by
  obtain ⟨R,W,⟨d⟩⟩ := build c (indep c.integral (c.degree deg)) (ratio c deg) (mask_bits _) (as_int c.bin)
  obtain ⟨s,hs⟩ := existsFirst c.hv c.v c.nv
  obtain ⟨t,ht⟩ := existsFirst d.h.raw.hv d.h.raw.v d.h.raw.nv
  rcases lt_or_gt_of_ne (d.different hs ht) with l|l
  · exact ⟨U,V,R,W,s,t,⟨d⟩,hs,ht,l,rfl⟩
  exact ⟨R,W,U,V,t,s,⟨d.rev⟩,ht,hs,l,d.size⟩
end G105
