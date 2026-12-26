import MRoom112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem m_total (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (cp : c<p) :
    2≤(eqpay b.f).coeff (n+c) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨wk,w1,w2,w3,w4,w5,w6,w7,w8⟩ := m_room b h cp
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨co,ac,bc⟩ := m_cost b h cp
  have lt : b.f.money (p+x+c)<1 := by linarith only [co,b.f.raw.pos]
  have z := no_unit_at b.f hs ((h.hc.2.2.2 m).mpr (by omega)) (by omega) lt
  rw [real_cast b.f hs (by omega)] at z
  norm_cast at z
  have e := e_error b h b.f.b.A w4
  rw [z,show 2*p+(p+x+c)=n+c by omega] at e
  have short := h.short
  have u := b.f.frow hs (d_low b h) (show n+c<p+min j m+(p+min j m) by omega) (by omega)
  have low : Low (2*p+min j m) (err p U V) := by
    rw [err,show 2*p+min j m=p+(p+min j m) by omega]
    exact (lowX p).prod (d_low b h)
  rw [read_low (k:=p) (low.right _) (show n+c<2*p+min j m+p by omega),
    read_at _ (show 2*p≤n+c by omega),show n+c-2*p=p+x+c by omega,ac,
    read_at _ (show 3*p≤n+c by omega),show n+c-3*p=x+c by omega,bc] at u
  have z1 := (small_mark b.f hs (show p+x+c<j+p by omega)).1
  have z2 := (small_mark b.f hs (show p+x+c<S+p by omega)).1
  rw [eqpay,coeff_sub]
  omega

theorem m_pair (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (cp : c<p) (clt : c<d+l) :
    (gain b.f).coeff (n+c)+2=b.f.b.A.coeff (d+c)+2*read c l b.f.b.A+
      read c d b.f.b.A+read (d+c) q b.f.b.A := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨wk,w1,w2,w3,w4,w5,w6,w7,w8⟩ := m_room b h cp
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  have w := d_pair b h (gain_id b.f) w5 (by omega) (by omega)
  have nr : (gain b.f).coeff n=2 := by
    have z := d_pair b h (gain_id b.f) (show d<m by omega) (by omega) (by omega)
    rw [read_low (k:=c) (gain_low b.f ht) (show 2*q+d<2*q+c by omega),
      read_at _ (le_refl d),Nat.sub_self,b.f.a0,
      high_fill b hs vj (by rw [show p+j+d=p+S by omega];exact vs) (show d<p by omega) dp,
      read_lt _ (show d<d+l by omega),read_lt _ (show d<S by omega),
      read_lt _ (show d<2*d by omega),read_lt _ (show d<2*d+l by omega),
      read_lt _ (show d<d+S by omega),read_lt _ (show d<2*d+2*l by omega),
      read_lt _ (show d<q by omega),←ne] at z
    omega
  rw [show 2*q+(d+c)=n+c by omega,read_at _ (show c≤n+c by omega),Nat.add_sub_cancel,nr,
    read_at _ (show d≤d+c by omega),Nat.add_sub_cancel_left,high_fill b hs vp vc cp (by omega),
    read_change _ (show d+c+l=c+(d+l) by omega),read_change _ (show d+c+d=c+2*d by omega),
    read_lt _ (show d+c<S by omega),read_lt _ (show d+c<2*d+l by omega),
    read_lt _ (show d+c<d+S by omega),read_lt _ (show d+c<2*d+2*l by omega)] at w
  omega
end G112Audit
#check G112Audit.m_total
#print axioms G112Audit.m_total
#check G112Audit.m_pair
#print axioms G112Audit.m_pair
