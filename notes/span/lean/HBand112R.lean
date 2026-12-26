import GEnd112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem h_zero (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (xt : x<p) : c<p+x ∧ b.f.b.A.coeff (p+x-c)=0 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  have ce := d_order b h
  have z := d_x b h xt
  have nh : b.f.B.coeff (p+x-c)≠1 := by
    intro u0
    have cf := (h.hc.2.2.2 c).mpr (by omega)
    have g := f_ban b.f cf vp u0 (show c+(p+x-c)=p+x by omega)
    exact one_ne_zero (z.symm.trans g)
  have u := (b.f.lowBit h.data.cut.hs (show p+x-c<p by omega)).resolve_right
    (fun r => nh r.2)
  refine ⟨?_,u⟩
  by_contra! a
  rw [show p+x-c=0 by omega,b.f.raw.b] at nh
  exact nh rfl

theorem h_bracket (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (mg : q+d<2*c) :
    (j≤q ∧ x<r) ∨ (q<j ∧ 0<x ∧ c+d≤q ∧ j≤p+d ∧ r<d ∧ x<r) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have ⟨u,v⟩ := g_window b h mg
  rcases le_or_gt j q with a|a
  · exact .inl ⟨a,by omega⟩
  have cd := (d_clip b h a mg).1
  have pos : 0<x := by omega
  have f := f_gap b h pos (by omega) (by omega)
  exact .inr ⟨a,pos,cd,f,by omega,by omega⟩

theorem h_band (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (mg : q+d<2*c) :
    c<p+x ∧ j≤q+x ∧ c+j≤2*q ∧ x<r ∧ 2*r≤p ∧
    x+l<p ∧ x+l<c ∧ l<p ∧ p+x+l<m ∧ j<m ∧ r<c ∧ (j≤q ∨ (c+d≤q ∧ r<d)) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have ⟨u,v⟩ := g_window b h mg
  have bracket := h_bracket b h mg
  have xr : x<r := by rcases bracket with a|a <;> omega
  have ce := (h_zero b h (by omega)).1
  refine ⟨ce,u,v,xr,rp,?_,?_,?_,?_,?_,?_,?_⟩ <;> rcases bracket with a|a <;> omega
end G112Audit
#check G112Audit.h_zero
#print axioms G112Audit.h_zero
#check G112Audit.h_bracket
#print axioms G112Audit.h_bracket
#check G112Audit.h_band
#print axioms G112Audit.h_band
