import Pull103

/- Exact integer search. The cutoff is validated on both infinite rays. -/
namespace G103.Algebra
variable {a : ℝ}
abbrev Check := List ℤ → Bool

def ray (d t u : K) (n : ℤ) : Bool :=
  let k := K.ofZ n
  ((d.times k).plus t).ok &&
  ((((d.times k).plus (t.plus t)).times k).plus u).ok

theorem ray_spec (h : Root a) {d t u : K} {n : ℤ} {x : ℝ}
    (hd : 0 ≤ d.val a) (hcut : ray d t u n = true) (hx : (n:ℝ) ≤ x) :
    0 ≤ d.val a*x^2 + 2*x*t.val a + u.val a := by
  obtain ⟨h₁,h₂⟩ := Bool.and_eq_true _ _ |>.mp hcut
  have h₃ := K.cert h h₁
  have h₄ := K.cert h h₂
  simp only [K.v_plus,K.v_times h,K.v_ofZ] at h₃ h₄
  have v := mul_nonneg (sub_nonneg.mpr hx) h₃
  linarith only [h₄,v,mul_nonneg hd (sq_nonneg (x-n))]

def step (R : ℕ) (d : K) (r : Lin) (T : Q) (ys : List ℤ) (post : Check) : Bool :=
  let t := lval r ys
  let u := zz T ys
  ray d t u R && ray d t.neg u R &&
   (List.range (2*R+1)).all fun j =>
    let z : ℤ := j - (R:ℤ)
    let k := K.ofZ z
    ((((d.times k).plus (t.plus t)).times k).plus u).ok || post (z::ys)

theorem step_spec (h : Root a) {d : K} {r : Lin} {T : Q} {ys : List ℤ}
    {R : ℕ} {post : Check} {x : ℤ}
    (hd : d.pos = true) (chk : step R d r T ys post = true)
    (bad : qeval a ((d,r)::T) (re (x::ys)) < 0) : post (x::ys) = true := by
  simp only [step,Bool.and_eq_true] at chk
  obtain ⟨⟨right,left⟩,check⟩ := chk
  rw [show re (x :: ys) = (x:ℝ) :: re ys from rfl, qeval,
    ← lval_spec h, ← zz_spec h] at bad
  have hd' := (K.certPos h hd).le
  have up : x < (R:ℤ) := by
    by_contra! hu
    have v := ray_spec h hd' right (show ((R:ℤ):ℝ) ≤ (x:ℝ) by exact_mod_cast hu)
    exact (not_lt.mpr v) bad
  have low : -x < (R:ℤ) := by
    by_contra! hl
    have v := ray_spec h hd' left (show ((R:ℤ):ℝ) ≤ -(x:ℝ) by exact_mod_cast hl)
    rw [K.v_neg] at v
    linarith only [v,bad]
  let j : ℕ := (x+(R:ℤ)).toNat
  have je : (j:ℤ)=x+(R:ℤ) := Int.toNat_of_nonneg (by omega)
  have hj : j ∈ List.range (2*R+1) := by rw [List.mem_range]; omega
  have w := List.all_eq_true.mp check j hj
  have he : (j:ℤ)-(R:ℤ)=x := by omega
  simp only [he,Bool.or_eq_true] at w
  rcases w with w|w
  · have trueAt := K.cert h w
    simp only [K.v_plus,K.v_times h,K.v_ofZ] at trueAt
    linarith only [trueAt,bad]
  · exact w

def sweep (R : ℕ) : ℕ → Q → Check → Bool
| 0, M, post => (zz M [1]).ok || post [1]
| _+1, [], _ => false
| j+1, (d,r)::T, post =>
    d.pos && sweep R j (schur d T r) (fun ys => step R d r T ys post)

theorem sweep_spec (h : Root a) {R : ℕ} {j : ℕ} {M : Q} {post : Check} (xs : List ℤ)
    (len : xs.length = j) (chk : sweep R j M post = true)
    (bad : qeval a M (re (xs++[1])) < 0) : post (xs++[1]) = true := by
  induction j generalizing xs M post with
  | zero =>
    cases xs with
    | cons _ _ => simp at len
    | nil =>
      simp only [sweep,Bool.or_eq_true] at chk
      rcases chk with ok|ok
      · have cert := K.cert h ok
        rw [zz_spec h] at cert
        exact ((not_lt.mpr cert) bad).elim
      · exact ok
  | succ n ih =>
    cases M with
    | nil => simp [sweep] at chk
    | cons d T =>
      obtain ⟨d,r⟩ := d
      simp only [sweep,Bool.and_eq_true] at chk
      cases xs with
      | nil => simp at len
      | cons x xs =>
        have short := eliminate (x:=(x:ℝ)) (xs:=re (xs++[1])) h chk.1 bad
        have sub := ih xs (by simpa using len) chk.2 short
        exact step_spec (x:=x) h chk.1 sub bad
end G103.Algebra
