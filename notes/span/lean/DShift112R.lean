import DDouble112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem d_squeeze (a : ℝ) (p0 : 0<a) (pl : a<1) (root : a^3+a=1) :
    1-a < a*(1-2*a*(1-a)+a^2) - a*(1-a) := by
  have three : 2<3*a := by
    by_contra! bd
    have u := mul_nonneg (show 0≤2-3*a by linarith) (show 0≤4+6*a+9*a^2 by
      nlinarith [sq_nonneg a])
    linarith
  have w := mul_pos (sq_pos_of_pos p0) (show 0<3*a-2 by linarith)
  have y := mul_pos (sq_pos_of_pos p0) (sub_pos.mpr pl)
  linarith

set_option maxHeartbeats 570000 in
theorem d_shift (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : 2*q<c+j) (margin : q+d<2*c) :
    1-b.h.a < b.h.B.coeff (n+q-2*c) ∧ b.h.B.coeff (n+q-2*c)<1 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have jq : q<j := by omega
  obtain ⟨dbl,full,off⟩ := d_double b h jq margin
  have cp := (d_small b h jq margin).2
  have u := w_account b h (2*q+d)
  have v := w_account b h (2*q+d-c)
  rw [←ne,full,real_at _ (show d≤n by omega),show n-d=2*q by omega,dbl,
    real_change _ (j:=2*q) (y:=j) (show n+j=2*q+S by omega),
    Nat.add_comm q n] at u
  rw [←ne,off,real_at _ (show d≤n-c by omega),show n-c-d=2*q-c by omega,cp,
    real_change _ (j:=2*q) (y:=j) (show n-c+j=2*q+(d+l) by omega),
    real_before _ (show n-c<S by omega),show q+(n-c)=n+q-c by omega] at v
  have e := b.h.cost (n+q)
  have z := b.h.cost (n+q-c)
  have hit := b.h.part ((h.hc.2.2.2 c).mpr (by omega)) (show c≤n+q by omega)
  have a := b.h.raw.pos
  have y := mul_pos a (sub_pos.mpr b.h.raw.lt)
  have nn := mul_nonneg a.le (real_nonneg b.h (2*q) j)
  have t : b.h.money (n+q-c)<1 := by linarith only [v,z.2.2,y,nn]
  have no := (b.h.bf (n+q-c)).resolve_left (fun y0 => by
    rw [y0,Int.cast_zero] at v;linarith only [y,v,z.1,nn])
  have add := (d_clip b h jq margin).1
  have gap : n+q-c<q+m := by omega
  have r0 := d_squeeze _ a b.h.raw.lt b.h.cubic
  have mid := pair_total b.h ht h.hc gap t
  rw [real_at _ (show c≤n+q-c by omega),show n+q-c-c=n+q-2*c by omega] at mid
  rw [no,Int.cast_one] at v
  have n0 := mul_nonneg a.le (real_nonneg b.h n (d+l))
  exact ⟨by linarith only [v,u,e.2.2,hit,n0,r0,mid],by linarith only [mid,t,b.h.raw.hb (n+q-c)]⟩

theorem not_long (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : 2*q<c+j) : 3*c≤n := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  by_contra! bad
  obtain ⟨a,z⟩ := d_shift b h jl (by omega)
  have y := early_cost b.h h.data.cut.ht h.hc (show n+q-2*c<q+c by omega) (by omega)
  rcases y with y|y <;> linarith only [a,z,y]

theorem d_order (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) : c≤p+x := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  by_contra! u
  have := not_long b h (d_long b h u)
  omega
end G112Audit
#check G112Audit.d_squeeze
#print axioms G112Audit.d_squeeze
#check G112Audit.d_shift
#print axioms G112Audit.d_shift
#check G112Audit.not_long
#print axioms G112Audit.not_long
#check G112Audit.d_order
#print axioms G112Audit.d_order
