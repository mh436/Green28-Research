import Cube103
/- Nonnegativity on a projective half-line and a subdivided unit interval. -/
namespace G103
variable {a : ℝ}
structure Cone where
  c : K
  d : K
  e : K

namespace Cone
noncomputable def val (a : ℝ) (f : Cone) (x y : ℝ) :=
  f.c.val a*x^2 + f.d.val a*x*y + f.e.val a*y^2
def good (f : Cone) := f.c.ok && f.e.ok &&
  (f.d.ok || (((K.ofZ 4).times (f.c.times f.e)).sub (f.d.times f.d)).ok)

theorem safe (h : Root a) {f : Cone} (ok : f.good = true) {x y : ℝ}
    (hx : 0 ≤ x) (hy : 0 ≤ y) : 0 ≤ f.val a x y := by
  simp only [good,Bool.and_eq_true,Bool.or_eq_true] at ok
  obtain ⟨⟨hc,he⟩,hd⟩ := ok
  have cp := K.cert h hc
  have ep := K.cert h he
  have easy : 0 ≤ f.d.val a → 0 ≤ f.val a x y := fun z =>
    add_nonneg (add_nonneg (mul_nonneg cp (sq_nonneg _)) (mul_nonneg (mul_nonneg z hx) hy))
      (mul_nonneg ep (sq_nonneg _))
  rcases hd with hd|hd
  · exact easy (K.cert h hd)
  · have det := K.cert h hd
    simp only [K.v_sub,K.v_times h,K.v_ofZ] at det
    norm_num at det
    rcases cp.eq_or_lt with e|p
    · rw [← e] at det
      apply easy
      nlinarith only [det]
    · apply nonneg_of_mul_nonneg_left _ (show 0 < 4*f.c.val a by linarith only [p])
      unfold val
      linarith only [mul_nonneg (sub_nonneg.mpr det) (sq_nonneg y),sq_nonneg (2*f.c.val a*x+f.d.val a*y)]

def add (f g : Cone) : Cone := ⟨f.c.plus g.c,f.d.plus g.d,f.e.plus g.e⟩
def dbl (f : Cone) := f.add f
theorem va (x y : ℝ) (f g : Cone) : (f.add g).val a x y = f.val a x y + g.val a x y := by
  simp only [val,add,K.v_plus];ring
theorem vd (x y : ℝ) (f : Cone) : f.dbl.val a x y = 2*f.val a x y := by
  simp only [dbl,va];ring
end Cone

structure Strip where
  l : Cone
  m : Cone
  r : Cone

namespace Strip
noncomputable def val (a : ℝ) (p : Strip) (x y t : ℝ) :=
  p.l.val a x y*(1-t)^2 + 2*p.m.val a x y*t*(1-t) + p.r.val a x y*t^2
def mid (p : Strip) := (p.l.add p.m.dbl).add p.r
def left (p : Strip) : Strip := ⟨p.l.dbl.dbl,(p.l.add p.m).dbl,p.mid⟩
def right (p : Strip) : Strip := ⟨p.mid,(p.m.add p.r).dbl,p.r.dbl.dbl⟩
def trivialOK (p : Strip) := p.l.good && p.m.good && p.r.good
def good : ℕ → Strip → Bool
| 0, p => p.trivialOK
| n+1, p => p.trivialOK || (good n p.left && good n p.right)

theorem safe0 (h : Root a) {p : Strip} (ok : p.trivialOK = true) {x y t : ℝ}
    (hx : 0 ≤ x) (hy : 0 ≤ y) (ht : 0 ≤ t) (ht' : t ≤ 1) : 0 ≤ p.val a x y t := by
  simp only [trivialOK,Bool.and_eq_true] at ok
  unfold val
  exact add_nonneg (add_nonneg
    (mul_nonneg (Cone.safe h ok.1.1 hx hy) (sq_nonneg _))
    (mul_nonneg (mul_nonneg (mul_nonneg (by norm_num) (Cone.safe h ok.1.2 hx hy)) ht)
      (sub_nonneg.mpr ht'))) (mul_nonneg (Cone.safe h ok.2 hx hy) (sq_nonneg _))

theorem safe (h : Root a) {n : ℕ} {p : Strip} (ok : p.good n = true) {x y t : ℝ}
    (hx : 0 ≤ x) (hy : 0 ≤ y) (ht : 0 ≤ t) (ht' : t ≤ 1) : 0 ≤ p.val a x y t := by
  induction n generalizing p t with
  | zero => exact safe0 h ok hx hy ht ht'
  | succ n ih =>
    simp only [good,Bool.or_eq_true,Bool.and_eq_true] at ok
    rcases ok with ok|⟨L,R⟩
    · exact safe0 h ok hx hy ht ht'
    rcases le_total (2*t) 1 with le|ge
    · have eq : p.left.val a x y (2*t) = 4*p.val a x y t := by
        simp only [val,left,mid,Cone.va,Cone.vd];ring
      have r := ih L (show 0 ≤ 2*t by linarith) le
      linarith only [eq,r]
    · have eq : p.right.val a x y (2*t-1) = 4*p.val a x y t := by
        simp only [val,right,mid,Cone.va,Cone.vd];ring
      have r := ih R (sub_nonneg.mpr ge) (by linarith)
      linarith only [eq,r]
end Strip
end G103
