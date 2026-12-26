import SCost112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem s_positive_square (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) :
    0≤(dev p U V*dev p U V*b.f.b.A).coeff (n+c) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨x1,x2,x3,x4,x5,x6,x7,x8,x9,xa,xb,xc⟩ := s_big b h big
  let T : ZP := X^(p+i)
  have gap : Low (p+c) (T-dev p U V) := by
    have eq : T-dev p U V=X^(p+c)+X^(p+m)+X^(p+(2*m-c))+X^(p+2*m)-X^(p+j)-X^(p+S) := by
      rw [dev,emit h.data.form b.f.raw.hv (by omega) (by omega) (by omega),
        heavy_emit h.hc b.f.raw.hu]
      dsimp only [T]
      simp only [pow_add]
      ring
    rw [eq]
    exact (((((lowX _).plus ((lowX _).mono (by omega))).plus ((lowX _).mono (by omega))).plus
      ((lowX _).mono (by omega))).minus ((lowX _).mono (by omega))).minus
      ((lowX _).mono (by omega))
  have low : Low (p+i) (T+dev p U V) := (lowX _).plus (s_low b h)
  have cut := ((gap.prod low).right b.f.b.A) (n+c) (by omega)
  rw [show (T-dev p U V)*(T+dev p U V)=T*T-dev p U V*dev p U V by ring,
    sub_mul,coeff_sub,sub_eq_zero] at cut
  rw [←cut,show T*T=X^(p+i+(p+i)) by dsimp only [T];rw [←pow_add]]
  exact (small_mark b.f hs (show n+c<p+i+(p+i)+p by omega)).1

theorem s_total (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (big : p+q≤m) : 2≤(eqpay b.f).coeff (n+c) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have gap : Low p (U-1) := (heavy_quiet h.hc b.f.raw.hu).mono (by omega)
  have eq := second_order b.f.b.aa.symm b.f.raw.u gap
    (s_low b h) hs (show n+c<p+i+(p+i)+p by omega) le_rfl
  obtain ⟨w,v,_⟩ := s_paid b h big
  obtain ⟨a0,a1⟩ := s_errors b h big
  have a2 := s_positive_square b h big
  rw [read_at _ (show 2*p≤n+c by omega),show n+c-2*p=p+x+c by omega,
    read_at _ (show 3*p≤n+c by omega),show n+c-3*p=x+c by omega] at eq
  rw [eqpay,coeff_sub]
  unfold Side.K at w v ⊢
  omega
end G112Audit
#check G112Audit.s_positive_square
#print axioms G112Audit.s_positive_square
#check G112Audit.s_total
#print axioms G112Audit.s_total
