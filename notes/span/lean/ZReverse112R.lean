import ZDrive112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem z_take (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) (mg : d+l≤c) (yj : j=p+x+y) (ls : t=y ∨ t=y+d) :
    (eqpay b.h).coeff (n+t)=
      b.h.b.A.coeff (d+t)+2*b.h.b.A.coeff t+read t d b.h.b.A := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨yp,yr,yl,dy,dyc,dm,dy2,dy3,ay,yq⟩ := z_width b h jq mg yj
  obtain ⟨x0,yd,cr,dl,cd⟩ := z_drive b h jq mg yj
  have z := d_pair b h (charge_eq b.h) (show d+t<m by omega) (by omega) (by omega)
  rw [read_low (k:=c) (gap_pay (charge_eq b.h) b.h.raw.u ht.low) (show 2*q+(d+t)<2*q+c by omega),
    read_at _ (show d≤d+t by omega),Nat.add_sub_cancel_left,
    read_lt _ (show d+t<d+l by omega),read_lt _ (show d+t<S by omega),
    read_lt _ (show d+t<2*d+l by omega),read_lt _ (show d+t<d+S by omega),
    read_lt _ (show d+t<2*d+2*l by omega),read_lt _ (show d+t<q by omega),
    read_change _ (j:=t) (y:=d) (show d+t+d=t+2*d by omega),
    show 2*q+(d+t)=n+t by omega] at z
  omega

set_option maxHeartbeats 500000 in
theorem z_give (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) (mg : d+l≤c) (yj : j=p+x+y) (ls : t=y ∨ t=y+d) :
    2+b.h.b.A.coeff t≤(gain b.h).coeff (n+t) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨yp,yr,yl,dy,dyc,dm,dy2,dy3,ay,yq⟩ := z_width b h jq mg yj
  obtain ⟨xr,ce,jm,sm,dp0,lt1,lt2,lt3,l4,cq1⟩ := k_room b h jq
  obtain ⟨x0,yd,cr,dl,cd⟩ := z_drive b h jq mg yj
  have v := b.h.hrow hs (d_low b h) (same U (n+t+p+j)) (show p+min j m≤p+(n+t+p+j) by omega)
    (show n+t<p+min j m+(p+min j m) by omega) (by omega) (by omega)
  have z := e_error b h b.h.b.A (show p+t<2*m-c by omega)
  rw [read_lt _ (show p+t<m by omega),show 2*p+(p+t)=n+t by omega] at z
  have low : Low (2*p+j) (err p U V) := by
    rw [err,show 2*p+j=p+(p+j) by omega]
    exact (lowX p).prod ((d_low b h).mono (by omega))
  have k : b.h.K.coeff t=b.h.b.A.coeff t := by
    rw [Side.K,inner_k h.hc b.h.raw.hu _ (by omega),read_lt _ (show t<c by omega),add_zero]
  rw [read_at _ (show 3*p≤n+t by omega),show n+t-3*p=t by omega,k,
    read_low (k:=p) (low.right _) (show n+t<2*p+j+p by omega),sub_self,zero_mul,coeff_zero] at v
  have k1 := (board_bits b.h ht ol (show n+t<2*p+n by omega) (by omega)).1
  have u := (small_mark b.h ht (show p+t<j+q by omega)).1
  have w := (small_mark b.h ht (show p+t<S+q by omega)).1
  rw [gain,coeff_sub]
  rcases ls with a|a
  · rw [show p+t=j by omega,read_at _ (le_refl j),Nat.sub_self,b.h.a0] at z
    rw [show p+t=j by omega] at w
    omega
  rw [show p+t=S by omega,read_at _ (le_refl S),Nat.sub_self,b.h.a0] at z
  rw [show p+t=S by omega] at u
  omega
end G112Audit
#check G112Audit.z_take
#print axioms G112Audit.z_take
#check G112Audit.z_give
#print axioms G112Audit.z_give
