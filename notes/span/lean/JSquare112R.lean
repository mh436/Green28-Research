import JApprox112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem dev_square (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (A : ZP) :
    (dev p U V*dev p U V*A).coeff (n+p)=read p j A+
    2*read p S A+read p (S+d) A := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  let T : ZP := X^(p+j)+X^(p+S)
  have gap : Low (p+m) (T-dev p U V) := by
    have eq : T-dev p U V=X^(p+m)+X^(p+(2*m-c))+X^(p+2*m) := by
      rw [dev,emit h.data.form b.f.raw.hv (by omega) cj (by omega),
        heavy_emit h.hc b.f.raw.hu]
      dsimp only [T]
      simp only [pow_add]
      ring
    rw [eq]
    exact ((lowX _).plus ((lowX _).mono (by omega))).plus ((lowX _).mono (by omega))
  have low : Low (p+j) (T+dev p U V) :=
    ((lowX _).plus ((lowX _).mono (by omega))).plus ((lows h.data.cut.f).mono (by omega))
  have cut := ((gap.prod low).right A) (n+p) (by omega)
  rw [show (T-dev p U V)*(T+dev p U V)=T*T-dev p U V*dev p U V by ring,
    sub_mul,coeff_sub,sub_eq_zero] at cut
  rw [←cut,show T*T=X^(n+j)+X^(n+S)+X^(n+S)+X^(n+(S+d)) by
    dsimp only [T];rw [nj,sd];simp only [pow_add,two_mul];ring]
  simp only [add_mul,coeff_add,
    show ∀ k, (X^k*A).coeff (n+p)=read (n+p) k A from fun _ => rfl]
  rw [read_change _ (j:=p) (y:=j) (show n+p+j=p+(n+j) by omega),
    read_change _ (j:=p) (y:=S) (show n+p+S=p+(n+S) by omega),
    read_change _ (j:=p) (y:=S+d) (show n+p+(S+d)=p+(n+(S+d)) by omega)]
  ring

theorem mark_middle (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) :
    read (p+j) m b.f.b.A=0 := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  obtain ⟨_,_,vj,_⟩ := light_zeros b h
  have y := (b.f.act_hit vj).2.trans_lt (show 1-b.f.a<1 by linarith [b.f.raw.pos])
  have w := small_mark b.f hs (show p+j<m+p by omega)
  by_contra bad
  have hit : read (p+j) m b.f.b.A=1 := by omega
  obtain ⟨k,e,u⟩ := mark_is b.f hs (by omega) hit
  have z := b.f.part ((h.hc.2.2.2 m).mpr (by omega)) (show m≤p+j by omega)
  rw [show p+j-m=k by omega,u] at z
  exact (not_le_of_lt y) z
end G112Audit
#check G112Audit.dev_square
#print axioms G112Audit.dev_square
#check G112Audit.mark_middle
#print axioms G112Audit.mark_middle
