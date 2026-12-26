import MPlace112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem m_sat (f : Side U V U W) (uk : U.coeff k=1) (ui : U.coeff i=1)
    (ne : k≠i) (one : f.B.coeff t=1) (eq : k+t=i+y) : f.B.coeff y=0 := by
  have a : (act f.a U V).coeff k=1 := by
    rw [realAct,uk,G109.heavyOnly f.raw uk];push_cast;ring
  have sp := actPos f.raw.pos f.raw.hu f.raw.hv (Or.inl (ui.trans_ne one_ne_zero))
  exact le_antisymm (le_of_not_gt fun v =>
    saturated f.raw.am f.raw.hb f.raw.bin eq ne a one sp v) (f.raw.hb _)

theorem m_trace (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (lt : t<m) :
    let R := b.f.b.P-X^p*b.f.b.A
    R.coeff (p+t)+read (p+t) c R = read t j b.f.b.A+read t S b.f.b.A := by
  intro R
  have cm := h.hc.2.1
  have low : Low p R := by
    apply Low.strip _ b.f.raw.u
    dsimp only [R]
    rw [mul_comm _ U,pdef]
    exact ((d_low b h).mono (by omega)).right _
  have u := e_error b h b.f.b.A (show t<2*m-c by omega)
  rw [read_lt _ lt,sub_zero,err,mul_assoc,mul_comm (X^p),
    show 2*p+t=p+t+p by omega,coeff_mul_X_pow,←pdef] at u
  change (U*R).coeff (p+t)=_ at u
  rw [shift_inner h.hc b.f.raw.hu R low (by omega)] at u
  exact u

theorem m_kill (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (cp : c<p) (clt : c<d+l) :
    j≤2*c ∧ b.f.b.P.coeff (p+(q+d))=0 ∧ b.f.b.A.coeff (q+d)=0 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  have cm := h.hc.2.1
  obtain ⟨t,eq,unit⟩ := m_place b h cp clt
  have uk := (h.hc.2.2.2 (2*m-c)).mpr (by omega)
  have uc := (h.hc.2.2.2 c).mpr (by omega)
  have z := m_sat b.f uk uc (by omega) unit
    (show 2*m-c+t=c+(p+(q+d)) by omega)
  have w := shifted_zero b wd b.f.raw.b
  rw [Nat.add_zero] at w
  have k := b.f.part b.f.raw.u (show 0≤q+d by omega)
  rw [Nat.sub_zero,w] at k
  exact ⟨by omega,(m_off b.f z).2,(m_off b.f (le_antisymm k (b.f.raw.hb _))).1⟩
end G112Audit
#check G112Audit.m_sat
#print axioms G112Audit.m_sat
#check G112Audit.m_trace
#print axioms G112Audit.m_trace
#check G112Audit.m_kill
#print axioms G112Audit.m_kill
