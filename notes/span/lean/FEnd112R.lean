import FLimit112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem f_end (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : 2*q<c+j) (mg : q+d<2*c) : False := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := e_band b h jl mg
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  have hs := h.data.cut.hs
  have xx := f_zero b h jl mg
  obtain ⟨t,eq,w⟩ := f_place b h jl mg
  have top := (h.hc.2.2.2 (2*m)).mpr (by omega)
  have val := f_limit b h jl mg
  have lt : b.f.money (4*p)<1 := val.trans_lt b.f.raw.lt
  have row := real_full b.f h.hc (4*p)
  rw [real_at _ (show c≤4*p by omega),
    f_ban b.f top vp w (show 2*m+t=p+4*p by omega),
    f_ban b.f top vc w (show 2*m+t=p+c+(4*p-c) by omega),
    no_unit_at b.f hs ((h.hc.2.2.2 (2*m-c)).mpr (by omega)) (by omega) lt,
    no_unit_at b.f hs top (by omega) lt,real_at _ (show m≤4*p by omega)] at row
  have e := early_cost b.f hs h.hc (show 4*p-m<p+c by omega) (by omega)
  have y := light _ b.f.raw.pos b.f.cubic
  rcases e with e|e <;> linarith only [e,row,val,y,lt]

theorem f_split (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) : c+j≤2*q ∨ 2*c≤q+d := by
  by_contra! bad
  exact f_end b h bad.1 bad.2
end G112Audit
#check G112Audit.f_end
#print axioms G112Audit.f_end
#check G112Audit.f_split
#print axioms G112Audit.f_split
