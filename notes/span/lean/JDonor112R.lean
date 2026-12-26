import JRoot112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem forced_unit (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (tp : t<p) (th : t<j+c)
    (don : read t j b.f.b.A=1 ∨ read t S b.f.b.A=1) :
    b.f.b.A.coeff t=0 ∧ b.f.B.coeff (p+t)=1-b.f.a := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  obtain ⟨vp,_,vj,vs,_⟩ := light_zeros b h
  have sum : b.f.b.A.coeff t=0 ∧ read t j b.f.b.A+read t S b.f.b.A=1 := by
    rcases don with one|one
    · obtain ⟨x,xe,xu⟩ := mark_is b.f hs (by omega) one
      have no := low_bank_zero b.f hs tp (G112.avoid b vj vp (by omega) xu (by omega))
      have z := small_mark b.f hs (show t<S+p by omega)
      have ns : read t S b.f.b.A≠1 := by
        intro hit
        obtain ⟨y,ye,yu⟩ := mark_is b.f hs (by omega) hit
        exact G112.avoid b vj vs (by omega) xu (by omega) yu
      omega
    obtain ⟨x,xe,xu⟩ := mark_is b.f hs (by omega) one
    have no := low_bank_zero b.f hs tp (G112.avoid b vs vp (by omega) xu (by omega))
    have z := small_mark b.f hs (show t<j+p by omega)
    have nj0 : read t j b.f.b.A≠1 := by
      intro hit
      obtain ⟨y,ye,yu⟩ := mark_is b.f hs (by omega) hit
      exact G112.avoid b vs vj (by omega) xu (by omega) yu
    omega
  refine ⟨sum.1,(value_p b.f hs (show p+t<2*p by omega)).2 ?_⟩
  rw [p_level b h tp th,sum.2,sum.1,zero_add]

theorem light_near (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (ly : y=0 ∨ y=d) (ty : t=l+y) :
    b.f.b.A.coeff t=0 ∧ b.f.B.coeff (p+t)=0 ∧ V.coeff (p+(c+t))=1 := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  obtain ⟨_,_,vj,vs,_⟩ := light_zeros b h
  have v : V.coeff (p+(c+t))=1 := by
    rcases ly with a|a
    · rwa [show c+t=j by omega]
    rwa [show c+t=S by omega]
  have z : b.f.b.A.coeff t=0 := by
    rcases ly with a|a
    · rw [show t=l by omega,(low_four b h lq).2.1]
    rw [show t=d+l by omega,(low_four b h lq).2.2.1]
  refine ⟨z,?_,v⟩
  have cost := (b.f.act_hit v).2
  rw [show p+(c+t)=c+(p+t) by omega] at cost
  exact no_cash b.f ((h.hc.2.2.2 c).mpr (by omega))
    (by linarith only [cost,b.f.raw.pos]) (low_natural b h (by omega) (by omega) z)
end G112Audit
#check G112Audit.forced_unit
#print axioms G112Audit.forced_unit
#check G112Audit.light_near
#print axioms G112Audit.light_near
