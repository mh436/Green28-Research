import Signs106
import Late106

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}
variable {l b e : ℕ}

namespace Side
variable (d : Side U V R W)
theorem money_low (ul : Low i (U-1)) (h : j<i) : d.money j=d.B.coeff j := by
  have z := ((low_lift ul).right d.B) j h
  rw [show liftR (U-1)=liftR U-1 by simp [liftR],sub_mul,one_mul,coeff_sub,sub_eq_zero] at z
  exact z

theorem minusFive (hs : First s V) (u : Low (3*s+1) (U-1)) (f : Low (5*s+1) (err s U V)) :
    d.K.coeff (5*s)=2 ∧ ((U-1)*d.b.A).coeff (5*s)=0 := by
  have p := hs.pos
  have f' := f.mono (show 5*s≤5*s+1 by omega)
  have q := d.trigger hs f' le_rfl (.inl rfl)
  have hit := d.hit q
  have z := (d.pre hs f (show 5*s<5*s+1 by omega)).2
  obtain ⟨k2,k3⟩ := d.top hs f (by omega)
  rw [read_at _ (by omega),read_at _ (by omega),show 5*s-2*s=3*s by omega,
    show 5*s-3*s=2*s by omega,k2,k3] at z
  have f3 := (d.pre hs f (show 3*s<5*s+1 by omega)).2
  rw [k3,read_at _ (by omega),read_at _ le_rfl,show 3*s-2*s=s by omega,Nat.sub_self,
    d.k0,d.k2 (n:=s) hs f (by omega) (by omega),(d.act_hit hs.at_s).1] at f3
  have m4 := (d.push f (show s≤4*s by omega) (by omega)
    (by rw [show 4*s-s=3*s by omega];omega) hs).2
  refine ⟨by omega,u.mul_zero ?_⟩
  intro j l r ne
  have uj : U.coeff j=1 := by
    rw [coeff_sub,coeff_one,if_neg (by omega)] at ne
    have := d.raw.hu j
    omega
  let m := 5*s-j
  have lm : m<2*s := by dsimp only [m];omega
  change d.b.A.coeff m=0
  rw [d.earlyA u (by omega),d.k2 hs f (by omega) lm]
  have mb : d.B.coeff m≠1 := fun x => one_ne_zero (uj.symm.trans (d.noFull hit.2.2 x r))
  by_cases l : m<s
  · have bl := (d.below hs l).1.resolve_right mb
    have y := d.mass m
    rw [d.money_low u (by omega),((low_lift hs.low).right _) _ l,bl,mul_zero,add_zero] at y
    exact_mod_cast y.symm
  have y : d.B.coeff (m-s)=0 := by
    have h : m-s=4*s-j := by dsimp only [m];omega
    refine (d.below hs (by omega : m-s<s)).1.resolve_right ?_
    intro e
    rw [h] at e
    have g : j≤4*s := by dsimp only [m] at l;omega
    exact one_ne_zero (uj.symm.trans (d.noFull m4 e g))
  have zero := (d.sameDigit (lows f) (le_of_not_gt l) (by omega) y).resolve_right mb
  have k := d.drift f (le_of_not_gt l) (by omega)
  rw [d.money_low u (by omega),d.money_low u (by omega),zero,y,mul_zero,add_zero] at k
  exact_mod_cast k

end Side
namespace Bridge
variable (d : Bridge U V R W)
include d
set_option maxHeartbeats 500000 in
theorem notSolo (f : Far s t k l U V R W) (v : V=triple s l (k+l)) : False := by
  have g := d.long_pos f v
  have p := f.c.hs.pos
  have st := f.c.st
  have r := f.long
  have x : Low (4*s+1) (V-X^s) := by
    intro j hj
    rw [v,triple,coeff_sub,coeff_add,coeff_add,coeff_X_pow,coeff_X_pow,coeff_X_pow]
    split_ifs <;> omega
  have u := d.f.late_mask f.c.hs x (by
    intro j hj
    rw [coeff_sub,far_pre f j (by omega),v,triple_at,coeff_one]
    split_ifs <;> omega)
  have r0 : Low (3*s+1) (R-1) := by
    rw [show R-1=R-U+(U-1) by ring]
    exact (f.agree.mono (by omega)).plus u
  have dev0 : Low (4*s+1) (dev s U V) := by
    rw [show dev s U V=(V-X^s)-X^s*(U-1) by unfold dev;ring]
    exact x.minus (((lowX s).prod u).mono (by omega))
  have ee : Low (5*s+1) (err s U V) := ((lowX s).prod dev0).mono (by omega)
  have b := d.f.late u r0 (f.c.ht.low.mono st.le)
  have eq := d.f.minusFive f.c.hs u ee
  have nn (j : ℕ) (lj : j<3*s) : 0≤d.f.b.A.coeff j := by
    rw [d.f.earlyA u (by omega)]
    have := d.f.k3 f.c.hs ee (n:=j) (by omega) lj
    omega
  have c1 : 0≤((R-1)*d.f.b.A).coeff (5*s) := by
    apply crop r0 _ (fun i li => nn i (by omega))
    intro i
    rw [coeff_sub,coeff_one]
    split
    · subst i;rw [d.h.raw.u];omega
    have := d.h.raw.hu i
    omega
  have c2 : 0≤((W^2+W^3)*d.f.b.A).coeff (5*s) := by
    have a := f.c.ht.low.prod f.c.ht.low
    rw [sq,pow_succ,sq]
    apply crop (a.plus (a.right _)) _ (fun i li => nn i (by omega))
    intro i
    rw [coeff_add]
    have y := bitsNN d.h.raw.hv
    exact add_nonneg (mix y y _) (mix (mix y y) y _)
  have := d.f.bh (5*s)
  omega
end Bridge
end G105
