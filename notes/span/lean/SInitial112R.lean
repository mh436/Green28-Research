import SRead112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem s_start (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (hty : t≤y+z) (eq : U^2*Y=W^2*(U*A)+W^3*A) :
    Y.coeff (n+t)=A.coeff (d+t)+2*A.coeff t+2*read t l A+read t d A := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have row := s_pair b h eq (show d+t<m by omega) (by omega) (by omega)
  rw [read_low (k:=c) (gap_pay eq b.f.raw.u h.data.cut.ht.low) (show 2*q+(d+t)<2*q+c by omega),
    read_at _ (show d≤d+t by omega),Nat.add_sub_cancel_left,
    read_change _ (show d+t+l=t+(d+l) by omega),read_lt _ (show d+t<S by omega),
    read_change _ (show d+t+d=t+2*d by omega),
    read_lt _ (show d+t<2*d+l by omega),read_lt _ (show d+t<d+S by omega),
    read_lt _ (show d+t<2*d+2*l by omega),read_lt _ (show d+t<q by omega),
    show 2*q+(d+t)=n+t by omega] at row
  omega

theorem s_h (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) : b.f.B.coeff (c-p)=0 ∧ b.f.b.A.coeff (c-p)=0 ∧
    b.f.K.coeff (c-p)=0 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have uc : U.coeff c=1 := (h.hc.2.2.2 c).mpr (by omega)
  have z0 := f_ban b.f uc hs.at_s b.f.raw.b (show c+0=p+(c-p) by omega)
  have z1 := (m_off b.f z0).1
  refine ⟨z0,z1,?_⟩
  rw [Side.K,inner_k h.hc b.f.raw.hu _ (by omega),z1,read_lt _ (show c-p<c by omega),add_zero]

theorem s_light (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) : 1≤b.f.b.A.coeff (d+y)+2*b.f.b.A.coeff y+2*read y l b.f.b.A := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have a := s_short b h (show p≤i by omega) (by omega) (by omega)
  rw [read_at _ (le_refl i),Nat.sub_self,b.f.a0,
    read_lt _ (show i<j by omega),read_lt _ (show i<S by omega),read_lt _ ic,
    show 2*p+i=n+y by omega] at a
  have v := s_start b h (show y≤y+z by omega) (gain_id b.f)
  rw [read_lt _ (show y<d by omega)] at v
  have z1 := b.f.k3 hs lo (show i<n by omega) (by omega)
  have z2 := b.f.k3 hs lo (show i-p<n by omega) (by omega)
  have comp := (enough_pay b.f (t:=n+y)).2.2
  omega
end G112Audit
#check G112Audit.s_start
#print axioms G112Audit.s_start
#check G112Audit.s_h
#print axioms G112Audit.s_h
#check G112Audit.s_light
#print axioms G112Audit.s_light
