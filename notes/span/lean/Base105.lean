import Pay105

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}

theorem skipRow (z : Low n A) (h : 0<s) : read n s A=0 := by
  rcases le_or_gt s n with l|l
  · rw [read_at A l];exact z _ (by omega)
  exact read_lt _ l

theorem dlow (u : U.coeff 0=1) (hs : First s V) (f : Low n (err s U V)) :
    Low (max (s+1) (n-s)) (dev s U V) :=
  by
    by_cases e : s+1≤n-s
    · rw [max_eq_right e];exact lows f
    rw [max_eq_left (by omega : n-s≤s+1)]
    unfold dev
    apply (hs.low.minus ((lowX s).right U)).ext
    rw [coeff_sub,hs.at_s,(lowX s).head,coeff_X_pow,if_pos rfl,u,one_mul,sub_self]

namespace Side
variable (d : Side U V R W)
theorem base (hs : First s V) (f : Low n (err s U V)) :
    (U*d.b.Q).coeff n=read n (2*s) d.K+2*(err s U V).coeff n ∧
    d.F.coeff n=d.K.coeff n+read n (2*s) d.K+read n (3*s) d.K+
      2*(err s U V).coeff n := by
  have l := dlow d.raw.u hs f
  have hp := hs.pos
  have hh : n<max (s+1) (n-s)+max (s+1) (n-s) := by omega
  rw [d.qrow l hh,d.frow hs l hh (by omega),f.head,d.a0,mul_one,skipRow (f.right _) hp]
  omega

theorem changeRow (b : Side R W U V) (ht : First t W) (f : Low n (err t R W))
    (eq : Low n (R-U)) (pos : 0<n) :
    d.H.coeff n=d.K.coeff n+read n (2*t) d.K+read n (3*t) d.K+
      2*(err t R W).coeff n+3*(R.coeff n-U.coeff n) := by
  have l := dlow b.raw.u ht f
  have hp := ht.pos
  rw [d.hrow ht l eq (by omega) (by omega) (by omega) (by omega), f.head,
    eq.head,coeff_sub,d.a0,mul_one,mul_one,skipRow (f.right _) hp]
  omega

theorem pre (hs : First s V) (f : Low i (err s U V)) (l : n<i) :
    (U*d.b.Q).coeff n=read n (2*s) d.K ∧
    d.F.coeff n=d.K.coeff n+read n (2*s) d.K+read n (3*s) d.K := by
  simpa [f n l] using d.base hs (f.mono l.le)

theorem k2 (hs : First s V) (f : Low i (err s U V)) (l : n<i)
    (r : n<2*s) : d.K.coeff n=d.F.coeff n := by
  have z := (d.pre hs f l).2
  rw [read_lt _ r,read_lt _ (show n<3*s by omega)] at z
  omega
theorem k3 (hs : First s V) (f : Low i (err s U V)) (l : n<i)
    (r : n<3*s) : d.K.coeff n=0 ∨ d.K.coeff n=1 := by
  obtain ⟨q0,z⟩ := d.pre hs f l
  have bit := d.bf n
  rw [read_lt _ r] at z
  rcases le_or_gt (2*s) n with g|g
  · rw [read_at _ g,d.k2 (n:=n-2*s) hs f (by omega) (by omega)] at q0 z
    have b := d.bf (n-2*s)
    by_cases v : (U*d.b.Q).coeff n=0
    · omega
    have := (d.hit v).1
    omega
  rw [read_lt _ g] at z
  omega

theorem rd (hs : First s V) (f : Low n (err s U V)) (j : 0<k) (r : n<3*s+k) :
    read n k d.K=0 ∨ read n k d.K=1 := by
  rcases le_or_gt k n with g|g
  · rw [read_at _ g]
    exact d.k3 hs f (by omega) (by omega)
  exact .inl (read_lt _ g)

theorem k5 (hs : First s V) (f : Low i (err s U V)) (l : n<i)
    (r : n<5*s) : -1≤d.K.coeff n ∧ d.K.coeff n≤1 := by
  obtain ⟨q0,z⟩ := d.pre hs f l
  have p := hs.pos
  have bit := d.bf n
  have b1 := d.rd (k:=2*s) hs (f.mono l.le) (by omega) (by omega)
  have b2 := d.rd (k:=3*s) hs (f.mono l.le) (by omega) (by omega)
  by_cases v : (U*d.b.Q).coeff n=0
  · omega
  have := (d.hit v).1
  omega
end Side
namespace Bridge
variable (d : Bridge U V R W)
include d

theorem clear (hs : First s V) (z : (U*d.f.b.Q).coeff n≠0)
    (eq : Low k (R-U)) (le : n≤k+s-1) :
    U.coeff n=0 ∧ R.coeff n=0 ∧ ((R-U)*d.f.b.A).coeff n=0 := by
  obtain ⟨_,pos,lt⟩ := d.f.hit z
  obtain ⟨j,jl,hj,hb⟩ := d.f.witness pos
  have bn := ne_of_lt ((d.f.part hj jl).trans_lt lt)
  have js : s≤n-j := le_of_not_gt (fun h => bn (((d.f.below hs h).1).resolve_left hb.ne'))
  have sj := hs.pos
  have y := eq j (by omega)
  rw [coeff_sub,hj,sub_eq_zero] at y
  have lose (i : ℕ) (h : i≤n) (one : d.f.B.coeff (n-i)=1) : U.coeff i=0 ∧ R.coeff i=0 :=
    ⟨d.f.noFull lt one h,d.f.cross d.h d.deg y hb (by omega) bn one h⟩
  have both := lose n le_rfl (by rw [Nat.sub_self,d.f.raw.b])
  refine ⟨both.1,both.2,eq.mul_zero ?_⟩
  intro i ik il ne
  by_contra nz
  obtain ⟨bits,x⟩ := d.f.below hs (show n-i<s by omega)
  have b := bits.resolve_left (by rw [←x];exact_mod_cast nz)
  have w := lose _ il b
  exact ne (by rw [coeff_sub,w.1,w.2,sub_self])

theorem before (hs : First s V) (ht : First t W)
    (f : Low i (err s U V)) (g : Low i (err t R W))
    (ss : i≤5*s) (tt : i≤5*t) : Low i (R-U) := by
  have sub {n : ℕ} {X Y P Q : ZP} (a : Side X Y P Q) (b : Side P Q X Y)
      {k l : ℕ} (x : First k Y) (y : First l Q)
      (lo : Low i (err k X Y)) (ro : Low i (err l P Q))
      (ik : i≤5*k) (il : i≤5*l) (ni : n<i) (agree : Low n (P-X)) (np : 0<n) :
      P.coeff n≤X.coeff n := by
    have u := x.pos
    have v := y.pos
    have row := a.changeRow b y (ro.mono ni.le) agree np
    rw [ro _ ni] at row
    have by2 := a.rd (k:=2*l) x (lo.mono ni.le) (by omega) (by omega)
    have by3 := a.rd (k:=3*l) x (lo.mono ni.le) (by omega) (by omega)
    have b5 := a.k5 x lo ni (by omega)
    have bh := a.bh n
    omega
  intro k
  induction k using Nat.strong_induction_on with
  | h k ih =>
    intro ki
    by_cases h : k=0
    · subst k;rw [coeff_sub,d.h.raw.u,d.f.raw.u,sub_self]
    have eq : Low k (R-U) := fun j jl => ih j jl (by omega)
    have l := sub d.f d.h hs ht f g ss tt ki eq (by omega)
    have r := sub d.h d.f ht hs g f tt ss ki (gap eq) (by omega)
    rw [coeff_sub];omega
end Bridge
end G105
