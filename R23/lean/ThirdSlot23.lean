import UnitShift23

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R23

theorem first_linear {A B : Poly} {t s a} {m P D : ℤ[X]} (H : Side A B t s 0 m P D)
    (at' : a<t) (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (tr : m.coeff 3= -1) (sec : m.coeff 2=1) : (P*D).coeff a= -2 := by
  have gap (i) (lt : i<a) : P.coeff i=(1:ℤ[X]).coeff i:=by rw [H.mask];exact mask_prefix_one H.real_factor.a0 least lt i le_rfl
  have pa : P.coeff a=1:=by simp [H.mask,unitMask_coeff,mem_units.mp au]
  have diff (n : ℕ) : (P^n*D).coeff a-D.coeff a=n:=by
    simpa [pa,coeff_one,ap,Ne.symm ap] using power_gap P 1 D a n H.p0 (by simp) H.d0 gap
  have s1:=diff 1
  have s2:=diff 2
  have val:=H.first_square at' au ap least tr sec
  rw [pow_one] at s1
  omega

/-- Multiplier of the third coefficient of the reversed norm minus the forward norm. -/
theorem third_slot_difference {A B : Poly} {t s a h : ℕ} {m P D : ℤ[X]} (H : Side A B t s 0 m P D)
    (dim : s=t+h) (pos : 0<h) (at' : a<t) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (tr : m.coeff 3= -1) (sec : m.coeff 2=1) :
    shifted (P*D) (3*s) (3*t+a)-shifted (P*D) (3*t) (3*t+a)=2+shifted D (3*h) a := by
  rw [shift_at,first_linear H at' au ap least tr sec]
  by_cases fit : 3*h≤a
  · have small : a-3*h<a:=by omega
    have same:=equal_prefix_powers H.p0 H.d0 (t:=a-3*h) (by rw [H.mask];exact mask_prefix_one H.real_factor.a0 least small)
    have j : (P*D).coeff (a-3*h)=D.coeff (a-3*h):=by simpa only [pow_one] using same _ 1 le_rfl
    rw [shifted,if_pos (by omega),show 3*t+a-3*s=a-3*h by omega,j,shifted,if_pos fit]
    omega
  · simp [shifted,fit,show ¬3*s≤3*t+a by omega]

theorem third_touching {A B : Poly} {t s a h : ℕ} {m P D : ℤ[X]} (H : Side A B t s 0 m P D)
    (dim : s=t+h) (touch : 3*h=a) (at' : a<t) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (tr : m.coeff 3= -1) (sec : m.coeff 2=1) :
    shifted (P*D) (3*s) (3*t+a)-shifted (P*D) (3*t) (3*t+a)=3 := by
  rw [third_slot_difference H dim (by omega) at' au ap least tr sec,touch]
  simp [shifted,H.d0]

end Green28R23
