import SZero112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem s_big (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) :
    r<l ∧ q<j ∧ p+x+c<p+m ∧ p+x+c<2*m-c ∧
    c+x<j ∧ c+x<m ∧ d+c<m ∧ d+c<2*p ∧
    x+c<2*p ∧ x+z<p ∧ x<c-p ∧ 2*p+x<p+c := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  exact ⟨by omega,by omega,by omega,by omega,by omega,by omega,
    by omega,by omega,by omega,by omega,by omega,by omega⟩

theorem s_fraction (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (lt : t<p) (unit : b.f.B.coeff t=1) :
    b.f.B.coeff (p+t)=1-b.f.a ∧ b.f.b.A.coeff (p+t)=1 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have lp0 : Low (2*p) (b.f.b.P-X^p*b.f.b.A) := by
    apply Low.strip _ b.f.raw.u
    rw [mul_comm _ U,pdef]
    exact ((s_low b h).mono (by omega)).right _
  have u0 := lp0 (p+t) (by omega)
  rw [coeff_sub,mul_comm (X^p),Nat.add_comm p t,coeff_mul_X_pow,
    low_bank_one b.f hs lt unit] at u0
  have v := (value_p b.f hs (show p+t<2*p by omega)).2 (by rw [Nat.add_comm];omega)
  have w := h_p b.f hs ((s_low b h).mono (by omega)) (show p+t<2*p by omega)
  rw [v,read_at _ (show p≤p+t by omega),Nat.add_sub_cancel_left,low_bank_one b.f hs lt unit,
    Int.cast_one] at w
  refine ⟨v,?_⟩
  have e : (b.f.b.A.coeff (p+t):ℝ)=1 := by linarith only [w]
  exact_mod_cast e

theorem s_second (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) : b.f.B.coeff (2*p+x)=1-b.f.a*(1-b.f.a) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have ex := (s_fraction b h (by omega) (s_x b h (by omega))).1
  have row := b.f.mass (p+(p+x))
  rw [real_four b.f h.data.form (by omega) h.data.ij (by omega),ex,
    real_before _ (show p+x<i by omega),real_before _ (show p+x<j by omega),
    real_before _ (show p+x<S by omega),show p+(p+x)=2*p+x by omega] at row
  have pos := mul_pos b.f.raw.pos (sub_pos.mpr b.f.raw.lt)
  have v := b.f.cost (2*p+x)
  have vz : b.f.money (2*p+x)<1 := by linarith only [pos,row,v.2.2]
  have ft := (b.f.bf (2*p+x)).resolve_left (fun no => by
    rw [no,Int.cast_zero] at row
    linarith only [row,pos,v.1])
  rw [ft,Int.cast_one] at row
  rw [←solo_total b.f hs h.hc (by omega) vz]
  linarith only [row]
end G112Audit
#check G112Audit.s_big
#print axioms G112Audit.s_big
#check G112Audit.s_fraction
#print axioms G112Audit.s_fraction
#check G112Audit.s_second
#print axioms G112Audit.s_second
