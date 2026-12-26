import KSum112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem k_forbid (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) : read q j b.f.b.A=0 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  rcases every_read b.f hs (show q<j+p by omega) with w|⟨_,t,e,a⟩
  · exact w
  have z := kernel_zero b ws a
  rw [show q+S+t=n by omega] at z
  have v := (zero_delay b h.data.cut h.data.beta h.alpha).2.2.1
  omega

theorem k_cut (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) (alt : t=j ∨ t=S) :
    1+b.f.K.coeff t+b.f.K.coeff (t-p)≤(gain b.f).coeff (2*p+t) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨xr,ce,jm,sm,dp0,lt1,lt2,lt3,l4,cq1⟩ := k_room b h jq
  have z := b.f.frow hs (d_low b h) (show 2*p+t<p+min j m+(p+min j m) by omega) (by omega)
  have low : Low (2*p+j) (err p U V) := by
    rw [err,show 2*p+j=p+(p+j) by omega]
    exact (lowX p).prod ((d_low b h).mono (by omega))
  rw [read_low (k:=p) (low.right _) (show 2*p+t<2*p+j+p by omega),
    read_at _ (show 2*p≤2*p+t by omega),Nat.add_sub_cancel_left,
    read_at _ (show 3*p≤2*p+t by omega),show 2*p+t-3*p=t-p by omega] at z
  have e := e_error b h b.f.b.A (show t<2*m-c by omega)
  rw [read_lt _ (show t<m by omega)] at e
  have pay := (enough_pay b.f (t:=2*p+t)).2.2
  rw [eqpay,coeff_sub] at pay
  have u : 1≤read t j b.f.b.A+read t S b.f.b.A := by
    rcases alt with ea|ea
    · rw [ea,read_at _ (le_refl j),Nat.sub_self,b.f.a0,read_lt _ (show j<S by omega)];omega
    have w := (small_mark b.f hs (show S<j+p by omega)).1
    rw [ea,read_at _ (le_refl S),Nat.sub_self,b.f.a0]
    omega
  omega

theorem k_two (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) (alt : t=j ∨ t=S) :
    1≤(gain b.f).coeff (2*p+t) ∧
    ((gain b.f).coeff (2*p+t)=1 → b.f.K.coeff t=0 ∧ b.f.K.coeff (t-p)=0) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨xr,ce,jm,sm,dp0,lt1,lt2,lt3,l4,cq1⟩ := k_room b h jq
  have z := k_cut b h jq alt
  have p1 := b.f.k3 hs lo (show t<n by omega) (by omega)
  have p2 := b.f.k3 hs lo (show t-p<n by omega) (by omega)
  omega
end G112Audit
#check G112Audit.k_forbid
#print axioms G112Audit.k_forbid
#check G112Audit.k_cut
#print axioms G112Audit.k_cut
#check G112Audit.k_two
#print axioms G112Audit.k_two
