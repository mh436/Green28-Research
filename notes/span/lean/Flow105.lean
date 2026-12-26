import Base105

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}

theorem light (a : ℝ) (ha : 0<a) (r : a^3+a=1) : 1<2*a := by
  by_contra! h
  nlinarith [mul_le_mul_of_nonneg_right h (sq_nonneg a)]

theorem liftX (s : ℕ) (U : ZP) : liftR (X^s*U) = X^s*liftR U := by simp [liftR]
theorem errat (h : 2*s≤n) (U V : ZP) :
    (err s U V).coeff n=V.coeff (n-s)-U.coeff (n-2*s) := by
  rw [err,mul_comm,coeff_mul_X_pow',if_pos (by omega),dev,coeff_sub,
    mul_comm,coeff_mul_X_pow',if_pos (by omega),show n-s-s=n-2*s by omega]

namespace Side
variable (d : Side U V R W)

theorem act_hit (vi : V.coeff i=1) : d.F.coeff i=1 ∧ d.money i≤1-d.a := by
  have z := pair_le (bitNN d.raw.hv) d.raw.hb i 0
  rw [lift_coeff,vi,Int.cast_one,d.raw.b,mul_one,add_zero] at z
  have h := mul_le_mul_of_nonneg_left z d.raw.pos.le
  obtain ⟨nn,_,cap⟩ := d.cost i
  have f := d.mass i
  exact ⟨(d.bf i).resolve_left (by intro e;rw [e,Int.cast_zero] at f;linarith [d.raw.pos]),by linarith⟩

theorem flow (lo : Low (n-s) (dev s U V)) (h : 2*s≤n) :
    (d.F.coeff (n-s):ℝ) = d.money (n-s)+d.a*(d.money (n-2*s)+(err s U V).coeff n) := by
  have y := (low_lift lo).head d.B
  rw [d.raw.b,mul_one,show liftR (dev s U V)=liftR V-X^s*liftR U by simp [dev,liftR],
    sub_mul,coeff_sub,mul_assoc,mul_comm (X^s),coeff_mul_X_pow',if_pos (by omega),
    show n-s-s=n-2*s by omega] at y
  have e := lift_coeff (dev s U V) (n-s)
  rw [show liftR (dev s U V)=liftR V-X^s*liftR U by simp [dev,liftR]] at e
  have r : (err s U V).coeff n=(dev s U V).coeff (n-s) := by
    rw [err,mul_comm,coeff_mul_X_pow',if_pos (by omega)]
  rw [e,←r] at y
  rw [←d.mass]
  unfold money
  rw [show (liftR V*d.B).coeff (n-s)=(liftR U*d.B).coeff (n-2*s)+(err s U V).coeff n by linarith only [y]]

theorem drift (f : Low n (err s U V)) (hj : s≤i) (lt : i+s<n) :
    (d.F.coeff i:ℝ)=d.money i+d.a*d.money (i-s) := by
  have y := d.flow (lows (f.mono lt.le)) (show 2*s≤i+s by omega)
  rwa [f (i+s) lt,Nat.add_sub_cancel,show i+s-2*s=i-s by omega,Int.cast_zero,add_zero] at y

theorem push (f : Low n (err s U V)) (hj : s≤i) (lt : i+s<n)
    (h : d.F.coeff (i-s)=1) (hs : First s V) :
    d.F.coeff i=1 ∧ d.money i<1 := by
  have e := d.drift f hj lt
  have pos : 0<d.money (i-s) := by
    by_cases l : i-s<s
    · have t := ((low_lift hs.low).right d.B) _ l
      have z := d.mass (i-s)
      rw [h,t,Int.cast_one] at z;linarith
    have z := d.drift f (le_of_not_gt l) (by omega)
    rw [h,Int.cast_one] at z
    have r := d.cost (i-s-s)
    nlinarith [d.raw.lt,d.raw.pos]
  have a := mul_pos d.raw.pos pos
  have k := d.cost i
  exact ⟨(d.bf i).resolve_left (by intro z;rw [z,Int.cast_zero] at e;linarith),by linarith⟩

theorem top (hs : First s V) (f : Low n (err s U V)) (g : 5*s≤n) :
    d.K.coeff (2*s)=0 ∧ d.K.coeff (3*s)= -1 := by
  have p := hs.pos
  have h1 := (d.act_hit hs.at_s).1
  have h2 := (d.push f (show s≤2*s by omega) (by omega)
    (by rw [show 2*s-s=s by omega,h1]) hs).1
  have h3 := (d.push f (show s≤3*s by omega) (by omega)
    (by rw [show 3*s-s=2*s by omega,h2]) hs).1
  have b2 := (d.pre hs f (show 2*s<n by omega)).2
  have b3 := (d.pre hs f (show 3*s<n by omega)).2
  rw [h2,read_at _ le_rfl,Nat.sub_self,d.k0,read_lt _ (by omega)] at b2
  rw [h3,read_at _ (show 2*s≤3*s by omega),read_at _ le_rfl,Nat.sub_self,d.k0,
    show 3*s-2*s=s by omega,d.k2 (n:=s) hs f (by omega) (by omega),h1] at b3
  omega

theorem endBits (hs : First s V) (f : Low n (err s U V)) (p : n≤5*s) :
    (read n (2*s) d.K=0 ∨ read n (2*s) d.K=1 ∨
     (n=5*s ∧ read n (2*s) d.K= -1)) ∧
    (read n (3*s) d.K=0 ∨ read n (3*s) d.K=1) := by
  have l := hs.pos
  refine ⟨?_,d.rd hs f (by omega) (by omega)⟩
  rcases p.eq_or_lt with h|h
  · right;right;refine ⟨h,?_⟩
    rw [read_at _ (by omega),show n-2*s=3*s by omega,(d.top hs f h.ge).2]
  have := d.rd hs f (k:=2*s) (by omega) (by omega)
  omega
end Side
end G105
