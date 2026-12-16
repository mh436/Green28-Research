import Tight37

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17
open Green28R27 Green28R28 Green28R29 Green28R31
namespace Green28R37

/-- The only possible exact square in the two-contact mass estimate
    would give mass deficiency one on each side. -/
theorem square_center {r c s : ℕ} {x y : ℝ}
    (rx : x<r) (cy : y<c) (pos : 0≤x+y)
    (upper : x+y+2≤(r:ℝ)+c) (prod : x*y=(s:ℝ))
    (tight : ((r:ℝ)+c-2)^2≤4*s) : x+1=r ∧ y+1=c := by
  have le : x+y≤(r:ℝ)+c-2 := by linarith
  have sq := mul_self_le_mul_self pos le
  have same : x=y := by
    by_contra ne
    nlinarith only [sq,tight,prod,sq_pos_of_ne_zero (sub_ne_zero.mpr ne)]
  have full : x+y=(r:ℝ)+c-2 := by
    by_contra ne
    have a := lt_of_le_of_ne le ne
    have b : 0<(r:ℝ)+c-2+(x+y) := by linarith
    rw [←same] at prod
    have w := mul_pos (sub_pos.mpr a) b
    rw [←same] at w
    nlinarith only [w,tight,prod]
  have off (u v : ℕ) (shift : ((v:ℝ)=(u:ℝ)+1))
      (e : x+y=(u:ℝ)+v-2) : False := by
    have a : 2*x=2*(u:ℝ)-1 := by linarith
    have b := congrArg (fun z : ℝ=>z^2) a
    dsimp only at b
    have z : 4*(s:ℝ)+4*u=4*u*(u:ℝ)+1 := by rw [←same] at prod; nlinarith only [prod,b]
    have n : 4*s+4*u=4*u*u+1 := by exact_mod_cast z
    rw [Nat.mul_assoc 4 u u] at n
    omega
  rcases lt_trichotomy r c with h|h|h
  · have l : (c:ℝ)<r+2 := by linarith
    have ll : c<r+2 := by exact_mod_cast l
    exact (off r c (by exact_mod_cast (show c=r+1 by omega)) full).elim
  · subst c;constructor <;> linarith
  have l : (r:ℝ)<c+2 := by linarith
  have ll : r<c+2 := by exact_mod_cast l
  exact (off c r (by exact_mod_cast (show r=c+1 by omega)) (by linarith)).elim

/-- Arbitrary normalized size, no external coverage. -/
theorem strict_square {A B : Poly} (H : Normalized A B)
    (a : 2≤(fracs A).card) (b : 2≤(fracs B).card) :
    4*((A*B).support.card:ℝ)<((A.support.card:ℝ)+B.support.card-2)^2 := by
  have nn (P : Poly) (nonneg : Nonneg P) : 0≤P.eval 1 := by
    rw [eval_weights]
    exact add_nonneg (Nat.cast_nonneg _) (sum_nonneg (fun i _=>nonneg i))
  by_contra! tight
  have prod : A.eval 1*B.eval 1=((A*B).support.card:ℝ) := by
    rw [binary_mass H.bits,Polynomial.eval_mul]
  obtain ⟨m,n⟩ := square_center (strict_mass H.ua a) (strict_mass H.ub b)
    (add_nonneg (nn A H.ha) (nn B H.hb)) (combined_deficit H a b) prod tight
  exact no_balanced H a b m n

/-- Raw shifted factors of any degree. R29 rules out singleton
    fractional supports throughout this application. -/
theorem strict_support {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (size : (A*B).support.card≤25) (bad : ¬(Binary A ∧ Binary B)) :
    4*((A*B).support.card:ℝ)<((A.support.card:ℝ)+B.support.card-2)^2 := by
  obtain ⟨P,Q,H,np,nq,l,r,eq⟩ := arranged ma mb ha hb bits bad
  obtain ⟨x,y⟩ := no_single_through_25 H.ma H.mb H.ha H.hb H.bits (eq.trans_le size)
  rw [strict_eq H.mb H.ha H.hb H.bits] at x
  rw [strict_eq H.ma H.hb H.ha (by rw [mul_comm];exact H.bits : Binary (Q*P))] at y
  obtain ⟨_,_,a⟩ := large_side H.ma H.a0 np x
  obtain ⟨_,_,b⟩ := large_side H.mb H.b0 nq y
  have less := strict_square H a b
  have count : P.support.card+Q.support.card=A.support.card+B.support.card := by omega
  rw [eq,←Nat.cast_add,count,Nat.cast_add] at less
  exact less

/-- At 25 terms a nonbinary factorization must use at least 13 inputs. -/
theorem twelve_at_25 {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (size : (A*B).support.card=25) (small : A.support.card+B.support.card≤12) :
    Binary A ∧ Binary B := by
  by_contra bad
  have less := strict_support ma mb ha hb bits size.le bad
  have total : (A.support.card:ℝ)+B.support.card≤12 := by exact_mod_cast small
  rw [size] at less
  norm_num at less
  nlinarith only [less,total,Nat.cast_nonneg (α:=ℝ) A.support.card,Nat.cast_nonneg (α:=ℝ) B.support.card,
    mul_nonneg (sub_nonneg.mpr total) (show 0≤(A.support.card:ℝ)+B.support.card+8 by positivity)]

end Green28R37
