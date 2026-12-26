import Panel103
import Gap103
namespace G103.Algebra
variable {a : ℝ}

def realSteps : ℕ → Q → (Q → Bool) → Bool
| 0, M, post => post M
| _+1, [], _ => false
| j+1, (d,r)::T, post => d.pos && realSteps j (schur d T r) post

theorem realSteps_spec (h : Root a) {n : ℕ} {M : Q} {post : Q → Bool} (xs : List ℝ)
    {ys : List ℝ} (len : xs.length = n) (chk : realSteps n M post = true)
    (bad : qeval a M (xs++ys) < 0) : ∃ S, post S = true ∧ qeval a S ys < 0 := by
  induction n generalizing xs M with
  | zero =>
    cases xs with
    | nil => exact ⟨M,chk,bad⟩
    | cons _ _ => simp at len
  | succ n ih =>
    cases M with
    | nil => simp [realSteps] at chk
    | cons p T =>
      obtain ⟨d,r⟩ := p
      simp only [realSteps,Bool.and_eq_true] at chk
      cases xs with
      | nil => simp at len
      | cons x xs =>
        exact ih xs (by simpa using len) chk.2 (eliminate (x:=x) (xs:=xs++ys) h chk.1 bad)

local notation "Z" => K.zero
local notation "I" => K.one

def lw : Lin := [Z,Z,I,Z,Z,Z,Z]
def ly : Lin := [Z,Z,Z,I,Z,Z,Z]
def top (z : ℤ) : Lin := [Z,Z,Z,Z,Z,Z,(K.ofZ z).times K.inv]
def lit (j : ℤ) : List Lin :=
  [[Z,Z,Z,Z,Z,Z,I],[Z,Z,Z,Z,Z,Z,I],[Z,Z,Z,Z,Z,Z,K.ofZ j],
   [Z,Z,Z,Z,Z,I,Z],[Z,Z,Z,Z,I,Z,Z],ly,lw,[Z,I,Z,Z,Z,Z,Z],[I,Z,Z,Z,Z,Z,Z]]
def extra (cap : Bool) (n : ℕ) :=
  add (pTerm n ly (top (-2))) (if cap then pTerm n lw (top (-3)) else [])
def litTest (cap : Bool) (n R depth : ℕ) (M : Q) (j : ℤ) : Bool :=
  let S := pull M (lit j)
  realSteps 2 S fun B =>
    realSteps 4 (add S (extra cap n)) fun T =>
      sweep R 2 T (tile cap depth B)

theorem lit_act (j A P : ℤ) (y w η ω : ℝ) :
    act a (lit j) [ω,η,w,y,P,A,1] = [1,1,(j:ℝ),A,P,y,w,η,ω] := by
  simp [act,lit,lin,hd,lw,ly]

theorem extra_ok (h : Root a) {cap : Bool} (n : ℕ) (A P : ℤ) (y w η ω : ℝ)
    (hy : 0 ≤ y) (hy' : y ≤ 1+a^2) (hw : 0 ≤ w)
    (hw' : cap = true → 2*w ≤ 3*(1+a^2)) :
    qeval a (extra cap n) [ω,η,w,y,P,A,1] ≤ 0 := by
  rw [extra,add_eval h]
  apply add_nonpos
  · rw [pTerm_eval h]
    simp [ly,lin,hd,top,K.v_times h]
    apply mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _)
    linarith only [mul_nonpos_of_nonneg_of_nonpos hy (sub_nonpos.mpr hy')]
  · split
    · rename_i e
      rw [pTerm_eval h]
      simp [lw,lin,hd,top,K.v_times h]
      apply mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _)
      linarith only [mul_nonpos_of_nonneg_of_nonpos hw (sub_nonpos.mpr (hw' e))]
    · simp [qeval]

theorem lit_ok (h : Root a) {cap : Bool} {n R depth : ℕ} {M : Q} {j : ℤ}
    (chk : litTest cap n R depth M j = true)
    (A P : ℤ) (y w η ω : ℝ)
    (hy : 0 ≤ y) (hy' : y ≤ 1+a^2) (hw : 0 ≤ w)
    (hw' : cap = true → 2*w ≤ 3*(1+a^2)) :
    0 ≤ qeval a M [1,1,(j:ℝ),A,P,y,w,η,ω] := by
  rw [← lit_act,← pull_eval h]
  by_contra! bad
  let S := pull M (lit j)
  have less : qeval a (add S (extra cap n)) [ω,η,w,y,P,A,1] < 0 := by
    rw [add_eval h]
    exact add_neg_of_neg_of_nonpos bad (extra_ok h n A P y w η ω hy hy' hw hw')
  unfold litTest at chk
  dsimp only at chk
  obtain ⟨B,chk',bad'⟩ := realSteps_spec (ys:=[w,y,P,A,1]) h [ω,η] rfl chk bad
  obtain ⟨T,chk'',bad''⟩ := realSteps_spec (ys:=re [P,A,1]) h [ω,η,w,y] rfl chk'
    (by simpa [re,S] using less)
  have pass := sweep_spec h [P,A] rfl chk'' bad''
  have ok := tile_ok h pass hy hy' hw hw'
  apply (not_lt.mpr ok)
  simpa [re] using bad'
end G103.Algebra
