import Coin112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem expense_any (d : Bridge U V U W) (hs : First s V) (nt : 3*t≤n)
    (g : Low (n+1) (err t U W)) :
    (err t U W*d.f.b.A).coeff (n+s)≤1 := by
  let D := dev t U W
  let m := n+s-t
  let val := fun p : ℕ×ℕ => D.coeff p.1*d.f.b.A.coeff p.2
  have bound (x : ℕ×ℕ) (hx : x∈antidiagonal m) (nz : 0<val x) :
      val x≤1 ∧ W.coeff x.1=1 ∧ d.f.B.coeff (m-x.1)=1 := by
    obtain ⟨i,j⟩ := x
    have eq : i+j=m := mem_antidiagonal.mp hx
    change 0<D.coeff i*d.f.b.A.coeff j at nz
    have le : n+1-t≤i := le_of_not_gt (fun l => by rw [show D.coeff i=0 from lows g _ l,zero_mul] at nz;omega)
    have jj : j<s := by dsimp only [m] at eq;omega
    rcases d.f.lowBit hs jj with z|⟨z,b⟩
    · rw [z,mul_zero] at nz;omega
    have w := d.h.raw.hv i
    have r := d.h.raw.hu (i-t)
    change val (i,j)≤1 ∧ W.coeff i=1 ∧ d.f.B.coeff (m-i)=1
    dsimp only [val,D,dev] at nz ⊢
    rw [coeff_sub,mul_comm (X^t) U,coeff_mul_X_pow',if_pos (by omega),z,mul_one] at nz ⊢
    rw [show m-i=j by omega,b]
    exact ⟨by omega,by omega,rfl⟩
  rw [err,mul_assoc,mul_comm (X^t),coeff_mul_X_pow',if_pos (by omega),coeff_mul]
  change ∑ p ∈ antidiagonal m, val p ≤ 1
  by_cases hh : ∃ p ∈ antidiagonal m, 0<val p
  · obtain ⟨p,hp,pp⟩ := hh
    obtain ⟨b,v,q⟩ := bound _ hp pp
    apply le_trans _ b
    rw [← add_sum_erase _ val hp]
    apply add_le_of_nonpos_right
    apply sum_nonpos
    intro x hx
    obtain ⟨ne,mem⟩ := mem_erase.mp hx
    by_contra! z
    obtain ⟨_,u,w⟩ := bound _ mem z
    have e0 := mem_antidiagonal.mp hp
    have e1 := mem_antidiagonal.mp mem
    have e := d.clash v u q w (by omega) (by omega)
    exact ne (Prod.ext e.symm (by omega))
  push_neg at hh
  exact (sum_nonpos hh).trans zero_le_one

theorem early_limit (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (alpha : (err p U V).coeff n=0) (small : U.natDegree<4*q+5)
    (delay : Low (n+(q-p)+1) (err p U V)) :
    -4≤b.h.K.coeff (n+q) := by
  have st := h.cut.st
  have hl := h.cut.hs.pos
  have rel := h.rel
  have jn := h.at_n
  have dq := below_q b h alpha small
  have ge := (zero_delay b h.cut h.beta alpha).1
  have z := b.h.hrow h.cut.hs (lows delay) (same U (n+q+1)) (by omega)
    (show n+q<n+(q-p)+1-p+(n+(q-p)+1-p) by omega) (by omega) (by omega)
  rw [sub_self,zero_mul,coeff_zero,read_at _ (show p≤n+q by omega),
    (delay.right b.h.b.A) (n+q-p) (by omega),read_at _ (show 2*p≤n+q by omega),
    read_at _ (show 3*p≤n+q by omega)] at z
  have v := expense_any b.rev h.cut.ht (show 3*p≤n by omega) (h.cut.f.ext alpha)
  change (err p U V*b.h.b.A).coeff (n+q)≤1 at v
  have k2 := b.h.k3 h.cut.ht h.cut.g (show n+q-2*p<n by omega) (by omega)
  have k3 := b.h.k3 h.cut.ht h.cut.g (show n+q-3*p<n by omega) (by omega)
  have := b.h.bh (n+q)
  omega
end G112Audit
#check G112Audit.expense_any
#print axioms G112Audit.expense_any
#check G112Audit.early_limit
#print axioms G112Audit.early_limit
