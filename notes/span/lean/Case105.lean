import Flow105

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}

theorem errSign (hs : First s V) (hu : Bits U) (hv : Bits V) (u : U.coeff 0=1)
    (nz : (err s U V).coeff n≠0) :
    2*s<n ∧
    ((err s U V).coeff n=1 ∧ V.coeff (n-s)=1 ∧ U.coeff (n-2*s)=0 ∨
     (err s U V).coeff n= -1 ∧ V.coeff (n-s)=0 ∧ U.coeff (n-2*s)=1) := by
  have a := errLow hs.low u hs.at_s
  have e : s+s+1≤n := le_of_not_gt (fun h => nz (a n h))
  have r := errat (show 2*s≤n by omega) U V
  have h := hu (n-2*s)
  have f := hv (n-s)
  omega

structure Cut (s t : ℕ) (U V R W : ZP) (n : ℕ) : Prop where
  hs : First s V
  ht : First t W
  st : s<t
  f : Low n (err s U V)
  g : Low n (err t R W)
  five : n≤5*s
  stop : n=5*s ∨ (err s U V).coeff n≠0 ∨ (err t R W).coeff n≠0

theorem cut (hs : First s V) (ht : First t W) (st : s<t) :
    ∃ n, Cut s t U V R W n := by
  classical
  let z := fun n => n=5*s ∨ (err s U V).coeff n≠0 ∨ (err t R W).coeff n≠0
  have m : ∃ n, z n := ⟨5*s,.inl rfl⟩
  let n := Nat.find m
  have e : z n := Nat.find_spec m
  have l : ∀ j, j<n → ¬z j := fun _ h => Nat.find_min m h
  refine ⟨n,hs,ht,st,?_,?_,Nat.find_min' m (show z (5*s) from .inl rfl),e⟩
  · exact fun j lt => Classical.byContradiction (fun v => l j lt (.inr (.inl v)))
  exact fun j lt => Classical.byContradiction (fun v => l j lt (.inr (.inr v)))

namespace Side
variable (d : Side U V R W)
theorem trigger (hs : First s V) (f : Low n (err s U V)) (five : n≤5*s)
    (nz : n=5*s ∨ (err s U V).coeff n≠0) :
    (U*d.b.Q).coeff n≠0 := by
  have p := hs.pos
  have r := (d.base hs f).1
  by_cases h : n=5*s
  · rw [read_at _ (by omega),show n-2*s=3*s by omega,(d.top hs f h.ge).2] at r
    omega
  have h1 := d.rd (k:=2*s) hs f (by omega) (by omega)
  omega

theorem crest (hs : First s V) (f : Low n (err s U V)) (five : n≤5*s)
    (nz : n=5*s ∨ (err s U V).coeff n≠0)
    (neg : (err s U V).coeff n≤0) : 2≤d.K.coeff n := by
  have p := hs.pos
  have pay := (d.hit (d.trigger hs f five nz)).1
  have z := (d.base hs f).2
  by_cases h : n=5*s
  · have t := d.top hs f h.ge
    rw [read_at _ (by omega),read_at _ (by omega),show n-2*s=3*s by omega,show n-3*s=2*s by omega,t.1,t.2] at z
    omega
  obtain ⟨lt,sg⟩ := errSign hs d.raw.hu d.raw.hv d.raw.u (nz.resolve_left h)
  have full : U.coeff (n-2*s)=1 := by omega
  have r := d.rd (k:=2*s) hs f (by omega) (by omega)
  by_cases e : n<3*s
  · rw [read_lt _ e] at z;omega
  rw [read_at _ (show 3*s≤n by omega),d.k2 (n:=n-3*s) hs f (by omega) (by omega)] at z
  have bit := d.bf (n-3*s)
  by_cases b : d.F.coeff (n-3*s)=1
  · have x := d.push f (show s≤n-2*s by omega) (by omega)
      (by rw [show n-2*s-s=n-3*s by omega,b]) hs
    have y := d.part full le_rfl
    rw [Nat.sub_self,d.raw.b] at y
    linarith only [x.2,y]
  omega
end Side

namespace Bridge
variable (d : Bridge U V R W)
include d

theorem exactAt (c : Cut s t U V R W n) :
    0<n ∧ U.coeff n=0 ∧ R.coeff n=0 ∧ Low (n+1) (R-U) := by
  have s0 := c.hs.pos
  have st := c.st
  have le := c.five
  have pre := d.before c.hs c.ht c.f c.g le (by omega)
  have ans : 0<n ∧ U.coeff n=0 ∧ R.coeff n=0 := by
    by_cases k : n=5*s ∨ (err s U V).coeff n≠0
    · have np : 0<n := by
        rcases k with l|l
        · omega
        have := errSign c.hs d.f.raw.hu d.f.raw.hv d.f.raw.u l
        omega
      have hit := d.clear c.hs (d.f.trigger c.hs c.f le k) pre (by omega)
      exact ⟨np,hit.1,hit.2.1⟩
    have h : (err t R W).coeff n≠0 := by have := c.stop;omega
    have := errSign c.ht d.h.raw.hu d.h.raw.hv d.h.raw.u h
    have hit := d.rev.clear c.ht (d.h.trigger c.ht c.g (by omega) (.inr h)) (gap pre) (by omega)
    exact ⟨by omega,hit.2.1,hit.1⟩
  exact ⟨ans.1,ans.2.1,ans.2.2,pre.ext (by rw [coeff_sub,ans.2.1,ans.2.2,sub_self])⟩

theorem solo (c : Cut s t U V R W n)
    (none : (err t R W).coeff n=0) :
    (err s U V).coeff n=1 ∧ 3*t≤n := by
  obtain ⟨np,h1,h2,eq⟩ := d.exactAt c
  have s0 := c.hs.pos
  have st := c.st
  have le := c.five
  have h := d.f.changeRow d.h c.ht c.g (eq.mono (by omega)) np
  have u := d.f.rd c.hs c.f (k:=2*t) (by omega) (by omega)
  have v := d.f.rd c.hs c.f (k:=3*t) (by omega) (by omega)
  have bit := d.f.bh n
  have hit : n=5*s ∨ (err s U V).coeff n≠0 := by have := c.stop;omega
  have plus : 0<(err s U V).coeff n := by
    by_contra! z
    have := d.f.crest c.hs c.f le hit z
    omega
  have sg := errSign c.hs d.f.raw.hu d.f.raw.hv d.f.raw.u plus.ne'
  refine ⟨by omega,?_⟩
  by_contra! z
  have g := d.h.changeRow d.f c.hs c.f (gap (eq.mono (by omega))) np
  have vv := d.h.rd c.ht c.g (k:=2*s) (by omega) (by omega)
  have ww := d.h.rd c.ht c.g (k:=3*s) (by omega) (by omega)
  have k := d.h.k3 c.ht (c.g.ext none) (show n<n+1 by omega) z
  have b := d.h.bh n
  omega
end Bridge
end G105
