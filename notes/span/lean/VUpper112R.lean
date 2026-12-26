import VSquare112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem v_upper (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) (bad : q≤c+y) :
    (gain b.h).coeff (n+q)≤4+read (q+p+x) (i+i) b.h.b.A-
      2*read (q+p+x) (i+c) b.h.b.A := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have quiet : Low p (U-1) := (heavy_quiet h.hc b.f.raw.hu).mono (by omega)
  have a := second_order b.h.swap' b.h.raw.u quiet (s_low b h) h.data.cut.hs
    (show n+q<p+i+(p+i)+p by omega) (le_refl p)
  rw [←show b.h.K=U*b.h.b.A from rfl,v_square b h big,
    read_lt _ (show q+p+x<c+c by omega)] at a
  have u := core_limit b h.data h.alpha h.short
  rw [gain,coeff_sub]
  omega

theorem v_forced (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) (bad : q≤c+y) :
    read (q+p+x) (i+i) b.h.b.A=1 ∧ read (q+p+x) (i+c) b.h.b.A=0 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have v := v_lower b h big bad
  have u := v_upper b h big bad
  have m1 := small_mark b.h h.data.cut.ht (show q+p+x<i+i+q by omega)
  have m2 := small_mark b.h h.data.cut.ht (show q+p+x<i+c+q by omega)
  have comp := (enough_pay b.h (t:=n+q)).2.2
  omega
end G112Audit
#check G112Audit.v_upper
#print axioms G112Audit.v_upper
#check G112Audit.v_forced
#print axioms G112Audit.v_forced
