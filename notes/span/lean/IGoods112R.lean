import ICarry112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem one_ledger (f : Side U V U W) (t : ℕ)
    (paid : f.money t=1 ∨ f.money t=1-f.a) : (eqpay f).coeff t=0 := by
  have pos : 0<f.money t := by rcases paid with h|h <;> linarith only [h,f.raw.lt]
  have ft := (f.bf t).resolve_left (by intro h; have := (f.cost t).2.1;rw [h,Int.cast_zero] at this;linarith)
  rw [eqpay,coeff_sub,ft,Side.K]
  suffices h : (U*f.b.A).coeff t=1 by omega
  have e : liftR U*cofac f.a 0 1 f.b.A f.b.P f.b.Q=
    cofac f.a 0 1 (U*f.b.A) (U*f.b.P) (U*f.b.Q) := by
      simp only [cofac,liftR,Polynomial.map_mul];ring
  rw [Side.money,f.b.b,e] at paid
  simp only [cofac,coeff_add,coeff_C_mul,lift_coeff,Int.cast_zero,Int.cast_one] at paid
  rcases paid with a|a
  · have h := f.ind ((U*f.b.A).coeff t+(U*f.b.Q).coeff t-1) (-(U*f.b.P).coeff t)
      ((U*f.b.Q).coeff t) (by push_cast;linarith only [a])
    omega
  have h := f.ind ((U*f.b.A).coeff t+(U*f.b.Q).coeff t-1) (1-(U*f.b.P).coeff t)
    ((U*f.b.Q).coeff t) (by push_cast;linarith only [a])
  omega

theorem closed_ledger (f : Side U V U W) (off : f.F.coeff t=0) :
    (eqpay f).coeff t=0 ∧ f.B.coeff t=0 := by
  have b := f.cost t
  rw [off,Int.cast_zero] at b
  have h := bank_zero f (le_antisymm b.2.1 b.1)
  rw [eqpay,coeff_sub,off,h,sub_zero]
  have z := f.part f.raw.u (Nat.zero_le t)
  rw [Nat.sub_zero] at z
  exact ⟨rfl,le_antisymm (z.trans b.2.1) (f.raw.hb _)⟩

theorem real_full (f : Side U V U W) (hc : Heavy U c m) (t : ℕ) :
    f.money t=f.B.coeff t+real_read t c f.B+real_read t m f.B+
      real_read t (2*m-c) f.B+real_read t (2*m) f.B := by
  have eq := congrArg liftR (heavy_emit hc f.raw.hu)
  simp only [liftR,Polynomial.map_add,Polynomial.map_one,Polynomial.map_pow,map_X] at eq
  rw [Side.money,liftR,eq]
  simp only [add_mul,one_mul,coeff_add,real_read]
end G112Audit
#check G112Audit.one_ledger
#print axioms G112Audit.one_ledger
#check G112Audit.closed_ledger
#print axioms G112Audit.closed_ledger
#check G112Audit.real_full
#print axioms G112Audit.real_full
