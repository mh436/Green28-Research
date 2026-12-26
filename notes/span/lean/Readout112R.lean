import Ceiling112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem witness_Q (f : Side U V U W) (hs : First p V)
    (lo : Low (n+1) (err p U V)) (hit : (U*f.b.Q).coeff n≠0) :
    f.F.coeff (n+p)=1 := by
  by_contra missing
  have zero := (f.bf (n+p)).resolve_right missing
  have l := (table_order f.b f.raw.u f.raw.v f.head hs.at_s hs.low).2.2.1
  apply hit
  have t : Low 0 U := by intro k h; omega
  apply t.mul_zero
  intro k _ kn nz
  by_cases small : n-k<p+p
  · exact l _ small
  have v := G110.before lo (i:=k) (by omega)
  have pa := actPos f.raw.pos f.raw.hu f.raw.hv (Or.inr (v.trans_ne nz))
  have pay := pair_le f.raw.am f.raw.hb (p+k) (n-k)
  rw [show p+k+(n-k)=n+p by omega,f.eq,lift_coeff,zero,Int.cast_zero] at pay
  have z : f.B.coeff (n-k)=0 := le_antisymm (nonpos_of_mul_nonpos_right pay pa) (f.raw.hb _)
  have a := f.b.entry (n-k)
  rw [z] at a
  exact (f.ind (f.b.A.coeff (n-k)+f.b.Q.coeff (n-k)) (-f.b.P.coeff (n-k))
    (f.b.Q.coeff (n-k)) (by push_cast;norm_num at a;linarith only [a])).2.2

theorem row_int (f : Side U V U W) (hs : First p V)
    (lo : Low (n+1) (err p U V)) (np : 2*p≤n) :
    (liftR V*f.B).coeff n = f.money (n-p) + ((err p U V*f.b.A).coeff (n+p):ℝ) := by
  have l := low_lift (lows lo)
  have z := l.prod (f.b0 hs).1
  have v := z n (by omega)
  rw [mul_sub,coeff_sub,sub_eq_zero,←show liftR (dev p U V*f.b.A) =
    liftR (dev p U V)*liftR f.b.A by simp [liftR],lift_coeff] at v
  have el : liftR (dev p U V)=liftR V-X^p*liftR U := by simp [dev,liftR]
  rw [el,sub_mul,coeff_sub,mul_assoc,mul_comm (X^p),coeff_mul_X_pow',if_pos (show p≤n by omega)] at v
  rw [err,mul_assoc, mul_comm (X^p),coeff_mul_X_pow]
  unfold Side.money
  linarith only [v]

theorem row_cap (f : Side U V U W) (hs : First p V)
    (lo : Low (n+1) (err p U V)) (np : 2*p≤n) :
    (err p U V*f.b.A).coeff (n+p) ≤ 1 ∧
    (f.a^2 < f.money (n-p) → (err p U V*f.b.A).coeff (n+p) ≤ 0) := by
  have rs := f.mass n
  have low := (f.cost n).1
  have top := (f.cost n).2.2
  rw [row_int f hs lo np] at rs
  have h : f.money (n-p)+((err p U V*f.b.A).coeff (n+p):ℝ) ≤ 1+f.a^2 := by
    apply le_of_mul_le_mul_left _ f.raw.pos
    linarith only [rs,low,top,f.cubic]
  have nn := (f.cost (n-p)).1
  have one : f.a^2<1 := by nlinarith [f.raw.pos,f.raw.lt]
  constructor
  · have q : ((err p U V*f.b.A).coeff (n+p):ℝ)<2 := by linarith only [h,nn,one]
    have q' : (err p U V*f.b.A).coeff (n+p)<2 := by exact_mod_cast q
    omega
  intro g
  have q : ((err p U V*f.b.A).coeff (n+p):ℝ)<1 := by linarith only [h,g]
  have q' : (err p U V*f.b.A).coeff (n+p)<1 := by exact_mod_cast q
  omega
end G112Audit
#check G112Audit.witness_Q
#print axioms G112Audit.witness_Q
#check G112Audit.row_int
#print axioms G112Audit.row_int
#check G112Audit.row_cap
#print axioms G112Audit.row_cap
