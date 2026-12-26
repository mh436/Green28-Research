import MTally112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem m_off (f : Side U V U W) (off : f.B.coeff t=0) :
    f.b.A.coeff t=0 ∧ f.b.P.coeff t=0 := by
  have v := f.b.entry t
  rw [off] at v
  have a := f.ind (f.b.A.coeff t+f.b.Q.coeff t) (-f.b.P.coeff t)
    (f.b.Q.coeff t) (by push_cast;norm_num at v;linarith only [v])
  omega

theorem m_price (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (cp : c<p) :
    b.f.b.A.coeff (d+c)+read (d+c) q b.f.b.A≤1 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨wk,w1,w2,w3,w4,w5,w6,w7,w8⟩ := m_room b h cp
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  rcases every_read b.f hs (show d+c<q+p by omega) with z|⟨z,y,eq,unit⟩
  · have a := h_p b.f hs ((d_low b h).mono (by omega)) w6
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

theorem m_place (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (cp : c<p) (clt : c<d+l) : ∃ t, t+j=2*c ∧ b.f.B.coeff t=1 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have e := m_total b h cp
  have s := (enough_pay b.f (t:=n+c)).2.2
  have v := m_pair b h cp clt
  have w := m_price b h cp
  have a := (small_mark b.f hs (show c<d+p by omega)).2
  have u := (small_mark b.f hs (show c<l+p by omega)).2
  obtain ⟨t,eq,z⟩ := mark_is b.f hs (show c<l+p by omega) (by omega)
  exact ⟨t,by omega,z⟩
end G112Audit
#check G112Audit.m_off
#print axioms G112Audit.m_off
#check G112Audit.m_price
#print axioms G112Audit.m_price
#check G112Audit.m_place
#print axioms G112Audit.m_place
