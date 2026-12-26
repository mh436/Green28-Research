import TCenter112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

set_option maxHeartbeats 650000 in
theorem t_gap (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (a : ReflectNeed b p q n d i j S c m l r x y z) :
    3+(b.f.F-b.f.H).coeff (p+2*m-2*c) ≤
    (U*(b.f.F-b.f.K)).coeff (p+2*m)+read (q+(d+l)) (i+c) b.f.b.A := by
  have cm := h.hc.2.1
  have pp := h.data.cut.hs.pos
  have pq := h.data.cut.st
  have low := compare_gap b.f h.data.cut.hs h.data.cut.ht
  rw [min_eq_left (show 2*p≤2*q by omega)] at low
  have d0 := delta_pos b.f h.data.cut.hs ((h.hc.2.2.2 c).mpr (by omega))
  have d1 := delta_pos b.f h.data.cut.hs ((h.hc.2.2.2 m).mpr (by omega))
  have d2 := delta_pos b.f h.data.cut.hs ((h.hc.2.2.2 (2*m-c)).mpr (by omega))
  have d3 := delta_pos b.f h.data.cut.hs ((h.hc.2.2.2 (2*m)).mpr (by omega))
  have dc := (t_center b h a).2.2.2
  have eq : (U^2*(b.f.F-b.f.K)).coeff (p+2*m) =
      (U^2*(b.f.H-b.f.K)).coeff (p+2*m)+(U^2*(b.f.F-b.f.H)).coeff (p+2*m) := by
    rw [←coeff_add,←mul_add,show b.f.H-b.f.K+(b.f.F-b.f.H)=b.f.F-b.f.K by ring]
  rw [t_square b h a,t_column b h a,heavy_square h.hc b.f.raw.hu low (by omega),
    read_at _ (show c≤p+2*m by omega),show p+2*m-c=p+(2*m-c) by omega,
    read_at _ (show m≤p+2*m by omega),show p+2*m-m=p+m by omega,
    read_at _ (show 2*m-c≤p+2*m by omega),show p+2*m-(2*m-c)=p+c by omega,
    read_at _ (show 2*c≤p+2*m by omega),
    read_at _ (show c+m≤p+2*m by omega),show p+2*m-(c+m)=p+m-c by omega,dc] at eq
  have cap := a.charge
  omega

theorem t_no_early (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (a : ReflectNeed b p q n d i j S c m l r x y z) :
    p+i≤m := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  by_contra! early
  have eq := t_gap b h a
  rw [read_lt _ (show q+(d+l)<i+c by omega)] at eq
  have cap := t_early b h a early
  have lim := (small_mark b.f h.data.cut.hs (show q<S+p by omega)).2
  have off := b.f.bf (p+2*m-2*c)
  have top := b.f.bh (p+2*m-2*c)
  have pos : S≤q := by
    by_contra! gt
    rw [read_lt _ gt] at cap
    rw [coeff_sub] at eq
    omega
  have ok : p+2*m-2*c<2*q := by omega
  have zero := gain_low b.f h.data.cut.ht (p+2*m-2*c) ok
  have pay := t_nonneg b.f (le_of_eq zero.symm)
  rw [gain,coeff_sub] at zero
  rw [coeff_sub] at eq pay
  omega
end G112Audit
#check G112Audit.t_gap
#print axioms G112Audit.t_gap
#check G112Audit.t_no_early
#print axioms G112Audit.t_no_early
