import Row103

/- Partition the outer integer A during the exact enumeration in Sweep103.
   The interval and both infinite rays are still accounted for. -/
namespace G103.Algebra
namespace Zones109
variable {a : ℝ}
abbrev Gate := ℤ → Bool

def Covered (P : Gate → Bool) : Prop :=
  ∀ x : ℤ, ∃ mask, mask x = true ∧ P mask = true

def anchor : List ℤ → ℤ
  | [] => 0
  | [x] => x
  | _::y::ys => anchor (y::ys)

def filtered (gate : Gate) (j : ℕ) (post : Check) (ys : List ℤ) : Bool :=
  if j = 0 then (!gate (ys.headD 0)) || post ys else post ys

def route (gate : Gate) (R : ℕ) : ℕ → Q → Check → Bool
| 0, M, post => (zz M [1]).ok || post [1]
| _+1, [], _ => false
| j+1, (d,r)::T, post =>
    d.pos && route gate R j (schur d T r) (fun ys => step R d r T ys (filtered gate j post))

theorem route_spec {gate : Gate} (h : Root a) {R : ℕ} {j : ℕ} {M : Q} {post : Check} (xs : List ℤ)
    (len : xs.length = j) (take : xs ≠ [] → gate (anchor xs) = true)
    (chk : route gate R j M post = true)
    (bad : qeval a M (re (xs++[1])) < 0) : post (xs++[1]) = true := by
  induction j generalizing xs M post with
  | zero =>
    cases xs with
    | cons _ _ => simp at len
    | nil =>
      simp only [route,Bool.or_eq_true] at chk
      rcases chk with ok|ok
      · have cert := K.cert h ok
        rw [zz_spec h] at cert
        exact ((not_lt.mpr cert) bad).elim
      · exact ok
  | succ n ih =>
    cases M with
    | nil => simp [route] at chk
    | cons d T =>
      obtain ⟨d,r⟩ := d
      simp only [route,Bool.and_eq_true] at chk
      cases xs with
      | nil => simp at len
      | cons x xs =>
        have short := eliminate (x:=(x:ℝ)) (xs:=re (xs++[1])) h chk.1 bad
        have pick : xs ≠ [] → gate (anchor xs) = true := by
          intro ne
          have eq : anchor (x::xs) = anchor xs := by
            cases xs with
            | nil => contradiction
            | cons y ys => rfl
          rw [← eq]
          exact take (by simp)
        have sub := ih xs (by simpa using len) pick chk.2 short
        have ans := step_spec (x:=x) h chk.1 sub bad
        cases n with
        | succ n => exact ans
        | zero =>
          have nil : xs = [] := by simpa using len
          subst xs
          have yes : gate x = true := take (by simp)
          simpa [filtered,yes] using ans

end Zones109
end G103.Algebra
