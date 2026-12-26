import Split103
import Gram103
noncomputable section
open Polynomial Finset
open G103.Algebra
namespace G103.Poly
variable {U V F : ZP} {d e n : ℕ}

theorem pow_flip {P : ZP} (n : ℕ) (hp : P.natDegree ≤ d) :
    reflect (n*d) (P^n) = (reflect d P)^n := by
  induction n with
  | zero => simpa using (reflect_C (1:ℤ) 0)
  | succ n ih =>
    have bound : (P^n).natDegree ≤ n*d := by rw [natDegree_pow];exact Nat.mul_le_mul_left n hp
    rw [Nat.succ_mul,pow_succ,pow_succ,reflect_mul _ _ bound hp,ih]

theorem valid_deg {p : Exp} (inE : p ∈ exps) : p.1+p.2 ≤ 3 := by
  simp [exps] at inE
  rcases inE with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide

def mono (L T R : ZP) (n : ℕ) (p : Exp) :=
  L^(n-(p.1+p.2))*T^p.1*R^p.2

theorem mono_degree {L T R : ZP} (l : L.natDegree ≤ d) (t : T.natDegree ≤ d)
    (r : R.natDegree ≤ d) {p : Exp} (hp : p.1+p.2 ≤ n) :
    (mono L T R n p).natDegree ≤ n*d := by
  have aux (A : ZP) (m : ℕ) (h : A.natDegree ≤ d) :
      (A^m).natDegree ≤ m*d := by rw [natDegree_pow];exact Nat.mul_le_mul_left m h
  have eq : (n-(p.1+p.2))*d+p.1*d+p.2*d = n*d := by
    rw [← Nat.add_mul,← Nat.add_mul, Nat.add_assoc,Nat.sub_add_cancel hp]
  unfold mono
  apply natDegree_mul_le.trans
  rw [←eq]
  exact Nat.add_le_add (natDegree_mul_le.trans (Nat.add_le_add (aux _ _ l) (aux _ _ t))) (aux _ _ r)

theorem mono_flip {L T : ZP} (l : L.natDegree ≤ d) (t : T.natDegree ≤ d)
    (pal : reflect d L = L) {p : Exp} (hp : p.1+p.2 ≤ n) :
    reflect (n*d) (mono L T (reflect d T) n p) = mono L (reflect d T) T n p := by
  have dl : (L^(n-(p.1+p.2))).natDegree ≤ (n-(p.1+p.2))*d := by
    rw [natDegree_pow]; exact Nat.mul_le_mul_left _ l
  have dt : (T^p.1).natDegree ≤ p.1*d := by rw [natDegree_pow];exact Nat.mul_le_mul_left _ t
  have dr : ((reflect d T)^p.2).natDegree ≤ p.2*d := by
    rw [natDegree_pow];exact Nat.mul_le_mul_left _ (reflected_le t)
  have eq : (n-(p.1+p.2))*d+p.1*d+p.2*d = n*d := by
    rw [← Nat.add_mul,← Nat.add_mul, Nat.add_assoc,Nat.sub_add_cancel hp]
  unfold mono
  rw [←eq, reflect_mul _ _ (natDegree_mul_le.trans (Nat.add_le_add dl dt)) dr,
    reflect_mul _ _ dl dt,pow_flip _ l,pow_flip _ t,pow_flip _ (reflected_le t),twice,pal]

theorem mono_prod (L T R : ZP) {p q : Exp} (hp : p.1+p.2 ≤ 3) (hq : q.1+q.2 ≤ 3) :
    mono L T R 3 p * mono L R T 3 q = mono L T R 6 (key p q) := by
  have eq : 6-((p.1+q.2)+(p.2+q.1)) = (3-(p.1+p.2))+(3-(q.1+q.2)) := by omega
  simp only [mono,key,eq,pow_add]
  ring

namespace Split
variable (s : Split U V F)
def R := reflect s.L.natDegree s.T
def W := reflect U.natDegree V
def width := 3*s.L.natDegree+s.E.natDegree
def column (p : Exp) := mono s.L s.T s.R 3 p * s.E
def entry (i : ℕ) (p : Exp) := ((s.column p).coeff i:ℝ)
def base (p : Exp) : ℝ :=
  ((mono s.L s.T s.R 6 p * (s.E * reflect s.E.natDegree s.E)).coeff s.width:ℝ)

theorem w_eq : W (U:=U) (V:=V) = s.G * s.R := by
  rw [W,s.deg]
  exact (congrArg (reflect _) s.v).trans (by rw [reflect_mul _ _ le_rfl s.degT,s.palG];rfl)
theorem bounded {p : Exp} (hp : p ∈ exps) : (s.column p).natDegree ≤ s.width :=
  natDegree_mul_le.trans (Nat.add_le_add (mono_degree le_rfl s.degT
    (reflected_le s.degT) (valid_deg hp)) le_rfl)

theorem gram : products (range (s.width+1)) s.entry s.base exps := by
  intro p hp q hq
  have d := mono_degree le_rfl s.degT (reflected_le s.degT) (valid_deg hq)
  have eq : s.column p * reflect s.width (s.column q) =
      mono s.L s.T s.R 6 (key p q) * (s.E * reflect s.E.natDegree s.E) := by
    rw [column,column,width, R, reflect_mul _ s.E d le_rfl, mono_flip le_rfl s.degT s.palL (valid_deg hq),
      ← mono_prod _ _ _ (valid_deg hp) (valid_deg hq)]
    ring
  rw [base,← eq,scalar]
  simp [entry]

def ten (i : ℕ) : Col :=
  ⟨(s.column (0,0)).coeff i,(s.column (1,0)).coeff i,(s.column (0,1)).coeff i,
   (s.column (2,0)).coeff i,(s.column (1,1)).coeff i,(s.column (0,2)).coeff i,
   (s.column (3,0)).coeff i,(s.column (2,1)).coeff i,(s.column (1,2)).coeff i,
   (s.column (0,3)).coeff i⟩
theorem vec (i : ℕ) : (s.ten i).vec = exps.map (s.entry i) := by rfl

end Split
end G103.Poly
