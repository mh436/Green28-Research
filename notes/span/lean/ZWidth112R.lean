import KBoundary112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem z_width (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) (mg : d+l≤c) (yj : j=p+x+y) :
    0<y ∧ y≤r ∧ y<l ∧ d+y<p ∧ d+y<c ∧
    2*d+y<m ∧ 2*d+y<2*c ∧ 2*d+y<p+c ∧
    p+2*m=3*q+(2*d+y) ∧ (S≤q → 2*d+y<c) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨xr,ce,jm,sm,dp0,lt1,lt2,lt3,l4,cq1⟩ := k_room b h jq
  exact ⟨by omega,by omega,by omega,by omega,by omega,by omega,
      by omega,by omega,by omega,fun _ => by omega⟩
end G112Audit
#check G112Audit.z_width
#print axioms G112Audit.z_width
