import SHigher112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem s_price (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) :
    b.f.b.A.coeff (d+c)+read (d+c) q b.f.b.A≤1 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨x1,x2,x3,x4,x5,x6,x7,x8,x9,xa,xb,xc⟩ := s_big b h big
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_s b h
  rcases every_read b.f hs (show d+c<q+p by omega) with z|⟨z,y,eq,unit⟩
  · have a := h_p b.f hs ((s_low b h).mono (by omega)) x8
    have e := (small_mark b.f hs (show d+c<p+p by omega)).2
    have ef : (read (d+c) p b.f.b.A:ℝ)≤1 := by exact_mod_cast e
    have lt : (b.f.b.A.coeff (d+c):ℝ)<2 := by
      linarith only [mul_le_mul_of_nonneg_left ef b.f.raw.pos.le,
        b.f.raw.lt,b.f.raw.bound (d+c),a]
    have lt0 : b.f.b.A.coeff (d+c)<2 := by exact_mod_cast lt
    omega
  have g := shifted_zero b wq unit
  rw [←eq] at g
  have hb := b.f.part b.f.raw.u (show 0≤d+c by omega)
  rw [Nat.sub_zero,g] at hb
  have off := (m_off b.f (le_antisymm hb (b.f.raw.hb _))).1
  omega


theorem s_gain_n (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) : (gain b.f).coeff n=2 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_s b h
  have z0 := s_start b h (show 0≤y+z by omega) (gain_id b.f)
  rw [Nat.add_zero,Nat.add_zero,
    high_fill b hs vj (by rw [show p+j+d=p+S by omega];exact vs) (show d<p by omega) dp,
    read_lt _ lp,read_lt _ dp,b.f.a0] at z0
  omega

theorem s_length (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) : l≤c := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_s b h
  obtain ⟨x1,x2,x3,x4,x5,x6,x7,x8,x9,xa,xb,xc⟩ := s_big b h big
  by_contra! bad
  have uc := (h.hc.2.2.2 c).mpr (by omega)
  have off := m_sat b.f uc b.f.raw.u (by omega) b.f.raw.b (show c+0=0+c by omega)
  have w := s_pair b h (gain_id b.f) x7 (by omega) (by omega)
  rw [show 2*q+(d+c)=n+c by omega,read_at _ (show c≤n+c by omega),Nat.add_sub_cancel,s_gain_n b h,
    read_at _ (show d≤d+c by omega),Nat.add_sub_cancel_left,(m_off b.f off).1,
    read_lt _ (show d+c<d+l by omega),read_change _ (show d+c+d=c+2*d by omega),
    read_lt _ (show d+c<S by omega),read_lt _ (show d+c<2*d+l by omega),
    read_lt _ (show d+c<d+S by omega),read_lt _ (show d+c<2*d+2*l by omega)] at w
  have y1 := s_price b h big
  have y2 : read c d b.f.b.A≤1 := by
    rcases lt_or_ge c (d+p) with u|u
    · exact (small_mark b.f hs u).2
    have w0 := (s_fraction b h hs.pos b.f.raw.b).2
    rw [Nat.add_zero] at w0
    rw [read_at _ (show d≤c by omega),show c-d=p by omega]
    exact le_of_eq w0
  have y3 := (enough_pay b.f (t:=n+c)).2.2
  have y4 := s_total b h big
  omega
end G112Audit
#check G112Audit.s_price
#print axioms G112Audit.s_price
#check G112Audit.s_gain_n
#print axioms G112Audit.s_gain_n
#check G112Audit.s_length
#print axioms G112Audit.s_length
