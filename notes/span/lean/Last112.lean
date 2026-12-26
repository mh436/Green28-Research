import Late112
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110 G111
namespace G112
variable {U V W : ZP} {p q n d i j S c m t k : ℕ}
theorem lastLight (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (gap : Low (p+1) (U-1)) (sp : S<p) :
    b.f.B.coeff (p+S)=1-b.f.a := by
  have ij := x.ij
  have di := x.di
  have off := x.pos
  have es := x.endpt
  have jv : V.coeff (p+j)=1 := (x.form _).mpr (by omega)
  have iv : V.coeff (p+i)=1 := (x.form _).mpr (by omega)
  have sv : V.coeff (p+S)=1 := (x.form _).mpr (by omega)
  obtain ⟨act,lt⟩ := b.f.act_hit sv
  have zj : b.f.B.coeff S=0 := (b.f.below x.cut.hs sp).1.resolve_right
    (avoid b sv x.cut.hs.at_s (by omega) b.f.raw.b (by omega))
  have zl : b.f.B.coeff (S-i)=0 := (b.f.below x.cut.hs (by omega)).1.resolve_right
    (avoid b sv iv (by omega) b.f.raw.b (by omega))
  have zd : b.f.B.coeff d=0 := (b.f.below x.cut.hs (by omega)).1.resolve_right
    (avoid b sv jv (by omega) b.f.raw.b (by omega))
  have eq : (liftR (U-1)*b.f.B).coeff (p+S)=0 := by
    apply (low_lift gap).mul_zero
    intro k kl km ne
    rw [lift_coeff,coeff_sub,coeff_one,if_neg (show k≠0 by omega),sub_zero] at ne
    apply (b.f.below x.cut.hs (show p+S-k<p by omega)).1.resolve_right
    intro bad
    exact ne (by rw [b.f.noFull (lt.trans_lt (by linarith [b.f.raw.pos])) bad km];simp)
  rw [show liftR (U-1)=liftR U-1 by simp [liftR],sub_mul,one_mul,coeff_sub,sub_eq_zero] at eq
  have lc : cells V (p+S)={p,p+i,p+j,p+S} := by
    ext y
    simp only [cell,mem_insert,mem_singleton]
    have := x.form y
    have := b.f.raw.hv y
    omega
  have z := b.f.mass (p+S)
  rw [Side.money,eq,act,Int.cast_one,G103.Poly.conv b.f.raw.hv,lc,sum_insert (by simp;omega),
      sum_insert (by simp;omega),sum_insert (by simp;omega),sum_singleton,Nat.add_sub_cancel_left,zj,
      show p+S-(p+i)=S-i by omega,zl,show p+S-(p+j)=d by omega,zd,Nat.sub_self,b.f.raw.b] at z
  linarith


theorem noPlus (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (gap : Low (p+1) (U-1)) (sp : S<p) :
    b.f.B.coeff (p+d)≠1 := by
  intro z
  have off := x.pos
  have es := x.endpt
  have di := x.di
  have ij := x.ij
  have sub : ({p,p+S,p+j} : Finset ℕ) ⊆ cells V (2*p+S) := by
    intro k hk
    simp only [mem_insert,mem_singleton] at hk
    have := x.form k
    rw [cell]
    omega
  have sum := sum_le_sum_of_subset_of_nonneg (f:=fun k => b.f.B.coeff (2*p+S-k)) sub
    (fun k _ _ => b.f.raw.hb _)
  rw [sum_insert (by simp;omega),sum_insert (by simp;omega),sum_singleton,
      show 2*p+S-p=p+S by omega,show 2*p+S-(p+S)=p by omega,
      show 2*p+S-(p+j)=p+d by omega,z,(b.f.b0 x.cut.hs).2.2,lastLight b x gap sp,
      ←G103.Poly.conv b.f.raw.hv] at sum
  have c := b.f.cost (2*p+S)
  have mass := b.f.mass (2*p+S)
  have over := strongLight _ b.f.raw.pos b.f.raw.lt b.f.cubic
  linarith only [c.1,c.2.2,mass,over,mul_le_mul_of_nonneg_left sum b.f.raw.pos.le]
end G112
#check G112.noPlus
#print axioms G112.noPlus
