import Delta106
import Block106

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}
variable {l b e : ℕ}

namespace Neg
variable {d : Bridge U V R W} (c : Neg d s t k l b e)
include c
theorem posTwo : 0<d.f.B.coeff (2*s) := by
  have h := c.f.c.hs
  rw [two_mul]
  exact two_pos d.f.b d.f.raw d.f.ind d.f.head h.at_s h.low

theorem reach (lim : i≤s) (endpt : b=k ∨ i≤e+b ∧ i≤e+k) :
    Low i (U-core k e) ∧ Low (2*s+i) (U-R) := by
  induction i with
  | zero =>
    have h := c.facts
    exact ⟨fun _ a => by omega, (gap c.f.agree).mono (by omega)⟩
  | succ j ih =>
    have h := c.facts
    have le : b=k ∨ j≤e+b ∧ j≤e+k := by omega
    obtain ⟨u,r⟩ := ih (by omega) le
    have z := c.row u (by omega) le r
    rw [show residue j b k e=0 by unfold residue;split_ifs <;> omega,if_neg (by omega : j≠s)] at z
    have zero : (U-core k e).coeff j=0 := by
      by_cases y : j≤e
      · exact c.front j (by omega)
      have base : (core k e).coeff j=0 := by rw [coreAt];split_ifs <;> omega
      rw [coeff_sub,base,sub_zero]
      apply (d.f.raw.hu j).resolve_right
      intro bad
      have ht := d.f.hot bad (show j≤2*s+j by omega)
        (by rw [Nat.add_sub_cancel];exact c.posTwo)
      have hn := ht.2 (by omega)
      have m := d.f.ban c.f.c.hs (by omega) c.base.1 bad (by omega)
      have y0 := (d.f.below c.f.c.hs (by omega : j<s)).2.trans (d.f.free bad (by omega))
      have zero : d.f.b.A.coeff j=0 := by exact_mod_cast y0
      have r := d.f.bitStep c.f.c.hs (by omega : j<s) b
      rw [mod_at,zero,m,coeff_sub,base] at z
      have h1 := d.h.raw.hu (2*s+j)
      have h2 := d.f.bh (2*s+j)
      omega
    have bit := d.f.level c.f.c.hs (by omega : j<s) c.base.1 c.f.pos b
    have h1 := d.f.bf (2*s+j)
    have h2 := d.f.bh (2*s+j)
    have hh : (U-R).coeff (2*s+j)=0 := by rw [coeff_sub];omega
    exact ⟨u.ext zero,r.ext hh⟩

theorem both (lim : i≤s) (endpt : b=k ∨ i≤e+b ∧ i≤e+k) :
    Low i (R-core k e) := by
  obtain ⟨l,h⟩ := c.reach lim endpt
  rw [show R-core k e=R-U+(U-core k e) by ring]
  exact ((gap h).mono (by omega)).plus l

theorem same : b≠k := by
  intro eq
  have h := c.facts
  obtain ⟨u,r⟩ := c.reach le_rfl (.inl eq)
  have z := c.row u le_rfl (.inl eq) r
  have base : (core k e).coeff s=0 := by rw [coreAt];split_ifs <;> omega
  have a := c.f.c.hs
  have x := d.f.free (i:=s)
  have no : U.coeff s=0 := by
    apply (d.f.raw.hu s).resolve_right
    intro p
    have := x p a.pos
    have y := (d.f.b0 a).2.2
    linarith [d.f.raw.lt]
  rw [show modl k b=1 by rw [modl,eq,add_sub_cancel_right],one_mul,(d.f.b0 a).2.1,
    residue,if_pos eq,coeff_sub,no,base,if_pos rfl] at z
  have z1 := (d.f.cold a.at_s (show s≤2*s+s by omega)
    (by rw [Nat.add_sub_cancel];exact c.posTwo)).1
  have z2 := d.f.bh (2*s+s)
  omega
end Neg
end G105
