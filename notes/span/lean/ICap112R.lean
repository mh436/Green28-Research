import ISquare112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem four_heavy_terms (hc : Heavy U c m) (bits : Bits U)
    (early : Low k A) (lt : t<2*m-c+k) :
    (U*A).coeff t=A.coeff t+read t c A+read t m A := by
  rw [heavy_emit hc bits]
  simp only [add_mul,one_mul,coeff_add,
    show ∀ k, (X^k*A).coeff t=read t k A from fun _ => rfl]
  rw [read_low early (show t<k+(2*m-c) by omega),read_low early (show t<k+2*m by omega),add_zero,add_zero]

theorem i_cap (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) (wide : r<l) :
    (U*(b.h.F-b.h.H)).coeff (n+q)≤2 := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have e := compare_gap b.h ht hs
  rw [min_eq_right (show 2*p≤2*q by omega)] at e
  rw [four_heavy_terms h.hc b.f.raw.hu e (by omega),
    read_at _ (show c≤n+q by omega)]
  have k : read (n+q) m (b.h.F-b.h.H)≤0 := by
    by_cases a : m≤n+q
    · rw [read_at _ a]
      have u := gap_pay (charge_eq b.h) b.h.raw.u ht.low (n+q-m) (by omega)
      have hi : n+q-m<2*p+i := by omega
      have low := b.h.hrow hs (lows lo) (same U (n+q+1))
        (by omega) (show n+q-m<n-p+(n-p) by omega) (by omega) (by omega)
      rw [sub_self,zero_mul,coeff_zero,(lo.right _) _ (by omega),
        read_low (lo.right _) (by omega),read_lt _ (show n+q-m<3*p by omega)] at low
      have val : 0≤read (n+q-m) (2*p) b.h.K := by
        rcases le_or_gt (2*p) (n+q-m) with l'|l'
        · rw [read_at _ l']
          have := b.h.k3 ht ol (show n+q-m-2*p<n by omega) (by omega)
          omega
        rw [read_lt _ l']
      rw [eqpay,coeff_sub] at u
      rw [coeff_sub]
      omega
    rw [read_lt _ (by omega)]
  rw [coeff_sub,coeff_sub]
  have := b.h.bf (n+q)
  have := b.h.bh (n+q)
  have := b.h.bf (n+q-c)
  have := b.h.bh (n+q-c)
  omega
end G112Audit
#check G112Audit.four_heavy_terms
#print axioms G112Audit.four_heavy_terms
#check G112Audit.i_cap
#print axioms G112Audit.i_cap
