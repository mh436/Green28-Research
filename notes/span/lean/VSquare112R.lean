import VTally112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

/- Keep both signed arrivals.  In the mixed term a negative index
must remain a shifted read, not a truncated natural subtraction. -/
set_option maxHeartbeats 680000 in
theorem v_square (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) (A : ZP) :
    (dev p U V*dev p U V*A).coeff (n+q)=read (q+p+x) (i+i) A-
      2*read (q+p+x) (i+c) A+read (q+p+x) (c+c) A := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  let T : ZP := X^(p+i)-X^(p+c)
  have gap : Low (p+q) (T-dev p U V) := by
    have eq : T-dev p U V=X^(p+m)+X^(p+(2*m-c))+X^(p+2*m)-X^(p+j)-X^(p+S) := by
      rw [dev,emit h.data.form b.f.raw.hv (by omega) (by omega) (by omega),
        heavy_emit h.hc b.f.raw.hu]
      dsimp only [T]
      simp only [pow_add]
      ring
    rw [eq]
    have h0 : Low (p+q) (X^(p+m) : ZP) := (lowX _).mono (by omega)
    exact (((h0.plus ((lowX _).mono (by omega))).plus
      ((lowX _).mono (by omega))).minus ((lowX _).mono (by omega))).minus
      ((lowX _).mono (by omega))
  have low : Low (p+i) (T+dev p U V) :=
    ((lowX (p+i)).minus ((lowX _).mono (by omega))).plus (s_low b h)
  have cut := ((gap.prod low).right A) (n+q) (by omega)
  rw [show (T-dev p U V)*(T+dev p U V)=T*T-dev p U V*dev p U V by ring,
    sub_mul,coeff_sub,sub_eq_zero] at cut
  rw [←cut,show T*T=X^(2*p+(i+i))-X^(2*p+(i+c))-X^(2*p+(i+c))+X^(2*p+(c+c)) by
    dsimp only [T];simp only [two_mul,pow_add];ring]
  simp only [add_mul,sub_mul,coeff_add,coeff_sub,
    show ∀ k, (X^k*A).coeff (n+q)=read (n+q) k A from fun _ => rfl]
  rw [read_change _ (j:=q+p+x) (y:=i+i) (show n+q+(i+i)=q+p+x+(2*p+(i+i)) by omega),
    read_change _ (j:=q+p+x) (y:=i+c) (show n+q+(i+c)=q+p+x+(2*p+(i+c)) by omega),
    read_change _ (j:=q+p+x) (y:=c+c) (show n+q+(c+c)=q+p+x+(2*p+(c+c)) by omega)]
  ring
end G112Audit
#check G112Audit.v_square
#print axioms G112Audit.v_square
