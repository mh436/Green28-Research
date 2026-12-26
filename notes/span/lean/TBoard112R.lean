import TMarks112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

set_option maxHeartbeats 650000 in
theorem t_table (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (a : ReflectNeed b p q n d i j S c m l r x y z) :
    (U*(b.f.F-b.f.K)).coeff (p+2*m) =
      read (q+(d+l)) i (b.f.b.A+b.f.b.P)+
      2*read (q+d) i (b.f.b.A+b.f.b.P)+
      read (q+d) j (b.f.b.A+b.f.b.P)+read q S b.f.b.A := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_s b h
  let A := b.f.b.A+b.f.b.P
  have h0 := h_null b ws b.f.raw.u
  rw [read_at _ (Nat.zero_le _),Nat.sub_zero] at h0
  have h1 := h_edge b wl b.f.raw.u (show q+S+0=q+(d+l)+i by omega)
  have h2 := h_edge b wd b.f.raw.u (show q+S+0=q+d+j by omega)
  have h3 := h_edge b wq b.f.raw.u (show q+S+0=q+S by omega)
  have hs := h.data.cut.hs
  rw [h_true,show p+2*m=2*p+(q+S) by omega,
    h_array h.data.form b.f.raw.hv (by omega) h.data.ij (by omega),
    h0,h1,h2,h3,
    read_change A (show q+S+i=q+(d+l)+(i+i) by omega),
    read_change A (show q+S+i=q+d+(i+j) by omega),
    read_change A (show q+S+i=q+(i+S) by omega),
    read_change A (show q+S+j=q+d+(j+j) by omega),
    read_change A (show q+S+j=q+(j+S) by omega),
    read_change A (show q+S+S=q+(S+S) by omega)]
  dsimp only [A]
  rw [h_nat b.f hs (show q<i+p by omega),a.qi,
    h_nat b.f hs (show q<j+p by omega),a.qj,
    h_nat b.f hs (show q<S+p by omega)]
  ring

theorem t_first (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (a : ReflectNeed b p q n d i j S c m l r x y z) (late : p+i≤m) :
    (U*(b.f.F-b.f.K)).coeff (p+2*m)=read (q+d) j b.f.b.A := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_s b h
  obtain ⟨one,_,jq⟩ := t_late b h a late
  have uc := (h.hc.2.2.2 c).mpr (by omega)
  have hs := h.data.cut.hs
  rw [t_table b h a,t_cross b hs uc wl (by omega) one,
    t_cross b hs uc wd (by omega) one,read_lt _ (show q<S by omega),
    h_nat b.f hs (show q+d<j+p by omega)]
  ring

theorem t_early (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (a : ReflectNeed b p q n d i j S c m l r x y z) (early : m<p+i) :
    (U*(b.f.F-b.f.K)).coeff (p+2*m)≤1+read q S b.f.b.A := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_s b h
  have uc := (h.hc.2.2.2 c).mpr (by omega)
  have hs := h.data.cut.hs
  rw [t_table b h a]
  rcases t_choose b h a with u|u
  · rw [t_cross b hs uc wl (by omega) u,t_cross b hs uc wd (by omega) u,
      h_nat b.f hs (show q+d<j+p by omega)]
    have := (small_mark b.f hs (show q+d<j+p by omega)).2
    omega
  have lim : c<j+p := by omega
  rw [t_cross b hs uc wd lim u,
    t_row b hs uc wl lim u (show q+d+j=q+(d+l)+i by omega),
    h_nat b.f hs (show q+(d+l)<i+p by omega)]
  have := (small_mark b.f hs (show q+(d+l)<i+p by omega)).2
  omega
end G112Audit
#check G112Audit.t_table
#print axioms G112Audit.t_table
#check G112Audit.t_first
#print axioms G112Audit.t_first
#check G112Audit.t_early
#print axioms G112Audit.t_early
