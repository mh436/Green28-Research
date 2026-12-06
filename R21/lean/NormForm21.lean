import NormRows21

noncomputable section
open Polynomial Finset Green28 Green28R17
namespace Green28R21

def mix (m P V : ℤ[X]) : ℕ → ℤ[X]
  | 0 => C (m.coeff 0)
  | n+1 => C (m.coeff (n+1))*P^(n+1)+V*mix m P V n

def maskNorm (m P : ℤ[X]) (t : ℕ) := mix m P (-X^t) m.natDegree

theorem mix_deg (m P V : ℤ[X]) {d : ℕ} (hp : P.natDegree≤d) (hv : V.natDegree≤d) (n : ℕ) :
    (mix m P V n).natDegree≤n*d := by
  induction n with
  | zero => simp [mix]
  | succ n ih =>
    change (C _*P^(n+1)+V*mix m P V n).natDegree≤_
    apply natDegree_add_le_of_degree_le
    · exact (natDegree_C_mul_le _ _).trans (natDegree_pow_le.trans (Nat.mul_le_mul_left _ hp))
    · rw [Nat.succ_mul];exact natDegree_mul_le.trans ((Nat.add_le_add hv ih).trans_eq (Nat.add_comm _ _))

theorem mix_at_zero (m P : ℤ[X]) {t : ℕ} (gt : 0<t) (p0 : P.coeff 0=1) (n : ℕ) :
    (mix m P (-X^t) n).coeff 0=m.coeff n := by
  cases n with
  | zero => simp [mix]
  | succ n =>
    have cp : (P^(n+1)).coeff 0=1:=by
      change (constantCoeff : ℤ[X] →+* ℤ) (P^(n+1))=1
      rw [map_pow];change P.coeff 0^(n+1)=1;rw [p0,one_pow]
    simp [mix,mul_coeff_zero,coeff_X_pow,ne_of_gt gt,ne_of_lt gt,cp]

theorem mix_top (m P : ℤ[X]) {d t : ℕ} (pm : P.Monic) (dp : P.natDegree=d) (td : t<d)
    (n : ℕ) (top : m.coeff n=1) : (mix m P (-X^t) n).Monic ∧
    (mix m P (-X^t) n).natDegree=n*d := by
  cases n with
  | zero => simp [mix,top]
  | succ n =>
    have last : (-(X^t):ℤ[X]).natDegree=t:=by simp
    have small:=natDegree_mul_le (p:=(-(X^t):ℤ[X])) (q:=mix m P (-X^t) n)
    have cap:=mix_deg m P (-X^t) dp.le (last.le.trans td.le) n
    rw [last] at small
    have deg : (P^(n+1)).natDegree=(n+1)*d:=by rw [pm.natDegree_pow,dp]
    have lt : (-(X^t)*mix m P (-X^t) n).natDegree<(P^(n+1)).natDegree:=by rw [deg,Nat.succ_mul];omega
    simp only [mix,top,C_1,one_mul]
    exact ⟨(pm.pow _).add_of_left (degree_lt_degree lt),(natDegree_add_eq_left_of_natDegree_lt lt).trans deg⟩

theorem reflect_pow_width (P : ℤ[X]) (d n : ℕ) (p : P.natDegree≤d) :
    reflect (n*d) (P^n)=(reflect d P)^n := by
  induction n with
  | zero => simp only [Nat.zero_mul,pow_zero,←C_1,reflect_C];simp
  | succ n ih =>
    rw [Nat.succ_mul,pow_succ,reflect_mul _ _ (le_trans (natDegree_pow_le) (Nat.mul_le_mul_left n p)) p,ih,pow_succ]

theorem mix_reflect (m P V : ℤ[X]) (d : ℕ) (hp : P.natDegree≤d) (hv : V.natDegree≤d) (n : ℕ) :
    reflect (n*d) (mix m P V n)=mix m (reflect d P) (reflect d V) n := by
  induction n with
  | zero => simp only [mix,Nat.zero_mul,reflect_C,pow_zero,mul_one]
  | succ n ih =>
    simp only [mix,reflect_add,reflect_C_mul,reflect_pow_width _ _ _ hp]
    rw [show (n+1)*d=d+n*d by ring,reflect_mul _ _ hv (mix_deg _ _ _ hp hv _),ih]

theorem norm_reverse (m P : ℤ[X]) {d t : ℕ} (pm : P.Monic) (mm : m.Monic) (dp : P.natDegree=d)
    (td : t<d) : (maskNorm m P t).reverse=maskNorm m P.reverse (d-t) := by
  have top:=mix_top m P pm dp td m.natDegree mm.coeff_natDegree
  unfold maskNorm
  change reflect (mix m P (-X^t) m.natDegree).natDegree (mix m P (-X^t) m.natDegree)=_
  rw [top.2,mix_reflect _ _ _ _ dp.le (by simpa using td.le),reflect_neg]
  have rx : reflect d (X^t:ℤ[X])=X^(d-t):=by
    simpa only [C_1,one_mul,revAt_le td.le] using (reflect_C_mul_X_pow d t (c:=(1:ℤ)))
  rw [rx]
  rw [←dp]
  rfl

end Green28R21
