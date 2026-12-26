import ShortBank112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem rightHeavy (b : Bridge U V U W) (h : Data U V W p q n d i j S) :
    U.coeff U.natDegree=1 := by
  have z := congrArg (fun P : ZP => P.coeff 0) h.sym
  change U.coeff 0=(reflect U.natDegree U).coeff 0 at z
  rw [coeff_reflect,revAt_le (Nat.zero_le _),Nat.sub_zero,b.f.raw.u] at z
  exact z.symm

theorem paid_end (b : Bridge U V U W) (h : Data U V W p q n d i j S) :
    (V*b.f.b.A).coeff U.natDegree=0 := by
  apply (show Low 0 V by intro k l;omega).mul_zero
  intro k _ kl nz
  exact limitA b.f (rightHeavy b h) ((b.f.raw.hv k).resolve_left nz) kl

theorem single_value (b : Bridge U V U W) (h : Window b p q n d i j S e)
    (hit : V.coeff (p+k)=1) (ik : i≤k) :
    (V*b.f.b.A).coeff (U.natDegree-k)≤1 := by
  obtain ⟨top,sd,dist,lt,ei,ij,rd,span,st,rel,ne,an⟩ := wide_shape b h
  have order : Low (p+i) (V-X^p) := by
    intro t l
    have := h.data.form t
    have := b.f.raw.hv t
    rw [coeff_sub,coeff_X_pow]
    split <;> omega
  have kl := le_natDegree_of_ne_zero (hit.trans_ne one_ne_zero) |>.trans b.f.raw.dv.le
  have off := limitA b.f (rightHeavy b h.data) hit kl
  have q0 := ((low_lift order).prod (b.f.b0 h.data.cut.hs).1) (U.natDegree-k) (by omega)
  rw [mul_sub,coeff_sub,sub_eq_zero,
    ←show liftR ((V-X^p)*b.f.b.A)=liftR (V-X^p)*liftR b.f.b.A by simp [liftR],
    lift_coeff,sub_mul,coeff_sub,mul_comm (X^p),coeff_mul_X_pow',if_pos (by omega),
    show U.natDegree-k-p=U.natDegree-(p+k) by omega,off,sub_zero] at q0
  rw [show liftR (V-X^p)=liftR V-X^p by simp [liftR],sub_mul,coeff_sub,mul_comm (X^p),
    coeff_mul_X_pow',if_pos (by omega)] at q0
  by_contra! high
  have big : (2:ℤ) ≤ (V*b.f.b.A).coeff (U.natDegree-k) := by omega
  have bigR : (2:ℝ)≤((V*b.f.b.A).coeff (U.natDegree-k):ℝ) := by exact_mod_cast big
  have pay := b.f.mass (U.natDegree-k)
  have cost := b.f.cost (U.natDegree-k)
  have enough : 2 ≤ (liftR V*b.f.B).coeff (U.natDegree-k) := by
    linarith only [q0,bigR,b.f.raw.hb (U.natDegree-k-p)]
  linarith only [pay,cost.1,cost.2.2,mul_le_mul_of_nonneg_left enough b.f.raw.pos.le,
    light b.f.a b.f.raw.pos b.f.cubic]
end G112Audit
#check G112Audit.rightHeavy
#print axioms G112Audit.rightHeavy
#check G112Audit.paid_end
#print axioms G112Audit.paid_end
#check G112Audit.single_value
#print axioms G112Audit.single_value
