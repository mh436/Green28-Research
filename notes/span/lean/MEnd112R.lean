import MTrace112R
import ZEnd112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem m_no (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (cp : c<p) (clt : c<d+l) (sg : read (q+d) j b.f.b.A=1) : False := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨wk,w1,w2,w3,w4,w5,w6,w7,w8⟩ := m_room b h cp
  have k := (h.hc.2.2.2 c).mpr (by omega)
  obtain ⟨jt,ps,ab⟩ := m_kill b h cp clt
  let R := b.f.b.P-X^p*b.f.b.A
  have z : Low (p+min j m) R := by
    apply Low.strip _ b.f.raw.u
    dsimp only [R]
    rw [mul_comm _ U,pdef]
    exact (d_low b h).right _
  have a : R.coeff (p+(q+d))=0 := by
    dsimp only [R]
    rw [coeff_sub,mul_comm (X^p),Nat.add_comm p (q+d),coeff_mul_X_pow,
      Nat.add_comm (q+d) p,ps,ab,sub_zero]
  have u := m_trace b h wk
  change R.coeff (p+(q+d))+read (p+(q+d)) c R=_ at u
  rw [a,zero_add,sg,read_at _ (show c≤p+(q+d) by omega),
    show p+(q+d)-c=p+(q+d-c) by omega] at u
  have u0 := m_trace b h (show q+d-c<m by omega)
  change R.coeff (p+(q+d-c))+read (p+(q+d-c)) c R=_ at u0
  rw [read_low z (show p+(q+d-c)<p+min j m+c by omega),
    read_lt _ (show q+d-c<S by omega)] at u0
  have nn := (small_mark b.f hs (show q+d<S+p by omega)).1
  obtain ⟨t,ft,one⟩ := mark_is b.f hs (show q+d<j+p by omega) sg
  have ub := (small_mark b.f hs (show q+d-c<j+p by omega)).2
  obtain ⟨y,fy,wy⟩ := mark_is b.f hs (show q+d-c<j+p by omega) (by omega)
  have off := m_sat b.f b.f.raw.u k (by omega) one (show 0+t=c+y by omega)
  exact one_ne_zero (wy.symm.trans off)

theorem m_short (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) : q<j := by
  by_contra! jq
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨xr,ce,jm,sm,dp0,lt1,lt2,lt3,l4,cq1⟩ := k_room b h jq
  have z := h_end b h
  exact m_no b h (by omega) (z_end b h jq) (k_budget b h jq).2.2.2.1
end G112Audit
#check G112Audit.m_no
#print axioms G112Audit.m_no
#check G112Audit.m_short
#print axioms G112Audit.m_short
