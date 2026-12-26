import SUnit112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem s_bound (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) : b.f.B.coeff (p+x+c)≤1-b.f.a := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have v := pair_le (bitNN b.f.raw.hv) b.f.raw.hb p (p+x+c)
  rw [lift_coeff,hs.at_s,Int.cast_one,one_mul] at v
  have le := b.f.part ((h.hc.2.2.2 c).mpr (by omega)) (show c≤p+(p+x+c) by omega)
  rw [show p+(p+x+c)-c=2*p+x by omega,s_second b h] at le
  have cp := b.f.cost (p+(p+x+c))
  exact le_of_mul_le_mul_left (by
    linarith only [le,cp.2.2,b.f.mass (p+(p+x+c)),mul_le_mul_of_nonneg_left v b.f.raw.pos.le])
    b.f.raw.pos

theorem s_less (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) : b.f.money (p+x+c)<1 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have ux := s_x b h (by omega)
  have dm : Low (2*p) (dev p U V) := (s_low b h).mono (by omega)
  have u := h_money b.f hs dm h.hc (show p+x+c<p+m by omega) (by omega)
  rw [read_at _ (show p+c≤p+x+c by omega),show p+x+c-(p+c)=x by omega,
    low_bank_one b.f hs (by omega) ux,Int.cast_one] at u
  have a := h_asset b.f hs lo dm h.hc (show p+x+c<p+m by omega) (by omega) (by omega) (by omega)
  have w : b.f.K.coeff (p+x+c)≤1 := by
    have := b.f.k3 hs lo (show p+x+c<n by omega) (by omega)
    omega
  have uk : (b.f.K.coeff (p+x+c):ℝ)≤1 := by exact_mod_cast w
  have ak : (0:ℝ)≤b.f.b.A.coeff (p+x+c) := by exact_mod_cast a
  linarith only [s_bound b h,light _ b.f.raw.pos b.f.cubic,u,uk,ak]

theorem s_tag (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) : b.f.B.coeff (x+z)=1 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨x1,x2,x3,x4,x5,x6,x7,x8,x9,xa,xb,xc⟩ := s_big b h big
  have uc := (h.hc.2.2.2 c).mpr (by omega)
  have ux := s_x b h (by omega)
  have ep := (s_fraction b h (by omega) ux).1
  have off := m_sat b.f uc b.f.raw.u (by omega) ux (show c+x=0+(x+c) by omega)
  have ft := positiveB b.f uc (show 0<b.f.B.coeff (p+x) by rw [ep];linarith only [b.f.raw.lt])
  have sm := s_less b h
  have eq := b.f.mass (p+(x+c))
  rw [real_four b.f h.data.form (by omega) h.data.ij (by omega),off,real_at _ (show i≤x+c by omega),
    show x+c-i=x+z by omega,real_before _ (show x+c<j by omega),real_before _ (show x+c<S by omega),
    ←Nat.add_assoc,ft,Int.cast_one] at eq
  exact (b.f.below hs xa).1.resolve_left (fun no => by rw [no] at eq;linarith only [eq,sm])
end G112Audit
#check G112Audit.s_bound
#print axioms G112Audit.s_bound
#check G112Audit.s_less
#print axioms G112Audit.s_less
#check G112Audit.s_tag
#print axioms G112Audit.s_tag
