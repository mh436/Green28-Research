import UBase112R
import SCap112R
import TEnd112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem reflect_inputs (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) : ReflectNeed b p q n d i j S c m l r x y z := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have ins := s_marker b h
  have qi := s_qi b h
  have qj := s_qj b h
  rcases lt_or_ge m (p+q) with small|big
  · exact ⟨ins,qi,qj,by omega,by omega,s_near b h small⟩
  let u := 2*m-2*p-2*q
  have eu : 2*m=2*p+2*q+u := by dsimp only [u];omega
  obtain ⟨xx,ky,ul,ux,up,ud,um,gd,tm,gd2,ms,cu⟩ := s_width b h big eu
  exact ⟨ins,qi,qj,gd,tm,s_far b h big⟩

theorem no_strict (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) : False := t_end b h (reflect_inputs b h)

theorem no_chart (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (hc : Heavy U c m) (short : U.natDegree<4*q+5)
    (chart : G112.Chart b p q n d i j S c) : False := by
  obtain ⟨l,r,x,y,z,h0⟩ := chart_strict b h hc short chart
  exact no_strict b h0

theorem profile_span (profile : G112.Profile U V W p q) : 4*max p q+5≤U.natDegree := by
  obtain ⟨b,n,d,i,j,S,c,m,h,hc,_,_,_,chart⟩ := profile
  have pq := h.cut.st
  by_contra! small
  exact no_chart b h hc (by omega) chart

open G103.Label
theorem no_exception {R H E : Finset ℤ} (e : G112.Unresolved R H E) : False := by
  obtain ⟨l,r,i,j,_,_,_,a⟩ := e
  dsimp only at a
  rcases a.2 with forward|backward
  · exact (Nat.not_lt_of_ge (profile_span forward)) (Nat.lt_succ_of_le a.1)
  have bound := profile_span backward
  rw [max_comm] at bound
  exact (Nat.not_lt_of_ge bound) (Nat.lt_succ_of_le a.1)
end G112Audit
#check G112Audit.reflect_inputs
#print axioms G112Audit.reflect_inputs
#check G112Audit.no_strict
#print axioms G112Audit.no_strict
#check G112Audit.no_chart
#print axioms G112Audit.no_chart
#check G112Audit.profile_span
#print axioms G112Audit.profile_span
#check G112Audit.no_exception
#print axioms G112Audit.no_exception
