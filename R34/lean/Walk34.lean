import Letters34

noncomputable section
open Polynomial
namespace Green28R34

/-- Exclude a first off-grid quotient coefficient after n quiet steps. -/
def clearGap (t : Row) (cs : List ℤ) : ℕ → List Letter → Bool
  | 0, h => (alphabet t).all fun z =>
      if localOK t cs h z && nextOK t cs h z then delta cs h z == 0 else true
  | n+1, h => (alphabet t).all fun z =>
      if localOK t cs h z && (delta cs h z == 0)
      then clearGap t cs n (z::h) else true

def closeAxis (t : Row) : ℕ → List ℤ → List Letter → Bool
  | 0, _, _ => false
  | n+1, cs, h => (alphabet t).all fun z =>
      if localOK t cs h z && nextOK t cs h z then
        let ds := cs ++ [delta cs h z]
        clearGap t ds ds.length [] && closeAxis t n ds (z::h)
      else true

def screen (t : Row) (depth : ℕ) : Bool :=
  clearGap t [1] 1 [] && closeAxis t depth [1] [touch,origin]

variable {t : Row}

theorem Trace.gap (a : Trace t) {r : ℕ} (hr : r < a.p) (pos : 0 < r)
    (cs : List ℤ) (n j : ℕ)
    (s : State a.b (mask a.p cs) (r+(j+n)*a.p))
    (g : clearGap t cs n (history a.L a.p r j) = true) :
    (a.b.V - mask a.p cs * a.b.U).coeff (r+(j+n)*a.p) = 0 := by
  induction n generalizing j with
  | zero =>
    rw [clearGap] at g
    have h := List.all_eq_true.mp g _ (a.legal (r+j*a.p) (by omega))
    obtain ⟨e,b,c⟩ := a.observation (j:=j) hr cs s
    simp only [b,c,Bool.true_and, if_true, beq_iff_eq] at h
    exact e.trans h
  | succ n ih =>
    have lt : r+j*a.p < r+(j+(n+1))*a.p := by
      rw [Nat.add_mul, Nat.succ_mul]
      omega
    have sj : State a.b (mask a.p cs) (r+j*a.p) := fun i hi => s i (lt_trans hi lt)
    obtain ⟨e,b,_⟩ := a.observation (j:=j) hr cs sj
    have ep := e.symm.trans (s _ lt)
    rw [clearGap] at g
    have h := List.all_eq_true.mp g _ (a.legal (r+j*a.p) (by omega))
    simp only [b,ep, beq_self_eq_true, Bool.true_and, if_true] at h
    rw [show j+(n+1)=j+1+n by omega] at s ⊢
    exact ih (j+1) s h

theorem Trace.interval (a : Trace t) {cs : List ℤ}
    (s : State a.b (mask a.p cs) (cs.length*a.p+1))
    (g : clearGap t cs cs.length [] = true) :
    State a.b (mask a.p cs) ((cs.length+1)*a.p) := by
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro hi
    by_cases h : i < cs.length*a.p+1
    · exact s i h
    let _resid := i-cs.length*a.p
    rw [Nat.succ_mul] at hi
    have E : _resid+(0+cs.length)*a.p = i := by dsimp [_resid]; rw [zero_add]; omega
    have L : State a.b (mask a.p cs) (_resid+(0+cs.length)*a.p) := by
      rw [E]
      exact fun k hk => ih k hk (lt_trans hk (by rw [Nat.succ_mul]; exact hi))
    have H := a.gap (r:=_resid) (by dsimp [_resid]; omega) (by dsimp [_resid]; omega) cs cs.length 0 L g
    rw [E] at H
    exact H

theorem Trace.axis (a : Trace t) (n : ℕ) (cs : List ℤ)
    (s : State a.b (mask a.p cs) ((cs.length+1)*a.p))
    (c : closeAxis t n cs (history a.L a.p 0 (cs.length+1)) = true) : False := by
  induction n generalizing cs with
  | zero => simp [closeAxis] at c
  | succ n ih =>
    let j := cs.length+1
    let i := 0+j*a.p
    let h := history a.L a.p 0 j
    let z := a.L i
    let _inc := delta cs h z
    have e : i = (cs.length+1)*a.p := zero_add _
    have hi : 0 < i := by
      rw [e]; exact Nat.mul_pos (by omega) a.hp
    have si : State a.b (mask a.p cs) i := e.symm ▸ s
    obtain ⟨ed,b,g⟩ := a.observation (j:=j) a.hp cs si
    rw [closeAxis] at c
    have next := List.all_eq_true.mp c _ (a.legal i hi)
    change (if localOK t cs h z && nextOK t cs h z then
      clearGap t (cs++[_inc]) (cs++[_inc]).length [] &&
      closeAxis t n (cs++[_inc]) (z::h) else true) = true at next
    change localOK t cs h z = true at b
    change nextOK t cs h z = true at g
    simp only [b,g,Bool.true_and, if_true, Bool.and_eq_true] at next
    have step := advance si e _inc ed.symm
    have eq : (cs++[_inc]).length*a.p = i := by simp [e]
    apply ih (cs++[_inc]) (a.interval (by rw [eq]; exact step) next.1)
    rw [show (cs++[_inc]).length = j by simp [j], history]
    exact next.2

theorem screen_sound (a : Trace t) (n : ℕ) (test : screen t n = true) : False := by
  simp only [screen, Bool.and_eq_true] at test
  obtain ⟨g,c⟩ := test
  have s : State a.b (mask a.p []) a.p := by
    unfold State
    simpa [mask] using a.quiet
  have e : (a.b.V - mask a.p [] * a.b.U).coeff a.p = 1 := by
    simp [mask,a.v,a.first,touch]
  have h := advance s (by simp) 1 e.symm
  have step : State a.b (mask a.p [1]) (([1] : List ℤ).length*a.p+1) := by
    simpa using h
  apply a.axis n [1] (a.interval step g)
  change closeAxis t n [1] (history a.L a.p 0 (1+1)) = true
  simpa [history,a.first,a.start] using c

end Green28R34
