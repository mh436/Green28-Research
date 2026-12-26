import HBooks112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem h_true (f : Side U V U W) : U*(f.F-f.K)=V^2*(f.b.A+f.b.P) := by
  have e := pdef (p:=0) f
  have v : U*f.b.P=V*f.b.A := by
    rw [dev] at e
    linear_combination e
  rw [true_ledger]
  apply mul_left_cancel₀ (nz0 f.raw.u)
  linear_combination V*f.qeq - V^2*v

theorem h_flip (f : Side U V U W) (ht : First q W)
    (gap : Low c (U-1)) (lm : t<3*q+2*c) :
    (U*(f.H-f.K)).coeff t=(W^2*f.b.A).coeff t + (W^3*((2-U)*f.b.A)).coeff t := by
  let Z := U*gain f-W^2*f.b.A
  have eq : Z*U=W^3*f.b.A := by
    have z := gain_id f
    unfold Side.K at z
    dsimp only [Z]
    linear_combination z
  have l : Low (3*q) Z := by
    apply Low.strip _ f.raw.u
    rw [eq,show W^3=W*W*W by ring,show 3*q=q+q+q by omega]
    exact ((ht.low.prod ht.low).prod ht.low).right _
  have w := ((gap.prod gap).prod l) t (by omega)
  rw [show (U-1)*(U-1)*Z=Z-(2-U)*(Z*U) by ring,eq,
    show (2-U)*(W^3*f.b.A)=W^3*((2-U)*f.b.A) by ring] at w
  simp only [Z,gain,coeff_sub] at w
  omega

theorem h_null (b : Bridge U V U W) (wk : W.coeff k=1) (ui : U.coeff i=1) :
    read k i (b.f.b.A+b.f.b.P)=0 := by
  rcases lt_or_ge k i with lt|lt
  · exact read_lt _ lt
  have z := shifted_zero b wk b.f.raw.b
  rw [Nat.add_zero] at z
  have off := le_antisymm ((b.f.part ui lt).trans_eq z) (b.f.raw.hb _)
  have h0 := b.f.b.entry (k-i)
  rw [off] at h0
  have r0 := b.f.ind (b.f.b.A.coeff (k-i)+b.f.b.Q.coeff (k-i)) (-b.f.b.P.coeff (k-i))
    (b.f.b.Q.coeff (k-i)) (by push_cast;norm_num at h0;linarith only [h0])
  rw [read_at _ lt,coeff_add]
  omega

theorem h_nat (f : Side U V U W) (hs : First p V)
    (less : t<k+p) : read t k (f.b.A+f.b.P)=read t k f.b.A := by
  have low := (table_order f.b f.raw.u f.raw.v f.head hs.at_s hs.low).1
  have z := read_low (k:=k) (t:=t) low (by omega)
  unfold G105.read at z ⊢
  rw [mul_add,coeff_add,z,add_zero]
end G112Audit
#check G112Audit.h_true
#print axioms G112Audit.h_true
#check G112Audit.h_flip
#print axioms G112Audit.h_flip
#check G112Audit.h_null
#print axioms G112Audit.h_null
#check G112Audit.h_nat
#print axioms G112Audit.h_nat
