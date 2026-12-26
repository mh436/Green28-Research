import Incoming112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem positiveB (f : Side U V U W) (uk : U.coeff k=1) (bs : 0<f.B.coeff s) :
    f.F.coeff (s+k)=1 := by
  have t := f.part uk (show k≤s+k by omega)
  rw [Nat.add_sub_cancel] at t
  have z := (f.cost (s+k)).2.1
  apply (f.bf _).resolve_left
  intro zero
  rw [zero,Int.cast_zero] at z
  linarith only [t,z,bs]

theorem count_reflected (f : Side U V U W) (sym : U=reflect U.natDegree U)
    (pos : 0<f.B.coeff s) :
    (U*(f.H-f.K)).coeff (s+U.natDegree) ≤ (U*(f.F-f.K)).coeff (s+U.natDegree) := by
  have nn : 0≤(U*(f.F-f.H)).coeff (s+U.natDegree) := by
    rw [coeff_mul]
    refine sum_nonneg ?_
    rintro ⟨i,j⟩ h
    have ij : i+j=s+U.natDegree := mem_antidiagonal.mp h
    change 0≤U.coeff i*(f.F-f.H).coeff j
    rcases f.raw.hu i with z|z
    · rw [z,zero_mul]
    have l := le_natDegree_of_ne_zero (z.trans_ne one_ne_zero)
    have hit : U.coeff (U.natDegree-i)=1 := by
      have r := congrArg (fun P : ZP => P.coeff i) sym
      change U.coeff i=(reflect U.natDegree U).coeff i at r
      rw [coeff_reflect,revAt_le l,z] at r
      exact r.symm
    have off := positiveB f hit pos
    rw [show s+(U.natDegree-i)=j by omega] at off
    rw [z,one_mul,coeff_sub,off]
    have := f.bh j
    omega
  rw [mul_sub,coeff_sub] at nn
  rw [mul_sub,mul_sub,coeff_sub,coeff_sub]
  omega

theorem true_ledger (f : Side U V U W) :
    U*(f.F-f.K) = V^2*f.b.A + V*(U*f.b.Q) := by
  apply mul_left_cancel₀ (nz0 f.raw.u)
  have z := f.b.aa
  simp only [Side.K,norm,nm] at z ⊢
  norm_num at z
  linear_combination -z - V*f.qeq

theorem limitA (f : Side U V U W) (u : U.coeff t=1) (v : V.coeff i=1) (l : i≤t) :
    f.b.A.coeff (t-i)=0 := by
  have full : f.money t=1 := by
    have h := f.part u (le_refl t)
    rw [Nat.sub_self,f.raw.b] at h
    exact le_antisymm ((f.cost _).2.1.trans (f.cost _).2.2) h
  have z := f.mass t
  have bd := (f.cost t).2.2
  have a := pair_le (bitNN f.raw.hv) f.raw.hb i (t-i)
  rw [lift_coeff,v,Int.cast_one,one_mul,Nat.add_sub_of_le l] at a
  have x : f.B.coeff (t-i)=0 := by
    apply le_antisymm _ (f.raw.hb _)
    apply le_of_mul_le_mul_left _ f.raw.pos
    linarith only [full,z,bd,mul_le_mul_of_nonneg_left a f.raw.pos.le]
  have h := f.b.entry (t-i)
  rw [x] at h
  have r := f.ind (f.b.A.coeff (t-i)+f.b.Q.coeff (t-i)) (-f.b.P.coeff (t-i))
    (f.b.Q.coeff (t-i)) (by push_cast;norm_num at h;linarith only [h])
  omega
end G112Audit
#check G112Audit.positiveB
#print axioms G112Audit.positiveB
#check G112Audit.count_reflected
#print axioms G112Audit.count_reflected
#check G112Audit.true_ledger
#print axioms G112Audit.true_ledger
#check G112Audit.limitA
#print axioms G112Audit.limitA
