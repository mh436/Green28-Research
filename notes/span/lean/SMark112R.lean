import SInitial112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem s_nonneg (f : Side U V U W) (nn : 0≤(gain f).coeff t) : 0≤(eqpay f).coeff t := by
  rw [gain,coeff_sub] at nn
  rw [eqpay,coeff_sub]
  have hh := f.bh t
  rcases f.bf t with ft|ft
  · have bx := f.cost t
    rw [ft,Int.cast_zero] at bx
    have := bank_zero f (le_antisymm bx.2.1 bx.1)
    omega
  omega

theorem s_marker (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) : read c i b.f.b.A+read c j b.f.b.A=1 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_s b h
  have nn : 0≤(gain b.f).coeff (2*p+c) := by
    rw [show 2*p+c=n+(y+z) by omega,s_start b h (le_refl (y+z)) (gain_id b.f)]
    have n1 := (low_bit b.f hs (show d+(y+z)<p by omega)).1
    have n2 := (low_bit b.f hs (show y+z<p by omega)).1
    have n3 := (small_mark b.f hs (show y+z<l+p by omega)).1
    have n4 := (small_mark b.f hs (show y+z<d+p by omega)).1
    omega
  have h0 := s_nonneg b.f nn
  rw [s_short b h (by omega) (by omega) (by omega), (s_h b h).2.2,
    read_lt _ (show c<S by omega),read_at _ (le_refl c),Nat.sub_self,b.f.a0] at h0
  have kc := b.f.k3 hs lo (show c<n by omega) (by omega)
  have hi := small_mark b.f hs (show c<i+p by omega)
  have hj := small_mark b.f hs (show c<j+p by omega)
  rcases every_read b.f hs (show c<i+p by omega) with no|⟨one,_,_,_⟩
  · omega
  rcases every_read b.f hs (show c<j+p by omega) with no|⟨_,v,fv,uni⟩
  · omega
  obtain ⟨u,fu,at_u⟩ := mark_is b.f hs (show c<i+p by omega) one
  exact False.elim ((G112.avoid b vi vj (by omega) at_u (show p+i+u=p+j+v by omega)) uni)
end G112Audit
#check G112Audit.s_nonneg
#print axioms G112Audit.s_nonneg
#check G112Audit.s_marker
#print axioms G112Audit.s_marker
