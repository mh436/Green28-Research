import Case105

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}

namespace Side
variable (d : Side U V R W)
theorem subtotal (hs : First s V) (f : Low n (err s U V)) (gt : 3*s≤n) (lt : n<5*s)
    (plus : (err s U V).coeff n=1) :
    1≤d.K.coeff (n-s)+d.K.coeff (n-2*s) := by
  have p := hs.pos
  have v := errat (show 2*s≤n by omega) U V
  have u := d.raw.hu (n-2*s)
  have w := d.raw.hv (n-s)
  have a := (d.act_hit (show V.coeff (n-s)=1 by omega)).1
  have g := (d.pre hs f (show n-s<n by omega)).2
  have y := (d.pre hs f (show n-2*s<n by omega)).2
  rw [a,read_at _ (show 2*s≤n-s by omega),show n-s-2*s=n-3*s by omega,
    d.k2 (n:=n-3*s) hs f (by omega) (by omega)] at g
  rw [read_lt _ (show n-2*s<3*s by omega)] at y
  have inc : d.F.coeff (n-3*s)≤d.F.coeff (n-2*s) := by
    rcases d.bf (n-3*s) with h|h
    · have := d.bf (n-2*s);omega
    have := d.push f (show s≤n-2*s by omega) (by omega)
      (by rw [show n-2*s-s=n-3*s by omega,h]) hs
    omega
  by_cases e : n<4*s
  · rw [read_lt _ (by omega)] at g
    rw [read_lt _ (by omega)] at y
    omega
  rw [read_at _ (show 3*s≤n-s by omega), show n-s-3*s=n-4*s by omega] at g
  rw [read_at _ (show 2*s≤n-2*s by omega),show n-2*s-2*s=n-4*s by omega] at y
  by_cases k : d.K.coeff (n-4*s)=0
  · omega
  have o : d.F.coeff (n-4*s)=1 :=
    (d.bf _).resolve_left (fun z => k ((d.k2 hs f (by omega) (by omega)).trans z))
  have b : d.money (n-4*s)=1 := by
    have e := d.mass (n-4*s)
    rw [((low_lift hs.low).right _) _ (by omega), o,Int.cast_one,mul_zero,add_zero] at e
    exact e
  have c := d.push f (show s≤n-3*s by omega) (by omega)
    (by rw [show n-3*s-s=n-4*s by omega,o]) hs
  have d1 := d.drift f (show s≤n-3*s by omega) (by omega)
  have d2 := d.drift f (show s≤n-2*s by omega) (by omega)
  have d3 := d.flow (lows f) (show 2*s≤n by omega)
  rw [show n-3*s-s=n-4*s by omega,c.1,b,Int.cast_one] at d1
  rw [show n-2*s-s=n-3*s by omega,show d.F.coeff (n-2*s)=1 by have := d.bf (n-2*s);omega,
     Int.cast_one] at d2
  rw [a,plus,Int.cast_one] at d3
  have hh : 0<d.a^2*(1-d.a) := mul_pos (sq_pos_of_pos d.raw.pos) (sub_pos.mpr d.raw.lt)
  have bb := (d.cost (n-s)).1
  exfalso
  have e1 : d.money (n-2*s)=1-d.a+d.a^2 := by rw [show d.money (n-3*s)=1-d.a by linarith only [d1]] at d2;linarith only [d2]
  rw [e1] at d3
  linarith only [bb,d3,d.cubic,d.raw.pos,d.raw.lt, mul_pos d.raw.pos (sub_pos.mpr d.raw.lt)]

theorem readMax (hs : First s V) (f : Low n (err s U V))
    (r : i<k+n) (l : i<k+5*s) : read i k d.K≤1 := by
  rcases le_or_gt k i with a|a
  · rw [read_at _ a];exact (d.k5 hs f (by omega) (by omega)).2
  rw [read_lt _ a];omega
end Side

namespace Bridge
variable (d : Bridge U V R W)
include d

theorem apex (c : Cut s t U V R W n) (h : n=5*s)
    (plus : (err s U V).coeff n=1) :
    d.f.K.coeff (n-s)=0 ∧ d.f.K.coeff (n-2*s)= -1 ∧ read (n+s) (2*t) d.f.K≤ -1 := by
  have hs := c.hs
  have st := c.st
  have p := hs.pos
  have ⟨b2,b3⟩ := d.f.top hs c.f h.ge
  have f1 := (d.f.act_hit hs.at_s).1
  have b1 := d.f.k2 (n:=s) hs c.f (by omega) (by omega)
  have v := errSign hs d.f.raw.hu d.f.raw.hv d.f.raw.u (plus.trans_ne one_ne_zero)
  have b4 := (d.f.pre hs c.f (show n-s<n by omega)).2
  rw [(d.f.act_hit (show V.coeff (n-s)=1 by omega)).1,read_at _ (by omega),
    read_at _ (by omega),show n-s-2*s=2*s by omega,show n-s-3*s=s by omega] at b4
  refine ⟨by omega,by rwa [show n-2*s=3*s by omega],?_⟩
  have w := d.before hs c.ht c.f c.g c.five (by omega)
  have e := w (3*s) (by omega)
  rw [coeff_sub,sub_eq_zero] at e
  have eq := d.f.changeRow d.h c.ht (c.g.mono (show 3*s≤n by omega)) (w.mono (by omega)) (by omega)
  rw [e,c.g _ (by omega),read_lt _ (show 3*s<3*t by omega),b3] at eq
  have h1 := d.f.bh (3*s)
  have r := d.f.rd hs (c.f.mono (show 3*s≤n by omega)) (k:=2*t) (by omega) (by omega)
  have g : 2*t≤3*s := le_of_not_gt (by intro u;rw [read_lt _ u] at eq;omega)
  rw [read_at _ g,d.f.k2 (n:=3*s-2*t) hs c.f (by omega) (by omega)] at eq
  let z := 3*s-2*t
  have lz : z<s := by dsimp [z];omega
  have fz : d.f.F.coeff z=1 := by have := d.f.bf (3*s-2*t);dsimp only [z];omega
  have fz1 := (d.f.push c.f (show s≤s+z by omega) (by omega)
    (by rw [show s+z-s=z by omega,fz]) hs).1
  have a3 := (d.f.pre hs c.f (show 3*s+z<n by omega)).2
  rw [read_at _ (by omega),read_at _ (by omega),show 3*s+z-2*s=s+z by omega,
    show 3*s+z-3*s=z by omega,d.f.k2 (n:=s+z) hs c.f (by omega) (by omega),
    d.f.k2 (n:=z) hs c.f (by omega) (by omega),fz1,fz] at a3
  have b := d.f.bf (3*s+z)
  rw [read_at _ (by omega),show n+s-2*t=3*s+z by dsimp [z];omega]
  omega
end Bridge
end G105
