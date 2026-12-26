import ZWidth112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem z_cube (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) (mg : d+l≤c) (yj : j=p+x+y) :
    (W^3*((2-U)*b.f.b.A)).coeff (p+2*m)=
      b.f.b.A.coeff (2*d+y)-read (2*d+y) c b.f.b.A+
      3*b.f.b.A.coeff (d+y)+3*read (2*d+y) (d+l) b.f.b.A+
      3*b.f.b.A.coeff y+read y d b.f.b.A := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨yp,yr,yl,dy,dyc,dm,dy2,dy3,ay,yq⟩ := z_width b h jq mg yj
  have w := cube_seven (h.data.back b) b.h.raw.hv dp (by omega) (by omega)
    (show 2*d+y<S-c+(S-c) by omega) (by omega) (by omega) ((2-U)*b.f.b.A)
  rw [show S-c=d+l by omega,h_wide_num h.hc b.f.raw.hu _ dm,
    read_lt _ (show 2*d+y<S by omega),read_lt _ (show 2*d+y<d+(d+l) by omega),
    h_frac h.hc b.f.raw.hu _ (show 2*d+y<c+d by omega),
    h_frac h.hc b.f.raw.hu _ (show 2*d+y<c+(d+l) by omega),
    h_frac h.hc b.f.raw.hu _ (show 2*d+y<c+2*d by omega),
    h_frac h.hc b.f.raw.hu _ (show 2*d+y<c+3*d by omega),
    read_at _ (show d≤2*d+y by omega),show 2*d+y-d=d+y by omega,
    read_at _ (show 2*d≤2*d+y by omega),Nat.add_sub_cancel_left,
    read_change _ (j:=y) (y:=d) (show 2*d+y+d=y+3*d by omega),←ay] at w
  omega

theorem z_middle (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : j≤q) (mg : d+l≤c) (yj : j=p+x+y) :
    (gain b.f).coeff (n+y)=
      b.f.b.A.coeff (d+y)+2*b.f.b.A.coeff y+read y d b.f.b.A := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨yp,yr,yl,dy,dyc,dm,dy2,dy3,ay,yq⟩ := z_width b h jq mg yj
  have z := d_pair b h (gain_id b.f) (show d+y<m by omega) (by omega) (by omega)
  rw [read_low (k:=c) (gain_low b.f ht) (show 2*q+(d+y)<2*q+c by omega),
    read_at _ (show d≤d+y by omega),Nat.add_sub_cancel_left,
    read_lt _ (show d+y<d+l by omega),read_lt _ (show d+y<S by omega),
    read_lt _ (show d+y<2*d+l by omega),read_lt _ (show d+y<d+S by omega),
    read_lt _ (show d+y<2*d+2*l by omega),read_lt _ (show d+y<q by omega),
    read_change _ (j:=y) (y:=d) (show d+y+d=y+2*d by omega),
    show 2*q+(d+y)=n+y by omega] at z
  omega
end G112Audit
#check G112Audit.z_cube
#print axioms G112Audit.z_cube
#check G112Audit.z_middle
#print axioms G112Audit.z_middle
