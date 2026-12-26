import HSlot112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem h_p (f : Side U V U W) (hs : First p V)
    (lo : Low (2*p) (dev p U V)) (l : t<2*p) :
    (f.b.A.coeff t:ℝ) = f.B.coeff t + f.a*(read t p f.b.A:ℝ) := by
  have z : Low (2*p) (f.b.P-X^p*f.b.A) := by
    apply Low.strip _ f.raw.u
    rw [mul_comm _ U,pdef]
    exact lo.right _
  have w := z t l
  rw [coeff_sub,sub_eq_zero] at w
  have low := (table_order f.b f.raw.u f.raw.v f.head hs.at_s hs.low).2.2.1
  have v := f.b.entry t
  rw [low t (by omega),Int.cast_zero,mul_zero,add_zero,zero_sub,w] at v
  unfold G105.read
  linarith only [v]

theorem h_money (f : Side U V U W) (hs : First p V)
    (lo : Low (2*p) (dev p U V)) (hc : Heavy U c m)
    (lim : t<p+m) (bd : t<2*p+c) :
    (f.b.A.coeff t:ℝ)=(f.K.coeff t:ℝ)-f.money t+f.B.coeff t-
      f.a*(read t (p+c) f.b.A:ℝ) := by
  have z := in_balance f hs (t:=t) (P:=1+X^c) (R:=U-1-X^c) (by ring)
    (inner_gap hc f.raw.hu) (by omega)
  have n0 : liftR (1+(X:ZP)^c)=1+X^c := by simp [liftR]
  rw [n0,add_mul,one_mul,coeff_add,Int.cast_add,add_mul,one_mul,coeff_add] at z
  change (f.K.coeff t:ℝ)-((f.b.A.coeff t:ℝ)+(read t c f.b.A:ℝ))=
    f.money t-(f.B.coeff t+real_read t c f.B) at z
  rcases le_or_gt c t with y|y
  · rw [read_at _ y,real_at _ y,h_p f hs lo (show t-c<2*p by omega)] at z
    rw [read_change _ (j:=t-c) (y:=p) (show t+p=t-c+(p+c) by omega)]
    linarith only [z]
  rw [read_lt _ y,real_before _ y,Int.cast_zero] at z
  rw [read_lt _ (show t<p+c by omega),Int.cast_zero]
  linarith only [z]
end G112Audit
#check G112Audit.h_p
#print axioms G112Audit.h_p
#check G112Audit.h_money
#print axioms G112Audit.h_money
