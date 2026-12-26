import Chain112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem expense_within (d : Bridge U V U W) (hs : First p V) (lsp : s≤p) (nt : 3*t≤n)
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
    have jj : j<p := by dsimp only [m] at eq;omega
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


theorem core_limit (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (alpha : (err p U V).coeff n=0) (small : U.natDegree<4*q+5) :
    read (n+q) (2*p) b.h.K+read (n+q) (3*p) b.h.K+
      2*(err p U V*b.h.b.A).coeff (n+q)+3*read (n+q) p (err p U V*b.h.b.A) ≤ 4 := by
  have st := h.cut.st
  have hl := h.cut.hs.pos
  have rel := h.rel
  have jn := h.at_n
  have dq := below_q b h alpha small
  have ge := (zero_delay b h.cut h.beta alpha).1
  rw [read_at _ (show p≤n+q by omega), read_at _ (show 2*p≤n+q by omega),
    read_at _ (show 3*p≤n+q by omega), show n+q-p=n+(q-p) by omega]
  have v := expense_any b.rev h.cut.ht (show 3*p≤n by omega) (h.cut.f.ext alpha)
  change (err p U V*b.h.b.A).coeff (n+q)≤1 at v
  have k2 := b.h.k3 h.cut.ht h.cut.g (show n+q-2*p<n by omega) (by omega)
  have k3 := b.h.k3 h.cut.ht h.cut.g (show n+q-3*p<n by omega) (by omega)
  have t := expense_within b.rev h.cut.ht (show q-p≤q by omega) ge (h.cut.f.ext alpha)
  change (err p U V*b.h.b.A).coeff (n+(q-p))≤1 at t
  have := cost_step b h alpha
  omega

theorem twice_first (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (alpha : (err p U V).coeff n=0) (small : U.natDegree<4*q+5)
    (gap : Low (q+1) (U-1)) :
    n-2*p<i ∧ 2*i≤n-2*p+q := by
  have st := h.cut.st
  have ge := (zero_delay b h.cut h.beta alpha).1
  have rel := h.rel
  have lo := h.cut.f.ext alpha
  have l := h.ij
  have vv : Low (p+i) (dev p U V) := by
    have u : Low i (U-1) := by
      intro k kl
      by_cases v : k=0
      · simp [v,b.f.raw.u]
      rw [coeff_sub,coeff_one,if_neg v,(first_longer b h).2 k (by omega) kl,sub_zero]
    have w : Low (p+i) (V-X^p) := by
      intro k kl
      have := h.form k
      have := b.f.raw.hv k
      have := h.endpt
      rw [coeff_sub,coeff_X_pow]
      split <;> omega
    rw [show dev p U V=(V-X^p)-X^p*(U-1) by unfold dev;ring]
    exact w.minus ((lowX p).prod u)
  have c := long_cost b h (below_q b h alpha small) gap
  have lim := core_limit b h alpha small
  have cap {k : ℕ} (a : Low k (dev p U V)) : 2*k≤n+q := by
    by_contra! z
    have t := b.h.hrow h.cut.hs a (same U (k+n+q+1)) (by omega) (show n+q<k+k by omega)
      (by omega) (by omega)
    rw [sub_self,zero_mul,coeff_zero] at t
    have := b.h.bh (n+q)
    omega
  have t1 := cap vv
  have t2 := cap (lows lo)
  have ij := G110.before lo (i:=i)
  have hit := (h.form (p+i)).mpr (by omega)
  have off := gap i (by omega)
  rw [coeff_sub,coeff_one,if_neg (show i≠0 by have := h.di;omega)] at off
  omega
end G112Audit
#check G112Audit.expense_within
#print axioms G112Audit.expense_within
#check G112Audit.core_limit
#print axioms G112Audit.core_limit
#check G112Audit.twice_first
#print axioms G112Audit.twice_first
