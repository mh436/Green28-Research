import TGap112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem t_prev (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (wk : W.coeff k=1) (ck : c≤k) (kp : k<c+p) :
    read (p+k) c (b.f.b.P+b.f.b.Q)=0 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have low : Low (2*p) (b.f.b.P-X^p*b.f.b.A) := by
    apply Low.strip _ b.f.raw.u
    rw [mul_comm _ U,pdef]
    exact ((s_low b h).mono (show 2*p≤p+i by omega)).right _
  have ord := table_order b.f.b b.f.raw.u b.f.raw.v b.f.head hs.at_s hs.low
  have uc := (h.hc.2.2.2 c).mpr (by omega)
  have off := h_null b wk uc
  rw [h_nat b.f hs kp,read_at _ ck] at off
  have w := low (p+k-c) (by omega)
  rw [coeff_sub,sub_eq_zero,show p+k-c=(k-c)+p by omega,
    mul_comm (X^p),coeff_mul_X_pow,off] at w
  rw [read_at _ (show c≤p+k by omega),coeff_add,
    ord.2.2.1 (p+k-c) (by omega),show p+k-c=(k-c)+p by omega,w,add_zero]

theorem t_inside (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (a : ReflectNeed b p q n d i j S c m l r x y z)
    (late : p+i≤m) (wk : W.coeff k=1) (edge : k=q ∨ k=q+d) :
    (b.f.b.P+b.f.b.Q).coeff (p+k) = read k j b.f.b.A := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have uc := (h.hc.2.2.2 c).mpr (by omega)
  obtain ⟨one,_,jq⟩ := t_late b h a late
  have pre := t_prev b h wk (by omega) (by omega)
  have off := h_null b wk b.f.raw.u
  rw [read_at _ (Nat.zero_le _),Nat.sub_zero] at off
  have ord := table_order b.f.b b.f.raw.u b.f.raw.v b.f.head hs.at_s hs.low
  have low : Low p (b.f.b.P+b.f.b.Q) := ord.1.plus (ord.2.2.1.mono (by omega))
  have eq := congrArg (fun P : ZP => P.coeff (p+k)) (t_pair b.f)
  dsimp only at eq
  rw [shift_inner h.hc b.f.raw.hu _ low (show p+k<p+m by omega),pre,add_zero,
    t_four h.data.form b.f.raw.hv (by omega) h.data.ij (by omega),
    off,t_cross b hs uc wk (by omega) one,read_lt _ (show k<S by omega),
    h_nat b.f hs (show k<j+p by omega)] at eq
  omega

theorem t_top (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (a : ReflectNeed b p q n d i j S c m l r x y z) (late : p+i≤m) :
    (b.f.F-b.f.K).coeff (p+2*m)=read (q+d) j b.f.b.A := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_s b h
  have cm := h.hc.2.1
  have above := (h.hc.2.2.2 (2*m-c)).mpr (by omega)
  have last := (h.hc.2.2.2 (2*m)).mpr (by omega)
  have one := (t_late b h a late).2.1
  have b0 := m_sat b.f last b.f.raw.u (by omega) b.f.raw.b (show 2*m+0=0+2*m by omega)
  have b1 := m_sat b.f above b.f.raw.u (by omega) one
    (show 2*m-c+z=0+(2*m-i) by omega)
  rw [t_pay,t_four h.data.form b.f.raw.hv (by omega) h.data.ij (by omega),
    (t_off b.f b0).2,read_at _ (show i≤2*m by omega),(t_off b.f b1).2,
    read_at _ (show j≤2*m by omega),read_at _ (show S≤2*m by omega),
    show 2*m-j=p+(q+d) by omega,show 2*m-S=p+q by omega,
    t_inside b h a late wd (.inr rfl),t_inside b h a late wq (.inl rfl),a.qj]
  ring
end G112Audit
#check G112Audit.t_prev
#print axioms G112Audit.t_prev
#check G112Audit.t_inside
#print axioms G112Audit.t_inside
#check G112Audit.t_top
#print axioms G112Audit.t_top
