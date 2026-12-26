import Three105

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}

namespace Side
variable (d : Side U V R W)
theorem digits (g : Low i (dev s U V)) (si : s≤i) :
    ∃ z : ℤ, d.B.coeff i + d.a*(d.B.coeff (i-s)+(dev s U V).coeff i) = z := by
  have non := nz0 (n0 0 1 (-1) d.raw.u d.raw.v)
  have p : (d.b.P-X^s*d.b.A)*U=dev s U V*d.b.A := by
    have r : U*d.b.P=V*d.b.A := by
      apply mul_left_cancel₀ non
      linear_combination U*d.b.pp-V*d.b.aa
    unfold dev
    linear_combination r
  have q : (d.b.Q-X^s*d.b.P)*U=dev s U V*d.b.P := by
    have r : U*d.b.Q=V*d.b.P := by
      apply mul_left_cancel₀ non
      linear_combination U*d.b.qq-V*d.b.pp
    unfold dev
    linear_combination r
  have collect (X1 X2 : ZP) (eq : (X1-X^s*X2)*U=dev s U V*X2) :
      X1.coeff i-X2.coeff (i-s)=(dev s U V).coeff i*X2.coeff 0 := by
    have l : Low i (X1-X^s*X2) := by apply Low.strip _ d.raw.u;rw [eq];exact g.right _
    have z := congrArg (fun M : ZP => M.coeff i) eq
    simp only at z
    rw [l.head,g.head,d.raw.u,mul_one,coeff_sub,mul_comm (X^s),coeff_mul_X_pow',if_pos si] at z
    exact z
  have pp := collect _ _ p
  have qq := collect _ _ q
  have y := congrArg (fun M : ZP => M.coeff 0) d.b.pp
  simp only [coeff_mul_zero,n0 _ _ _ d.raw.u d.raw.v,one_mul,d.raw.v,mul_zero] at y
  rw [d.a0,mul_one,sub_eq_iff_eq_add] at pp
  rw [y,mul_zero,sub_eq_zero] at qq
  refine ⟨d.b.A.coeff i+d.b.Q.coeff i+d.b.Q.coeff (i-s),?_⟩
  rw [d.b.entry,d.b.entry,pp,qq]
  push_cast
  linear_combination (d.b.Q.coeff (i-s):ℝ)*d.cubic

theorem sameDigit (g : Low j (dev s U V)) (si : s≤i) (ij : i<j)
    (zero : d.B.coeff (i-s)=0) : d.B.coeff i=0 ∨ d.B.coeff i=1 := by
  obtain ⟨z,e⟩ := d.digits (g.mono ij.le) si
  rw [g i ij,zero,Int.cast_zero,zero_add,mul_zero,add_zero] at e
  have h := d.raw.bound i
  have l := d.raw.hb i
  rw [e] at l h ⊢
  norm_cast at *
  omega

theorem beforeDigit (g : Low j (dev s U V)) (si : s≤i) (ij : i<j)
    (nz : 0<d.B.coeff (i-s)) : d.B.coeff i=1-d.a*d.B.coeff (i-s) := by
  obtain ⟨z,e⟩ := d.digits (g.mono ij.le) si
  rw [g i ij,Int.cast_zero,add_zero] at e
  have h : (0:ℝ)<z ∧ (z:ℝ)<2 := by
    constructor
    · linarith only [e,d.raw.hb i,mul_pos d.raw.pos nz]
    · linarith only [e,d.raw.bound i,d.raw.lt,mul_le_mul_of_nonneg_left (d.raw.bound (i-s)) d.raw.pos.le]
  have hh : 0<z ∧ z<2 := by exact_mod_cast h
  rw [show z=1 by omega,Int.cast_one] at e
  linarith only [e]

theorem unit (u : U.coeff i=1) : (act d.a U V).coeff i=1 := by
  have hh := (pair_le d.raw.am d.raw.hb i 0).trans (cap d.raw.bin _)
  rw [d.raw.b,mul_one,realAct,u] at hh
  rw [realAct,u]
  rcases d.raw.hv i with v|v <;> simp [v] at hh ⊢ <;> linarith [d.raw.pos]
theorem minor (v : V.coeff i=1) : (act d.a U V).coeff i=d.a := by
  have hh := (pair_le d.raw.am d.raw.hb i 0).trans (cap d.raw.bin _)
  rw [d.raw.b,mul_one,realAct,v] at hh
  rw [realAct,v]
  rcases d.raw.hu i with u|u <;> simp [u] at hh ⊢ <;> linarith [d.raw.pos]

theorem free (u : U.coeff i=1) (ip : 0<i) : d.B.coeff i=0 := by
  by_contra nz
  have := d.raw.block (lt_of_le_of_ne (d.raw.hb i) (Ne.symm nz)) le_rfl ip (by rw [Nat.sub_self,d.raw.b])
  omega

theorem lost (hs : First s V) (g : Low i (dev s U V)) (si : s<i)
    (diff : (dev s U V).coeff i= -1) :
    U.coeff (i-s)=1 ∧ d.B.coeff i=d.a ∧ i<2*s := by
  have a := diff
  rw [dev,coeff_sub,mul_comm (X^s),coeff_mul_X_pow',if_pos si.le] at a
  have hu : U.coeff (i-s)=1 := by have := d.raw.hu (i-s);have := d.raw.hv i;omega
  obtain ⟨z,e⟩ := d.digits g si.le
  rw [diff,d.free hu (by omega)] at e
  push_cast at e
  have zz : (-1:ℝ)<z ∧ (z:ℝ)<1 := by constructor <;> linarith only [e,d.raw.pos,d.raw.lt,d.raw.hb i,d.raw.bound i]
  have zz' : -1<z ∧ z<1 := by exact_mod_cast zz
  rw [show z=0 by omega,Int.cast_zero] at e
  have bi : d.B.coeff i=d.a := by linarith
  refine ⟨hu,bi,?_⟩
  have h := (d.b0 hs).2.2
  have pb : 0<d.B.coeff s := by rw [h];exact sub_pos.mpr d.raw.lt
  by_contra! l
  have neq : i-s≠s := by
    intro v;rw [v] at hu
    exact pb.ne' (d.free hu hs.pos)
  have t := d.beforeDigit g (show s≤2*s by omega) (by omega) (by rwa [show 2*s-s=s by omega])
  have f := twoCells d.raw.am d.raw.hb d.raw.bin (show i-s+2*s=s+i by omega) neq
  rw [d.unit hu,d.minor hs.at_s,bi,t,show 2*s-s=s by omega,h] at f
  nlinarith [mul_pos d.raw.pos (sub_pos.mpr (light _ d.raw.pos d.cubic))]
end Side
end G105
