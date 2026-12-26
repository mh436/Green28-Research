import SLift112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem s_paid (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) :
    b.f.K.coeff (p+x+c)=1 ∧ b.f.K.coeff (x+c)=1 ∧ read (p+x+c) m b.f.b.A=0 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_s b h
  obtain ⟨x1,x2,x3,x4,x5,x6,x7,x8,x9,xa,xb,xc⟩ := s_big b h big
  have uc := (h.hc.2.2.2 c).mpr (by omega)
  have ux := s_x b h (by omega)
  have ep := (s_fraction b h (by omega) ux).1
  have eq : b.f.money (p+x+c)=1-b.f.a := by
    have a := light_cost b.f vi (s_tag b h big)
    rw [show p+i+(x+z)=p+x+c by omega] at a
    have g := b.f.part uc (show c≤p+x+c by omega)
    rw [Nat.add_sub_cancel,ep] at g
    exact le_antisymm a g
  have e1 := one_ledger b.f _ (.inr eq)
  have e2 := positiveB b.f uc (show 0<b.f.B.coeff (p+x) by rw [ep];linarith only [b.f.raw.lt])
  rw [eqpay,coeff_sub,e2] at e1
  have e3 := positiveB b.f uc (show 0<b.f.B.coeff x by rw [ux];norm_num)
  have no := no_unit_at b.f hs ((h.hc.2.2.2 m).mpr (by omega)) x3 (s_less b h)
  rw [real_cast b.f hs (by omega)] at no
  norm_cast at no
  exact ⟨by omega,(b.f.k2 hs lo (by omega) (by omega)).trans e3,no⟩

theorem s_errors (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) :
    0≤(err p U V*b.f.b.A).coeff (n+c) ∧ read (n+c) p (err p U V*b.f.b.A)=0 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨x1,x2,x3,x4,x5,x6,x7,x8,x9,xa,xb,xc⟩ := s_big b h big
  have ux := s_x b h (by omega)
  have uz := s_tag b h big
  have e1 := (s_fraction b h (by omega) ux).2
  have e2 := (s_fraction b h (by omega) uz).2
  have w := s_error b h b.f.b.A x4
  rw [read_at _ (show i≤p+x+c by omega),show p+x+c-i=p+(x+z) by omega,e2,
    read_at _ (show c≤p+x+c by omega),Nat.add_sub_cancel,e1,(s_paid b h big).2.2,
    show 2*p+(p+x+c)=n+c by omega] at w
  have w1 := (small_mark b.f hs (show p+x+c<j+p by omega)).1
  have w2 := (small_mark b.f hs (show p+x+c<S+p by omega)).1
  have v := s_error b h b.f.b.A (show x+c<2*m-c by omega)
  rw [read_at _ (show i≤x+c by omega),show x+c-i=x+z by omega,low_bank_one b.f hs xa uz,
    read_at _ (show c≤x+c by omega),Nat.add_sub_cancel,low_bank_one b.f hs (by omega) ux,
    read_lt _ (show x+c<j by omega),read_lt _ (show x+c<S by omega),read_lt _ (show x+c<m by omega)] at v
  rw [read_at _ (show p≤n+c by omega),show n+c-p=2*p+(x+c) by omega]
  omega
end G112Audit
#check G112Audit.s_paid
#print axioms G112Audit.s_paid
#check G112Audit.s_errors
#print axioms G112Audit.s_errors
