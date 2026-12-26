import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/- Exact computation in the cubic basis used for the reflection scores. -/
namespace G103

structure Root (a : ℝ) : Prop where
  pos : 0 < a
  cubic : a^3 + a = 1

theorem cubic_incr {x y : ℝ} (hx : 0 ≤ x) (h : x ≤ y) : x^3+x ≤ y^3+y := by
  have hh := mul_self_le_mul_self hx h
  rw [pow_succ x 2,pow_succ y 2,sq,sq]
  exact add_le_add (mul_le_mul hh h hx (mul_self_nonneg _)) h

def scale : ℤ := 10^30
def lower : ℤ := 682327803828019327369483739711
def upper : ℤ := lower + 1

theorem isolate {a : ℝ} (h : Root a) :
    (lower:ℝ) / scale ≤ a ∧ a ≤ (upper:ℝ) / scale := by
  constructor
  · by_contra ht
    have f := cubic_incr h.pos.le (le_of_not_ge ht)
    rw [h.cubic] at f
    norm_num [lower,scale] at f
  · by_contra ht
    have f := cubic_incr (show 0 ≤ (upper:ℝ) / scale by norm_num [upper,lower,scale]) (le_of_not_ge ht)
    rw [h.cubic] at f
    norm_num [upper,lower,scale] at f

structure K where
  p : ℤ
  q : ℤ
  r : ℤ
deriving Repr

namespace K
def zero : K := ⟨0,0,0⟩
def one : K := ⟨1,0,0⟩
def root : K := ⟨0,1,0⟩
def inv : K := ⟨1,0,1⟩
def ofZ (n : ℤ) : K := ⟨n,0,0⟩
def plus (x y : K) : K := ⟨x.p+y.p, x.q+y.q, x.r+y.r⟩
def sub (x y : K) : K := ⟨x.p-y.p, x.q-y.q, x.r-y.r⟩
def neg (x : K) : K := ⟨-x.p,-x.q,-x.r⟩
def times (x y : K) : K :=
  let m := x.r*y.q+x.q*y.r
  let t := x.r*y.r
  ⟨x.p*y.p+m, x.p*y.q+x.q*y.p-m+t, x.p*y.r+x.q*y.q+x.r*y.p-t⟩

noncomputable def val (a : ℝ) (x : K) : ℝ := x.p + x.q * a + x.r * a^2
variable {a : ℝ}
@[simp] theorem v_zero : zero.val a = 0 := by simp [val,zero]
@[simp] theorem v_one : one.val a = 1 := by simp [val,one]
@[simp] theorem v_root : root.val a = a := by simp [val,root]
@[simp] theorem v_inv : inv.val a = 1+a^2 := by simp [val,inv]
@[simp] theorem v_ofZ (n : ℤ) : (ofZ n).val a = n := by simp [val,ofZ]
@[simp] theorem v_plus (x y : K) : (x.plus y).val a = x.val a + y.val a := by
  simp only [val,plus,Int.cast_add]; ring
@[simp] theorem v_sub (x y : K) : (x.sub y).val a = x.val a - y.val a := by
  simp only [val,sub,Int.cast_sub]; ring
@[simp] theorem v_neg (x : K) : x.neg.val a = -(x.val a) := by
  simp only [val,neg,Int.cast_neg]; ring
theorem v_times (h : Root a) (x y : K) : (x.times y).val a = x.val a * y.val a := by
  simp only [val,times,Int.cast_add,Int.cast_sub,Int.cast_mul]
  have h3 := h.cubic
  have h4 : a^4 = a - a^2 := by linarith only [congrArg (fun x : ℝ => a*x) h3]
  ring_nf
  ring_nf at h3
  -- Reduce powers of the defining root.
  have hh : a^3 = 1-a := by linarith
  try rw [h4,hh]
  try ring
def loAt (n : ℤ) : ℤ := if n<0 then upper else lower

def low (x : K) : ℤ :=
  x.p*scale^2 + x.q*loAt x.q*scale + x.r*(loAt x.r)^2

def ok (x : K) : Bool := decide (0 ≤ low x)
def pos (x : K) : Bool := decide (0 < low x)
def isZero (x : K) : Bool := (x.p == 0 && x.q == 0 && x.r == 0)
theorem ofZero {x : K} (hx : x.isZero = true) : x.val a = 0 := by
  simp [isZero] at hx
  rcases hx with ⟨⟨p,q⟩,r⟩
  simp [val,p,q,r]

theorem bounds (h : Root a) : (lower:ℝ) ≤ a * scale ∧ a * scale ≤ (upper:ℝ) := by
  have p : (0:ℝ) < scale := by norm_num [scale]
  exact ⟨(div_le_iff₀ p).mp (isolate h).1, (le_div_iff₀ p).mp (isolate h).2⟩

theorem loSpec (h : Root a) (x : K) :
    ((low x : ℤ) : ℝ) ≤ x.val a * (scale:ℝ)^2 := by
  obtain ⟨l,u⟩ := bounds h
  have p : (0:ℝ) < scale := by norm_num [scale]
  have q : (x.q:ℝ) * (loAt x.q:ℝ) * scale ≤ x.q * (a * scale) * scale := by
    apply mul_le_mul_of_nonneg_right _ p.le
    unfold loAt
    split
    · exact mul_le_mul_of_nonpos_left u (by exact_mod_cast le_of_lt ‹_›)
    · exact mul_le_mul_of_nonneg_left l (by exact_mod_cast le_of_not_gt ‹_›)
  have r : (x.r:ℝ) * (loAt x.r:ℝ)^2 ≤ x.r * (a * scale)^2 := by
    unfold loAt
    split
    · apply mul_le_mul_of_nonpos_left _ (by exact_mod_cast le_of_lt ‹_›)
      rw [sq,sq];exact mul_self_le_mul_self (mul_nonneg h.pos.le p.le) u
    · apply mul_le_mul_of_nonneg_left _ (by exact_mod_cast le_of_not_gt ‹_›)
      rw [sq,sq];exact mul_self_le_mul_self (by norm_num [lower]) l
  simp only [low,val,Int.cast_add,Int.cast_mul,Int.cast_pow]
  linarith only [q,r]

theorem cert (h : Root a) {x : K} (okx : x.ok = true) : 0 ≤ x.val a := by
  have v : (0:ℝ) ≤ (low x:ℝ) := by exact_mod_cast (of_decide_eq_true okx : 0 ≤ low x)
  exact nonneg_of_mul_nonneg_left (v.trans (loSpec h x)) (by norm_num [scale])
theorem certPos (h : Root a) {x : K} (okx : x.pos = true) : 0 < x.val a := by
  have v : (0:ℝ) < (low x:ℝ) := by exact_mod_cast (of_decide_eq_true okx : 0 < low x)
  exact pos_of_mul_pos_left (v.trans_le (loSpec h x)) (by norm_num [scale])

end K
end G103
