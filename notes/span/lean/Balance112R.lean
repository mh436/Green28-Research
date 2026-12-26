import Readout112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem funded (f : Side U V U W) (hs : First p V)
    (lo : Low (n+1) (err p U V)) (np : 3*p≤n) (nn : n<5*p)
    (x : f.K.coeff (n-3*p)=1) (v : f.K.coeff (n-2*p)=1) :
    f.a^2 < f.money (n-p) := by
  have hp := hs.pos
  have f0 := f.k2 (n:=n-3*p) hs lo (by omega) (by omega)
  have f1 := f.bf (n-2*p)
  have mid := (f.pre hs lo (show n-2*p<n+1 by omega)).2
  rw [read_lt _ (show n-2*p<3*p by omega)] at mid
  have rich : f.money (n-3*p)=1 := by
    by_cases a : n-3*p<p
    · have m := f.mass (n-3*p)
      rw [((low_lift hs.low).right f.B) _ a,←f0,x,Int.cast_one] at m
      linarith only [m]
    have o := f.k2 (n:=n-4*p) hs lo (by omega) (by omega)
    rw [read_at _ (by omega),show n-2*p-2*p=n-4*p by omega,o] at mid
    have z : f.F.coeff (n-4*p)=0 := by have := f.bf (n-4*p);omega
    have z0 := f.cost (n-4*p)
    have z1 := f.drift lo (show p≤n-3*p by omega) (by omega)
    rw [show n-3*p-p=n-4*p by omega,←f0,x,Int.cast_one] at z1
    have m : f.money (n-4*p)=0 := by
      rw [z,Int.cast_zero] at z0
      exact le_antisymm z0.2.1 z0.1
    rw [m] at z1
    linarith only [z1]
  have a := f.drift lo (show p≤n-2*p by omega) (by omega)
  rw [show n-2*p-p=n-3*p by omega,rich] at a
  have hit : f.F.coeff (n-2*p)=1 := by
    rcases f1 with z|z
    · rw [z,Int.cast_zero] at a
      exfalso
      linarith only [a,f.raw.pos,(f.cost (n-2*p)).1]
    exact z
  rw [hit,Int.cast_one] at a
  have af := f.drift lo (show p≤n-p by omega) (by omega)
  have full := (f.push lo (show p≤n-p by omega) (by omega)
    (by rw [show n-p-p=n-2*p by omega,hit]) hs).1
  rw [show n-p-p=n-2*p by omega,full,Int.cast_one] at af
  rw [show f.money (n-2*p)=1-f.a by linarith only [a]] at af
  linarith only [af,f.raw.lt]

theorem balance (b : Bridge U V U W) (c : Cut p q U V U W n)
    (beta : (err q U W).coeff n=1) (a : (err p U V).coeff n=0) :
    0≤b.f.K.coeff (n+p) := by
  obtain ⟨np,nn,_,x⟩ := zero_delay b c beta a
  have hp := c.hs.pos
  have lo := c.f.ext a
  rw [read_at _ np] at x
  have v := b.f.k3 c.hs lo (show n-2*p<n+1 by omega) (by omega)
  have m := (b.f.pre c.hs lo (show n-p<n+1 by omega)).2
  rw [read_at _ (by omega),show n-p-2*p=n-3*p by omega,x] at m
  have rd := b.f.rd c.hs (lo.mono (show n-p≤n+1 by omega)) (k:=3*p) (by omega) (by omega)
  have pq := b.f.pre c.hs lo (show n<n+1 by omega)
  rw [read_at _ (by omega)] at pq
  have fb := b.f.bf (n-p)
  have last := b.f.bf (n+p)
  have q0 := b.f.qrow (lows lo) (show n+p<n+1-p+(n+1-p) by omega)
  have ff := b.f.frow c.hs (lows lo) (show n+p<n+1-p+(n+1-p) by omega) (by omega)
  rw [read_at _ (by omega),show n+p-2*p=n-p by omega] at q0
  rw [read_at _ (by omega), read_at _ (by omega), read_at _ (by omega),
      show n+p-2*p=n-p by omega,show n+p-3*p=n-2*p by omega,
      Nat.add_sub_cancel,(lo.right _) n (by omega)] at ff
  have z := row_cap b.f c.hs lo (by omega)
  rcases v with v|v
  · have e : b.f.K.coeff (n-p)≤ -1 := by
      by_contra! l
      have k : read (n-p) (3*p) b.f.K=0 := by omega
      by_cases j : n-2*p<2*p
      · have zz := b.f.k2 (n:=n-2*p) c.hs lo (by omega) j
        have := (b.f.push lo (show p≤n-2*p by omega) (by omega)
          (by rw [show n-2*p-p=n-3*p by omega,←b.f.k2 c.hs lo (by omega) (by omega),x]) c.hs).1
        omega
      have g := (b.f.pre c.hs lo (show n-2*p<n+1 by omega)).2
      rw [read_at _ (by omega),read_lt _ (show n-2*p<3*p by omega)] at g
      rw [read_at _ (by omega),show n-p-3*p=n-2*p-2*p by omega] at k
      have := (b.f.push lo (show p≤n-2*p by omega) (by omega)
        (by rw [show n-2*p-p=n-3*p by omega,←b.f.k2 c.hs lo (by omega) (by omega),x]) c.hs).1
      omega
    by_cases alive : (U*b.f.b.Q).coeff (n+p)=0
    · omega
    have := (b.f.hit alive).1
    omega
  · have i := z.2 (funded b.f c.hs lo np nn x v)
    have witness := witness_Q b.f c.hs lo (by omega)
    omega
end G112Audit
#check G112Audit.funded
#print axioms G112Audit.funded
#check G112Audit.balance
#print axioms G112Audit.balance
