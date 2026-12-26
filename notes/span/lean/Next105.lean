import Case105

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}

theorem twoCells {P B : RP} (a : NN P) (b : NN B) (c : Bin (P*B)) {w x y z : ℕ}
    (e : w+x=y+z) (ne : w≠y) :
    P.coeff w*B.coeff x+P.coeff y*B.coeff z≤1 := by
  have h : ({(w,x),(y,z)} : Finset (ℕ×ℕ)) ⊆ antidiagonal (y+z) := by
    intro p hp
    simp only [mem_insert,mem_singleton] at hp
    rcases hp with rfl|rfl <;> exact mem_antidiagonal.mpr (by omega)
  have t := sum_le_sum_of_subset_of_nonneg
    (f:=fun p : ℕ×ℕ => P.coeff p.1*B.coeff p.2) h (fun p _ _ => mul_nonneg (a _) (b _))
  rw [sum_insert (by simp [ne]),sum_singleton] at t
  exact t.trans (by rw [←coeff_mul];exact cap c _)

namespace Side
variable (d : Side U V R W)
theorem lowBit (hs : First s V) (lt : j<s) :
    d.b.A.coeff j=0 ∨ (d.b.A.coeff j=1 ∧ d.B.coeff j=1) := by
  obtain ⟨bit,eq⟩ := d.below hs lt
  rcases bit with v|v
  · exact .inl (by exact_mod_cast eq.trans v)
  exact .inr ⟨by exact_mod_cast eq.trans v,v⟩

theorem income (hs : First s V) (f : Low n (err s U V))
    (e : (err s U V).coeff n=1) (nz : 2*s<n) :
    1≤(err s U V*d.b.A).coeff (n+s) := by
  have u := errat nz.le U V
  have vi : V.coeff (n-s)=1 := by have := d.raw.hv (n-s);have := d.raw.hu (n-2*s);omega
  rw [coeff_mul]
  have z := single_le_sum (s:=antidiagonal (n+s))
    (f:=fun p : ℕ×ℕ => (err s U V).coeff p.1*d.b.A.coeff p.2)
    (a:=(n,s)) ?_ (mem_antidiagonal.mpr rfl)
  · simpa only [e,(d.b0 hs).2.1,mul_one] using z
  rintro ⟨i,j⟩ ij
  have h : i+j=n+s := mem_antidiagonal.mp ij
  change 0≤(err s U V).coeff i*d.b.A.coeff j
  rcases lt_trichotomy i n with l|l|l
  · rw [f i l,zero_mul]
  · rw [l,e,show j=s by omega,(d.b0 hs).2.1];norm_num
  rcases d.lowBit hs (show j<s by omega) with a|⟨a,b⟩
  · rw [a,mul_zero]
  have z := d.noFull (lt_of_le_of_lt (d.act_hit vi).2 (by linarith [d.raw.pos]))
    (i:=i-2*s) (by rw [show n-s-(i-2*s)=j by omega,b]) (by omega)
  rw [a,mul_one,errat (by omega),z]
  have := d.raw.hv (i-s)
  omega
end Side

namespace Bridge
variable (d : Bridge U V R W)
include d
theorem clash (h : W.coeff i=1) (r : W.coeff j=1)
    (bi : d.f.B.coeff (n-i)=1) (bj : d.f.B.coeff (n-j)=1)
    (il : i≤n) (jl : j≤n) : i=j := by
  by_contra ne
  have get (x : ℕ) (q : W.coeff x=1) :
      x≤U.natDegree ∧ d.f.a≤(act d.f.a (reflect U.natDegree R)
      (reflect U.natDegree W)).coeff (U.natDegree-x) := by
    have l := (le_natDegree_of_ne_zero (q.trans_ne one_ne_zero)).trans (d.h.raw.dv.le.trans d.deg.le)
    refine ⟨l,?_⟩
    rw [realAct,coeff_reflect,coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self l,q]
    rcases d.h.raw.hu x with b|b <;> simp [b]
  obtain ⟨a,b⟩ := get i h
  obtain ⟨c,e⟩ := get j r
  have f := twoCells (actNN d.f.raw.pos (revbits d.h.raw.hu _) (revbits d.h.raw.hv _))
    d.f.raw.hb d.f.flip (show U.natDegree-i+(n-j)=U.natDegree-j+(n-i) by omega) (by omega)
  rw [bi,bj,mul_one,mul_one] at f
  linarith only [f,b,e,light d.f.a d.f.raw.pos d.f.cubic]

theorem expense (hs : First s V) (ht : First t W) (st : s<t) (nt : 3*t≤n)
    (g : Low (n+1) (err t R W)) :
    (err t R W*d.f.b.A).coeff (n+s)≤1 := by
  let D := dev t R W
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
    rw [coeff_sub,mul_comm (X^t) R,coeff_mul_X_pow',if_pos (by omega),z,mul_one] at nz ⊢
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
end Bridge
end G105
