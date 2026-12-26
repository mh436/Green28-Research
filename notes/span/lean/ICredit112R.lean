import ICap112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem active_k (f : Side U V U W) (hc : Heavy U c m)
    (hs : First p V) (low : Low n (err p U V)) (lt : t<n) (sm : t<2*p)
    (hi : t<m) (bound : t<c+p) (vt : V.coeff t=1) :
    f.b.A.coeff t=1 := by
  have k := f.k2 hs low lt sm
  rw [(f.act_hit vt).1,Side.K,inner_k hc f.raw.hu _ hi] at k
  have z : read t c f.b.A=0 := by
    rcases every_read f hs bound with a|⟨_,u,eq,v⟩
    · exact a
    have part := f.part ((hc.2.2.2 c).mpr (by omega)) (show c≤t by omega)
    rw [show t-c=u by omega,v] at part
    exfalso
    linarith only [part,(f.act_hit vt).2,f.raw.pos]
  omega

theorem wide_cash (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) (wide : r<l) :
    b.h.b.A.coeff (q+d)=1 ∧
    b.h.b.A.coeff (q+i)+b.h.b.A.coeff (i+r)≤1 ∧
    b.h.b.A.coeff (q-i)=0 ∧ b.h.b.A.coeff r=0 := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_i b h
  refine ⟨active_k b.h h.hc ht ol (by omega) (by omega) (by omega) (by omega) wd,
    ?_,?_,boost_void b.rev ht vp wq (by omega) (by omega) (by omega)⟩
  · have y := b.h.k3 ht ol (show q+i<n by omega) (by omega)
    have cut : b.h.K.coeff (q+i)+b.h.b.A.coeff (i+r)≤1 := by
      rcases b.h.lowBit ht (show i+r<q by omega) with v|⟨v,hit⟩
      · omega
      erw [show q+i=p+(i+r) by omega,kernel_zero b.rev vp hit,v]
      norm_num
    have c0 := (small_mark b.h ht (show q+i<c+q by omega)).1
    have m0 := (small_mark b.h ht (show q+i<m+q by omega)).1
    have zero : Low 0 b.h.b.A := fun _ l' => by omega
    rw [Side.K,four_heavy_terms h.hc b.h.raw.hu zero (by omega)] at cut
    omega
  apply low_bank_zero b.h ht (by omega)
  intro one
  have a := open_cell b.h wd (show 0<b.h.B.coeff (q-i) by rw [one];norm_num)
  rw [show q+d+(q-i)=2*p by omega,empty_opposite b.h ht hs st] at a
  omega
end G112Audit
#check G112Audit.active_k
#print axioms G112Audit.active_k
#check G112Audit.wide_cash
#print axioms G112Audit.wide_cash
