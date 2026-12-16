import Prefix34

noncomputable section
open Polynomial
namespace Green28R34

structure Row where
  l : ℤ
  m : ℤ
  k : ℤ
  x : ℤ
  y : ℤ
  z : ℤ
  d : ℤ
  e : ℤ
  f : ℤ

structure Letter where
  u : ℤ
  v : ℤ
  w : ℤ
  q : ℤ
  r : ℤ

def zeroL : Letter := ⟨0,0,0,0,0⟩
def origin : Letter := ⟨1,0,1,0,0⟩
def touch : Letter := ⟨0,1,1,1,0⟩

def alphabet (t : Row) : List Letter :=
  [zeroL, ⟨0,0,1,0,0⟩, ⟨0,0,1,1,0⟩, ⟨0,0,t.x,-t.y,t.z⟩, ⟨0,0,t.d,-t.e,t.f⟩,
   ⟨1,0,0,0,0⟩, ⟨0,1,0,0,0⟩, touch, ⟨0,1,t.x,-t.y,t.z⟩, ⟨0,1,t.d,-t.e,t.f⟩]

def D (t : Row) (z : Letter) := z.w - t.m*z.r
def T (t : Row) (z : Letter) := z.q + t.k*z.r

structure Trace (t : Row) where
  p : ℕ
  hp : 0 < p
  b : System34
  L : ℕ → Letter
  start : L 0 = origin
  first : L p = touch
  legal : ∀ i, 0 < i → L i ∈ alphabet t
  quiet : Low b.V p
  low : Low b.T p
  u : ∀ i, b.U.coeff i = (L i).u
  v : ∀ i, b.V.coeff i = (L i).v
  q : ∀ i, b.Q.coeff i = (L i).q
  r : ∀ i, b.R.coeff i = (L i).r
  data : ∀ i, b.D.coeff i = D t (L i)
  tail : ∀ i, b.T.coeff i = T t (L i)

def dot (f : Letter → ℤ) : List ℤ → List Letter → ℤ
  | c::cs, y::ys => c * f y + dot f cs ys
  | _, _ => 0

def history (L : ℕ → Letter) (p r : ℕ) : ℕ → List Letter
  | 0 => []
  | j+1 => L (r+j*p) :: history L p r j

theorem dot_read {W : ZP} {p r : ℕ} {f : Letter → ℤ} {L : ℕ → Letter}
    (coef : ∀ i, W.coeff i = f (L i)) (hr : r < p) (j : ℕ) (cs : List ℤ) :
    (mask p cs * W).coeff (r+j*p) = dot f cs (history L p r j) := by
  induction j generalizing cs with
  | zero =>
    cases cs with
    | nil => simp [mask,dot,history]
    | cons c cs =>
      simp [mask, mul_assoc, coeff_X_pow_mul', not_le.mpr hr, dot, history]
  | succ j ih =>
    cases cs with
    | nil => simp [mask,dot]
    | cons c cs =>
      rw [mask, mul_assoc, Nat.succ_mul, ← add_assoc, coeff_X_pow_mul,
        add_mul, coeff_add, coeff_C_mul, coef, ih, history, dot]

def delta (cs : List ℤ) (h : List Letter) (z : Letter) :=
  z.v - dot Letter.u cs h

def localOK (t : Row) (cs : List ℤ) (h : List Letter) (z : Letter) : Bool :=
  (z.r == dot (T t) cs h) && (z.q - dot (D t) cs h == delta cs h z)

def nextOK (t : Row) (cs : List ℤ) (h : List Letter) (z : Letter) : Bool :=
  (alphabet t).any fun y => y.r == dot (T t) cs (z::h) + delta cs h z

variable {t : Row}

theorem Trace.observation (a : Trace t) {r j : ℕ} (hr : r < a.p) (cs : List ℤ)
    (s : State a.b (mask a.p cs) (r+j*a.p)) :
    let h := history a.L a.p r j
    let z := a.L (r+j*a.p)
    (a.b.V - mask a.p cs * a.b.U).coeff (r+j*a.p) = delta cs h z ∧
    localOK t cs h z = true ∧ nextOK t cs h z = true := by
  dsimp only
  have tp : a.b.T.coeff a.p = 1 := by
    rw [a.tail, a.first]; simp [T, touch]
  have hp := a.hp
  obtain ⟨hq,hl,hf⟩ := readings a.low tp s
  have hh := hl (r+j*a.p) (by omega)
  have hv : (a.b.V - mask a.p cs * a.b.U).coeff (r+j*a.p) =
      delta cs (history a.L a.p r j) (a.L (r+j*a.p)) := by
    rw [coeff_sub, a.v, dot_read a.u hr]; rfl
  rw [coeff_sub, a.q, dot_read a.data hr, hv] at hq
  rw [coeff_sub, a.r, dot_read a.tail hr, sub_eq_zero] at hh
  rw [hv, coeff_sub, a.r, sub_eq_iff_eq_add] at hf
  refine ⟨hv, ?_, ?_⟩
  · simp only [localOK, Bool.and_eq_true, beq_iff_eq]
    exact ⟨hh,hq⟩
  · apply List.any_eq_true.mpr
    refine ⟨_, a.legal (r+j*a.p+a.p) (by omega), (beq_iff_eq _ _).mpr ?_⟩
    rw [hf, add_comm]
    have h := dot_read a.tail hr (j+1) cs
    rw [history, Nat.succ_mul, ← add_assoc] at h
    rw [h]

end Green28R34
