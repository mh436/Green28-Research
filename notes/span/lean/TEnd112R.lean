import TTop112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem t_zero (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (a : ReflectNeed b p q n d i j S c m l r x y z) :
    (b.f.F-b.f.K).coeff (p+2*m-c)=0 ∧
    (U*(b.f.F-b.f.K)).coeff (p+2*m-c)=(b.f.F-b.f.K).coeff (p+2*m-2*c) := by
  have pp := h.data.cut.hs.pos
  have cm := h.hc.2.1
  have low := t_bits b.f h.data.cut.hs
  have late := t_no_early b h a
  obtain ⟨bot,mid,prev,_⟩ := t_center b h a
  have eq := t_first b h a late
  rw [t_shift h.hc b.f.raw.hu _ low (by omega),
    read_at _ (show c≤p+2*m by omega),
    read_at _ (show m≤p+2*m by omega),show p+2*m-m=p+m by omega,
    read_at _ (show 2*m-c≤p+2*m by omega),show p+2*m-(2*m-c)=p+c by omega,
    mid,bot,t_top b h a late] at eq
  have cen : (b.f.F-b.f.K).coeff (p+2*m-c)=0 := by omega
  refine ⟨cen,?_⟩
  rw [t_shift h.hc b.f.raw.hu _ low (by omega),
    read_at _ (show c≤p+2*m-c by omega),show p+2*m-c-c=p+2*m-2*c by omega,
    read_at _ (show m≤p+2*m-c by omega),show p+2*m-c-m=p+m-c by omega,
    read_low low (show p+2*m-c<2*p+(2*m-c) by omega),cen,prev]
  ring

theorem t_end (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z)
    (a : ReflectNeed b p q n d i j S c m l r x y z) : False := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have late := t_no_early b h a
  have gap := t_gap b h a
  rw [t_first b h a late] at gap
  have f1 := (small_mark b.f h.data.cut.hs (show q+d<j+p by omega)).2
  have f2 := (small_mark b.f h.data.cut.hs a.short).2
  have z0 := (t_zero b h a).2
  rw [t_column b h a] at z0
  have off := b.f.bf (p+2*m-2*c)
  have top := b.f.bh (p+2*m-2*c)
  rw [coeff_sub] at gap
  have f0 : b.f.F.coeff (p+2*m-2*c)=0 := by omega
  have zero := (closed_ledger b.f f0).1
  rw [eqpay] at zero
  omega
end G112Audit
#check G112Audit.t_zero
#print axioms G112Audit.t_zero
#check G112Audit.t_end
#print axioms G112Audit.t_end
