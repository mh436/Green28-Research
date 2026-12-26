import SMinus112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem s_nearby (f : Side U V U W) (a : ℤ) (g1 : (gain f).coeff i=a)
    (g2 : 2*a≤(gain f).coeff j) (off : f.K.coeff j=0) : 0≤f.K.coeff i := by
  rw [gain,coeff_sub] at g1 g2
  have bi := f.bh i
  have bj := f.bh j
  omega

set_option maxHeartbeats 420000 in
theorem s_safe (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) (eu : 2*m=2*p+2*q+u) (off : b.f.b.A.coeff y=0)
    (zero : b.f.K.coeff (3*p+u)=0) : 0≤b.f.K.coeff (3*p+u-d) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨xx,ky,ul,ux,up,ud,um,gd,tm,gd2,ms,cu⟩ := s_width b h big eu
  rcases lt_or_ge u d with small|du
  · rcases b.f.k3 hs lo (show 3*p+u-d<n by omega) (by omega) with w|w <;> rw [w] <;> norm_num
  have wide := s_five b h big off
  have first := s_small_gain b h (show u-x<d by omega)
  rw [show 2*q+(u-x)=3*p+u-d by omega] at first
  have second := s_gain_twice b h (show u-x<d by omega) (by omega) (by omega)
  rw [show 2*q+(d+(u-x))=3*p+u by omega] at second
  exact s_nearby b.f _ first second zero

set_option maxHeartbeats 500000 in
theorem s_far (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) : 3≤(U^2*(b.f.H-b.f.K)).coeff (p+2*m) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_s b h
  let u := 2*m-2*p-2*q
  have eu : 2*m=2*p+2*q+u := by dsimp only [u];omega
  obtain ⟨xx,ky,ul,ux,up,ud,um,gd,tm,gd2,ms,cu⟩ := s_width b h big eu
  have b0 := s_bill b h (show p+2*m=2*q+(3*p+u) by omega) (by omega)
    (by omega) ms
  have tag := s_light b h
  rw [read_lt _ (show y<l by omega)] at tag b0
  rcases b.f.lowBit hs (show y<p by omega) with off|⟨one,unit⟩
  · have uz : b.f.B.coeff (d+y)=1 := by
      rcases b.f.lowBit hs (show d+y<p by omega) with bad|⟨_,uy⟩
      · omega
      exact uy
    have no := kernel_zero b wl uz
    rw [show q+(d+l)+(d+y)=3*p+u by omega] at no
    have nn := s_safe b h big eu off no
    omega
  have no := kernel_zero b wl unit
  rw [show q+(d+l)+y=3*p+u-d by omega] at no
  have bound := s_minus b h big eu
  have nn := (low_bit b.f hs (show d+y<p by omega)).1
  omega
end G112Audit
#check G112Audit.s_safe
#print axioms G112Audit.s_safe
#check G112Audit.s_far
#print axioms G112Audit.s_far
