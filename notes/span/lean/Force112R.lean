import Balance112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

def gain (f : Side U V U W) := f.H-f.K

theorem gain_id (f : Side U V U W) :
    U^2 * gain f = W^2 * f.K + W^3 * f.b.A := by
  have z := f.swap'
  simp only [gain,Side.K,norm,nm] at z ⊢
  norm_num at z
  linear_combination z

theorem gain_low (f : Side U V U W) (ht : First q W) : Low (2*q) (gain f) := by
  have w : Low (2*q) (W^2) := by rw [sq,two_mul];exact ht.low.prod ht.low
  apply Low.strip _ (show (U^2).coeff 0=1 by rw [sq,coeff_mul_zero,f.raw.u,one_mul])
  rw [mul_comm (gain f),gain_id,show W^3=W^2*W by ring]
  exact (w.right _).plus ((w.right _).right _)

theorem two_ways (b : Bridge U V U W) (h : Data U V W p q n d i j S) :
    2≤(W^2).coeff n := by
  have di := h.pos
  have nl := h.at_n
  have w := (h.back b (q+d)).mpr (by omega)
  let r : Finset (ℕ×ℕ) := {(q,q+d),(q+d,q)}
  have sub : r ⊆ antidiagonal n := by
    rintro ⟨x,y⟩ hit
    simp only [r,mem_insert, mem_singleton,Prod.mk.injEq] at hit
    exact mem_antidiagonal.mpr (show x+y=n by omega)
  have nn (x : ℕ) : 0≤W.coeff x := by have := b.h.raw.hv x;omega
  have z := sum_le_sum_of_subset_of_nonneg
    (f:=fun t : ℕ×ℕ => W.coeff t.1 * W.coeff t.2) sub
    (fun t _ _ => mul_nonneg (nn t.1) (nn t.2))
  rw [sq,coeff_mul]
  apply le_trans _ z
  simp [r,h.cut.ht.at_s,w,show q≠q+d by omega]

theorem gain_pair (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (alpha : (err p U V).coeff n=0) (small : U.natDegree<4*q+5) :
    2≤(U^2*gain b.f).coeff (n+p) := by
  have below := below_q b h alpha small
  have m := h.at_n
  have st := h.cut.st
  have q3 := h.rel
  have sp := h.cut.hs.pos
  have w : Low (2*q) (W^2) := by rw [sq,two_mul];exact h.cut.ht.low.prod h.cut.ht.low
  have w3 : Low (3*q) (W^3) := by rw [pow_succ,show 3*q=2*q+q by omega]; exact w.prod h.cut.ht.low
  have nn (x : ℕ) : 0≤W.coeff x := by have := b.h.raw.hv x;omega
  have nn2 (x : ℕ) : 0≤(W^2).coeff x := by
    rw [sq];exact mul_nn_early nn (k:=0) (fun j l => by omega) (fun j _ => nn j)
  have nn3 (x : ℕ) : 0≤(W^3).coeff x := by
    rw [pow_succ];exact mul_nn_early nn2 (k:=0) (fun j l => by omega) (fun j _ => nn j)
  have a := mul_nn_early (n:=n+p) nn3 w3 (Q:=b.f.b.A) (fun k g => by
    have := b.f.lowBit h.cut.hs (show k<p by omega)
    omega)
  rw [gain_id,coeff_add]
  have x : b.f.K.coeff p=1 :=
    (b.f.k2 h.cut.hs h.cut.f (by omega) (by omega)).trans (b.f.act_hit h.cut.hs.at_s).1
  apply le_add_of_le_of_nonneg _ a
  rw [coeff_mul]
  have z := single_le_sum
    (f:=fun t : ℕ×ℕ => (W^2).coeff t.1*b.f.K.coeff t.2)
    (s:=antidiagonal (n+p))
    (fun t hit => by
      obtain ⟨i,j⟩ := t
      have eq : i+j=n+p := mem_antidiagonal.mp hit
      by_cases lt : i<2*q
      · simp [w i lt]
      exact mul_nonneg (nn2 i) (show 0≤b.f.K.coeff j by
        have := b.f.k3 h.cut.hs h.cut.f (show j<n by omega) (by omega)
        omega))
    (mem_antidiagonal.mpr rfl : (n,p)∈antidiagonal (n+p))
  exact le_trans (show 2≤(W^2).coeff n*b.f.K.coeff p by rw [x,mul_one];exact two_ways b h) z

theorem filled (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (alpha : (err p U V).coeff n=0) (small : U.natDegree<4*q+5) :
    ∃ k, 0<k ∧ k≤p+d ∧ U.coeff k=1 := by
  by_contra! empty
  have gap : Low (p+d+1) (U-1) := by
    intro k kl
    by_cases e : k=0
    · simp [e,b.f.raw.u]
    rw [coeff_sub,coeff_one,if_neg e,(b.f.raw.hu k).resolve_right (empty k (by omega) (by omega)),sub_zero]
  have z := (gap.right (U+1)).prod (gain_low b.f h.cut.ht)
  rw [show (U-1)*(U+1)=U^2-1 by ring,sub_mul,one_mul] at z
  have ne := h.at_n
  have a := z (n+p) (by omega)
  rw [coeff_sub,gain,coeff_sub] at a
  have v := gain_pair b h alpha small
  unfold gain at v
  have t := balance b h.cut h.beta alpha
  have u := b.f.bh (n+p)
  omega
end G112Audit
#check G112Audit.gain_id
#print axioms G112Audit.gain_id
#check G112Audit.gain_low
#print axioms G112Audit.gain_low
#check G112Audit.two_ways
#print axioms G112Audit.two_ways
#check G112Audit.gain_pair
#print axioms G112Audit.gain_pair
#check G112Audit.filled
#print axioms G112Audit.filled
