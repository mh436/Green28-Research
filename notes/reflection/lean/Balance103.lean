import Gram103

namespace G103.Algebra
open Finset
variable {a : ℝ} {ι : Type*}
local notation "Z" => K.zero
local notation "I" => K.one
def degrees : List Lin :=
  [[I,Z,Z,Z],[Z,I,Z,Z],[Z,I,Z,Z],
   [Z,Z,I,Z],[Z,Z,I,Z],[Z,Z,I,Z],
   [Z,Z,Z,I],[Z,Z,Z,I],[Z,Z,Z,I],[Z,Z,Z,I]]
noncomputable def mon (m k : ℝ) (p : Exp) := m^(3-(p.1+p.2))*k^(p.1+p.2)
noncomputable def powers (m k : ℝ) := [m^3,m^2*k,m*k^2,k^3]
theorem degrees_spec (a m k H : ℝ) :
    act a degrees [H*m^3,H*(m^2*k),H*(m*k^2),H*k^3] =
    exps.map (fun p => H * mon m k p) := by
  norm_num [act,degrees,exps,lin,hd,mon]

deriving instance DecidableEq for G103.K

def balanced (M : Q) (ds : Lin) : Bool :=
  match pull M project with
  | [] => false
  | (d,v)::S =>
    d.isZero && (collect S exps).all (fun t => t.2.isZero) &&
      decide (linMap v degrees = ds)

theorem total_nonneg (ha : Root a) {M : Q} {cap : Bool} {ds : Lin} (passM : Pass a cap M)
    (ok : balanced M ds = true)
    (T : Finset ι) (D : ι → Col) (f : ι → Exp → ℝ) (g : Exp → ℝ)
    (m k H : ℝ) (hH : 0 < H)
    (rows : ∀ i ∈ T, (D i).Good a cap)
    (col : ∀ i ∈ T, (D i).vec = exps.map (f i))
    (tot : ∀ p ∈ exps, ∑ i ∈ T, f i p = H * mon m k p)
    (gram : products T f g exps) :
    0 ≤ lin a ds (powers m k) := by
  have s : 0 ≤ ∑ i ∈ T, qeval a (pull M project) (1::exps.map (f i)) := by
    apply Finset.sum_nonneg
    intro i hi
    rw [←col i hi]
    exact passM (D i) (rows i hi)
  unfold balanced at ok
  generalize pull M project = F at ok s
  cases F with
  | nil => contradiction
  | cons e S =>
    obtain ⟨d,v⟩ := e
    simp only [Bool.and_eq_true,decide_eq_true_eq] at ok
    obtain ⟨⟨o,u⟩,t⟩ := ok
    have sqz := weight_zero a g u
    rw [collect_spec a _ _ gram] at sqz
    simp only [qeval,K.ofZero o,zero_mul,zero_add,mul_one,Finset.sum_add_distrib,
      sqz,add_zero,← Finset.mul_sum,lin_sum] at s
    have q : exps.map (fun p => ∑ i ∈ T, f i p) =
        act a degrees [H*m^3,H*(m^2*k),H*(m*k^2),H*k^3] := by
      rw [degrees_spec]
      exact List.map_congr_left tot
    rw [q,← lin_transform ha,t] at s
    have e : lin a ds [H*m^3,H*(m^2*k),H*(m*k^2),H*k^3] =
        H*lin a ds (powers m k) := by
      simp only [powers,lin_cons,lin_nil];ring
    rw [e] at s
    exact nonneg_of_mul_nonneg_right (nonneg_of_mul_nonneg_right s (by norm_num)) hH
end G103.Algebra
