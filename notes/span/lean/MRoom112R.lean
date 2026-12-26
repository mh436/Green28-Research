import KBoundary112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem m_room (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (cp : c<p) :
    q+d<m ∧ x<p ∧ x+c<j ∧ x+c<m ∧ p+x+c<2*m-c ∧
    d+c<m ∧ d+c<2*p ∧ p+x+c<2*min j m ∧ 2*r≤p := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  exact ⟨by omega,by omega,by omega,by omega,by omega,
    by omega,by omega,by omega,rp⟩

theorem m_cost (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (cp : c<p) :
    b.f.money (p+x+c)=1-b.f.a ∧ b.f.K.coeff (p+x+c)=1 ∧ b.f.K.coeff (x+c)=1 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  obtain ⟨wk,w1,w2,w3,w4,w5,w6,w7,w8⟩ := m_room b h cp
  have uk := (h.hc.2.2.2 c).mpr (by omega)
  have z := d_x b h w1
  have e : b.f.B.coeff (p+x)=1-b.f.a := by
    apply (value_p b.f hs (show p+x<2*p by omega)).2
    have lp : Low (2*p) (b.f.b.P-X^p*b.f.b.A) := by
      apply Low.strip _ b.f.raw.u
      rw [mul_comm _ U,pdef]
      exact ((d_low b h).mono (by omega)).right _
    have u := lp (p+x) (by omega)
    rw [coeff_sub,mul_comm (X^p),Nat.add_comm p x,coeff_mul_X_pow,
      low_bank_one b.f hs w1 z] at u
    rw [Nat.add_comm p x];omega
  have eq : b.f.money (p+x+c)=1-b.f.a := by
    have a := light_cost b.f vc z
    rw [show p+c+x=p+x+c by omega] at a
    have g := b.f.part uk (show c≤p+x+c by omega)
    rw [Nat.add_sub_cancel,e] at g
    exact le_antisymm a g
  have e1 := one_ledger b.f _ (.inr eq)
  have e2 := positiveB b.f uk (show 0<b.f.B.coeff (p+x) by rw [e];linarith only [b.f.raw.lt])
  rw [eqpay,coeff_sub,e2] at e1
  have e3 := positiveB b.f uk (show 0<b.f.B.coeff x by rw [z];norm_num)
  exact ⟨eq,by omega,(b.f.k2 hs lo (by omega) (by omega)).trans e3⟩
end G112Audit
#check G112Audit.m_room
#print axioms G112Audit.m_room
#check G112Audit.m_cost
#print axioms G112Audit.m_cost
