import Tight112
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110 G111
namespace G112
variable {U V W : ZP} {p q n d i j S c m t k : ℕ}
theorem strongLight (a : ℝ) (ha : 0<a) (la : a<1) (r : a^3+a=1) :
    1<a*((1-a)+(1-a)+1) := by
  have := G105.light a ha r
  nlinarith [mul_pos (sub_pos.mpr la) (sub_pos.mpr this)]

theorem thirdLight (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (gap : Low (p+1) (U-1)) (jp : j<p) :
    b.f.B.coeff (p+j)=1-b.f.a := by
  have ij := x.ij
  have di := x.di
  have off := x.pos
  have es := x.endpt
  have jv : V.coeff (p+j)=1 := (x.form _).mpr (by omega)
  have iv : V.coeff (p+i)=1 := (x.form _).mpr (by omega)
  obtain ⟨act,lt⟩ := b.f.act_hit jv
  have zj : b.f.B.coeff j=0 := (b.f.below x.cut.hs jp).1.resolve_right
    (avoid b jv x.cut.hs.at_s (by omega) b.f.raw.b (by omega))
  have zl : b.f.B.coeff (j-i)=0 := (b.f.below x.cut.hs (by omega)).1.resolve_right
    (avoid b jv iv (by omega) b.f.raw.b (by omega))
  have eq : (liftR (U-1)*b.f.B).coeff (p+j)=0 := by
    apply (low_lift gap).mul_zero
    intro k kl km ne
    rw [lift_coeff,coeff_sub,coeff_one,if_neg (show k≠0 by omega),sub_zero] at ne
    apply (b.f.below x.cut.hs (show p+j-k<p by omega)).1.resolve_right
    intro bad
    exact ne (by rw [b.f.noFull (lt.trans_lt (by linarith [b.f.raw.pos])) bad km];simp)
  rw [show liftR (U-1)=liftR U-1 by simp [liftR],sub_mul,one_mul,coeff_sub,sub_eq_zero] at eq
  have lc : cells V (p+j)={p,p+i,p+j} := by
    ext y
    simp only [cell,mem_insert,mem_singleton]
    have := x.form y
    have := b.f.raw.hv y
    omega
  have z := b.f.mass (p+j)
  rw [Side.money,eq,act,Int.cast_one,G103.Poly.conv b.f.raw.hv,lc,sum_insert (by simp;omega),
      sum_insert (by simp;omega),sum_singleton,Nat.add_sub_cancel_left,zj,
      show p+j-(p+i)=j-i by omega,zl,Nat.sub_self,b.f.raw.b] at z
  linarith

theorem noFront (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (gap : Low (p+1) (U-1)) (jp : j<p) :
    ¬mark b.f.B p d := by
  rintro ⟨l,z⟩
  have off := x.pos
  have es := x.endpt
  have di := x.di
  have ij := x.ij
  have sub : ({p,p+j,p+S} : Finset ℕ) ⊆ cells V (2*p+j) := by
    intro k hk
    simp only [mem_insert,mem_singleton] at hk
    have := x.form k
    rw [cell]
    omega
  have sum := sum_le_sum_of_subset_of_nonneg (f:=fun k => b.f.B.coeff (2*p+j-k)) sub
    (fun k _ _ => b.f.raw.hb _)
  rw [sum_insert (by simp;omega),sum_insert (by simp;omega),sum_singleton,
      show 2*p+j-p=p+j by omega,show 2*p+j-(p+j)=p by omega,
      show 2*p+j-(p+S)=p-d by omega,z,(b.f.b0 x.cut.hs).2.2,thirdLight b x gap jp,
      ←G103.Poly.conv b.f.raw.hv] at sum
  have c := b.f.cost (2*p+j)
  have mass := b.f.mass (2*p+j)
  have over := strongLight _ b.f.raw.pos b.f.raw.lt b.f.cubic
  linarith only [c.1,c.2.2,mass,over,mul_le_mul_of_nonneg_left sum b.f.raw.pos.le]
end G112
#check G112.noFront
#print axioms G112.noFront
