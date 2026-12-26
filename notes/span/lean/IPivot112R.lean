import IBoard112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem heavy_square (hc : Heavy U c m) (bit : Bits U)
    (early : Low k A) (cut : t<k+2*m) :
    (U^2*A).coeff t=A.coeff t+2*read t c A+2*read t m A+
      2*read t (2*m-c) A+read t (2*c) A+2*read t (c+m) A := by
  let Z : ZP := X^m+X^(2*m-c)+X^(2*m)
  have cm := hc.2.1
  have y : Low m Z :=
    ((lowX m).plus ((lowX _).mono (by omega))).plus ((lowX _).mono (by omega))
  let T : ZP := 1+C 2*X^c+C 2*X^m+C 2*X^(2*m-c)+X^(2*c)+C 2*X^(c+m)
  have z : Low (2*m) (U^2-T) := by
    rw [show U^2-T=Z*Z+X^c*(X^(2*m-c)+X^(2*m))*2+X^(2*m)*2 by
      rw [heavy_emit hc bit]
      dsimp only [Z,T]
      rw [two_mul c,pow_add (X:ZP) c c,pow_add (X:ZP) c m]
      norm_num
      ring]
    exact (((y.prod y).mono (show 2*m≤m+m by omega)).plus
      ((((lowX _).prod ((lowX _).plus ((lowX _).mono (by omega)))).right 2).mono
        (by omega))).plus ((lowX _).right 2)
  have e := (z.prod early) t (by omega)
  simpa only [sub_mul,coeff_sub,sub_eq_zero,T,add_mul,one_mul,coeff_add,mul_assoc (C _),
    coeff_C_mul,G105.read] using e

theorem read_delta (f : Side U V U W) (t k : ℕ) :
    -1≤read t k (f.F-f.H) ∧ read t k (f.F-f.H)≤1 := by
  rcases le_or_gt k t with l|l
  · rw [read_at _ l,coeff_sub]
    have := f.bf (t-k)
    have := f.bh (t-k)
    omega
  rw [read_lt _ l];omega

theorem delta_pos (f : Side U V U W) (hs : First p V)
    (u : U.coeff k=1) :
    0≤(f.F-f.H).coeff (p+k) := by
  rw [coeff_sub,positiveB f u (show 0<f.B.coeff p by rw [(f.b0 hs).2.2];exact sub_pos.mpr f.raw.lt)]
  have := f.bh (p+k)
  omega
end G112Audit
#check G112Audit.heavy_square
#print axioms G112Audit.heavy_square
#check G112Audit.read_delta
#print axioms G112Audit.read_delta
#check G112Audit.delta_pos
#print axioms G112Audit.delta_pos
