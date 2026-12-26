import Sweep103
namespace G103.Algebra
variable {a : ℝ}

def pTerm (n : ℕ) (u v : Lin) : Q :=
  qscale (K.ofZ n) (add (sqform (K.ofZ 4) u) (cross u v))
theorem pTerm_eval (h : Root a) (n : ℕ) (u v : Lin) (xs : List ℝ) :
    qeval a (pTerm n u v) xs = n*(4*(lin a u xs)^2+2*lin a u xs*lin a v xs) := by
  rw [pTerm,scale_eval h,add_eval h,sq_eval h,cross_eval h,K.v_ofZ,K.v_ofZ]
  norm_num

local notation "Z" => K.zero
local notation "I" => K.one
local notation "B" => K.inv
local notation "D" => (K.root.plus K.inv)
def gW : Lin := [B,K.root.neg,I,Z,Z,Z]
def gap (j : ℤ) : List Lin := [
  [Z,Z,Z,Z,Z,I],[],[Z,Z,Z,Z,Z,K.ofZ j],
  [Z,Z,Z,Z,I,Z],[Z,Z,Z,I,Z,Z],[],gW,
  [Z,D,(I).plus D,Z,(D).neg,(B).times (K.ofZ j)],
  [(B).neg,(D).neg,Z,B,Z,Z]]
def capW : Lin := [Z,Z,Z,Z,Z,((K.ofZ (-3)).times B)]

theorem gap_act (h : Root a) (j A P v t k : ℤ) :
    act a (gap j) (re [k,t,v,P,A,1]) =
    [1,0,(j:ℝ),A,P,0,
      (v:ℝ)-a*t+(1+a^2)*k,
      (v:ℝ)-(a+(1+a^2))*((A:ℝ)-v-t)+(1+a^2)*j,
      -a*t+(1+a^2)*((P:ℝ)-t-k)] := by
  simp [gap,gW,act,re,lin,hd,K.v_times h]
  refine ⟨?_,?_,?_⟩ <;> ring

def gapFin (cap : Bool) (M : Q) (xs : List ℤ) : Bool :=
  let w := lval gW xs
  (zz M xs).ok || w.neg.pos || (cap && ((w.plus w).sub ((K.ofZ 3).times B)).pos)

def gapTest (cap : Bool) (n R : ℕ) (M : Q) (j : ℤ) : Bool :=
  let S := pull M (gap j)
  sweep R 5 (if cap then add S (pTerm n gW capW) else S) (gapFin cap S)

theorem gap_ok (h : Root a) {cap : Bool} {n R : ℕ} {M : Q} {j : ℤ}
    (checked : gapTest cap n R M j = true) (A P v t k : ℤ)
    (hw : 0 ≤ (v:ℝ)-a*t+(1+a^2)*k)
    (bound : cap = true → 2*((v:ℝ)-a*t+(1+a^2)*k) ≤ 3*(1+a^2)) :
    0 ≤ qeval a M [1,0,(j:ℝ),A,P,0,(v:ℝ)-a*t+(1+a^2)*k,
      (v:ℝ)-(a+(1+a^2))*((A:ℝ)-v-t)+(1+a^2)*j,-a*t+(1+a^2)*((P:ℝ)-t-k)] := by
  rw [← gap_act h,← pull_eval h]
  by_contra! bad
  let xs : List ℤ := [k,t,v,P,A,1]
  let S := pull M (gap j)
  have w : lin a gW (re xs) = (v:ℝ)-a*t+(1+a^2)*k := by
    simp [gW,xs,re,lin,hd];ring
  have less : qeval a (if cap then add S (pTerm n gW capW) else S) (re xs) < 0 := by
    split
    · rename_i e
      rw [add_eval h,pTerm_eval h,w]
      have v' : lin a capW (re xs) = -3*(1+a^2) := by simp [xs,capW,re,lin,hd,K.v_times h]
      rw [v']
      apply lt_of_le_of_lt _ bad
      apply add_le_of_nonpos_right
      apply mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _)
      linarith only [mul_nonpos_of_nonneg_of_nonpos hw (sub_nonpos.mpr (bound e))]
    · exact bad
  have ans : gapFin cap S xs = true :=
    sweep_spec (R:=R) (post:=gapFin cap S) h [k,t,v,P,A] rfl checked less
  simp only [gapFin,Bool.or_eq_true,Bool.and_eq_true] at ans
  rcases ans with (yes|neg)|⟨hc,gt⟩
  · have hh := K.cert h yes
    rw [zz_spec h] at hh
    exact (not_lt.mpr hh) bad
  · have hh := K.certPos h neg
    rw [K.v_neg,lval_spec h,w] at hh
    exact (not_lt.mpr hw) (neg_pos.mp hh)
  · have hh := K.certPos h gt
    rw [K.v_sub,K.v_plus,K.v_times h,K.v_ofZ,K.v_inv,lval_spec h,w] at hh
    norm_num at hh
    linarith only [hh,bound hc]
end G103.Algebra
