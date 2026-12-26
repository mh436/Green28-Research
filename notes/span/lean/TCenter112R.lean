import TShift112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem t_nonneg (f : Side U V U W) (good : 0≤(gain f).coeff t) :
    0≤(f.F-f.K).coeff t := by
  rcases f.bf t with off|on0
  · have y0 := (closed_ledger f off).1
    rw [eqpay] at y0
    exact le_of_eq y0.symm
  have := f.bh t
  rw [gain,coeff_sub] at good
  rw [coeff_sub]
  omega

theorem t_gain (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (a : ReflectNeed b p q n d i j S c m l r x y z) :
    0≤(gain b.f).coeff (p+m) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have ht := h.data.cut.ht
  have hs := h.data.cut.hs
  have room := a.room
  have cm := h.hc.2.1
  rcases lt_or_ge (p+m) (2*q) with early|late
  · exact le_of_eq ((gain_low b.f ht) _ early).symm
  let u := p+m-2*q
  have uu : u=p+m-2*q := rfl
  have uc : u<c := by omega
  have ul : u<d+l := by omega
  have uq : u<q := by omega
  have eq := s_pair b h (gain_id b.f) (show u<m by omega) (by omega) (by omega)
  rw [read_low (k:=c) (gain_low b.f ht) (show 2*q+u<2*q+c by omega),
    read_lt _ ul,read_lt _ (show u<S by omega),read_lt _ (show u<2*d+l by omega),
    read_lt _ (show u<d+S by omega),read_lt _ (show u<2*d+2*l by omega),
    read_lt _ uq,show 2*q+u=p+m by omega] at eq
  have a1 := low_nonnegative b.f hs (heavy_quiet h.hc b.f.raw.hu) h.data.cut.f
    (show u<c+p by omega) (by omega) (by omega)
  have a2 := (small_mark b.f hs (show u<d+p by omega)).1
  have a3 := (small_mark b.f hs (show u<2*d+p by omega)).1
  omega

theorem t_center (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (a : ReflectNeed b p q n d i j S c m l r x y z) :
    (b.f.F-b.f.K).coeff (p+c)=0 ∧ (b.f.F-b.f.K).coeff (p+m)=0 ∧
    (b.f.F-b.f.K).coeff (p+m-c)=0 ∧ (b.f.F-b.f.H).coeff (p+m-c)=0 := by
  have pp := h.data.cut.hs.pos
  have cm := h.hc.2.1
  have room := a.room
  have lo := t_bits b.f h.data.cut.hs
  obtain ⟨mid,bot⟩ := t_lower b h a
  rw [shift_inner h.hc b.f.raw.hu _ lo (show p+c<2*p+m by omega),
    read_low lo (show p+c<2*p+c by omega),add_zero] at bot
  rw [shift_inner h.hc b.f.raw.hu _ lo (show p+m<2*p+m by omega),
    read_at _ (show c≤p+m by omega)] at mid
  have hg := gain_low b.f h.data.cut.ht (p+m-c) (by omega)
  have a1 := t_nonneg b.f (t_gain b h a)
  have a2 := t_nonneg b.f (le_of_eq hg.symm)
  rw [gain,coeff_sub] at hg
  rw [coeff_sub,coeff_sub] at mid
  rw [coeff_sub] at a1 a2
  refine ⟨bot,?_,?_,?_⟩ <;> rw [coeff_sub] <;> omega
end G112Audit
#check G112Audit.t_nonneg
#print axioms G112Audit.t_nonneg
#check G112Audit.t_gain
#print axioms G112Audit.t_gain
#check G112Audit.t_center
#print axioms G112Audit.t_center
