import Real41

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40
namespace Green28R41

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

theorem signs (u : Input a A B) : -u.t.l≤u.t.m+u.t.k := by
  have h := mul_pos (sub_pos.mpr u.lt) (u.nonreal 1)
  have r := u.rel
  unfold Cubic at r
  have p : (0:ℝ)<1+(u.t.m:ℝ)+u.t.k+u.t.l := by linarith only [r,h]
  norm_cast at p
  omega

theorem narrow {m k L r c e x y : ℤ} (le : L≤m+k) (neg : r<0)
    (hc : digit c) (he : digit e) (hx : digit x) (hy : digit y)
    (ax : r=1+2*e+k)
    (z : x+r*y=c+(c+1-m+e)+k*r+e*(1+e+k))
    (w : -e*x+(m-L-c-e)*y+(1-L)-(m-L)*r+(1-(m-L))*e+c≤1) :
    r= -1 ∧ c=1 ∧ m+k=L ∧
      ((e=0 ∧ k= -2 ∧ x=0 ∧ m=5+y) ∨ (e=1 ∧ k= -4 ∧ y=0 ∧ m=6-x)) := by
  have e2 : e*e=e := by rcases he with h|h <;> simp [h]
  have eq : k=r-1-2*e := by omega
  rw [eq] at z
  have hh : 0≥(m+k-L)*(1-r-e+y)+(-r-c)+(1-e)*x+(1+e-c)*y := by
    rw [eq]
    linarith only [e2,z,w]
  unfold digit at *
  have a := mul_nonneg (show 0≤m+k-L by omega) (show 0≤1-r-e+y by omega)
  have b := mul_nonneg (show 0≤1-e by omega) (show 0≤x by omega)
  have d := mul_nonneg (show 0≤1+e-c by omega) (show 0≤y by omega)
  have h : m+k=L := by
    by_contra ne
    have := mul_pos (show 0<m+k-L by omega) (show 0<1-r-e+y by omega)
    omega
  have nr : r= -1 := by omega
  have c1 : c=1 := by omega
  refine ⟨nr,c1,h,?_⟩
  rw [nr,c1,h] at hh
  rw [nr,c1] at z
  rcases he with a|a <;> rw [a] at z hh eq <;> ring_nf at z hh <;> omega

theorem arithmetic {m k L r c e w q x y z : ℤ}
    (pos : 0<L) (le : L≤m+k) (out : ¬digit r)
    (hc : digit c) (he : digit e)
    (ax : r=1+2*e+k)
    (row : z=c+(c+1-m+e)+k*r+e*(1+e+k))
    (const : w+L*(r+e)≤1)
    (other : w-q+(1-L)-(m-L)*r+(1-(m-L))*e+c≤1)
    (hx : digit x) (hy : digit y)
    (slot : z=x+r*y) (wlo : 1-L≤w)
    (lo : -e*x+(m-L-c-e)*y≤w-q) :
    r= -1 ∧ c=1 ∧ m+k=L ∧
      ((e=0 ∧ k= -2 ∧ x=0 ∧ m=5+y) ∨ (e=1 ∧ k= -4 ∧ y=0 ∧ m=6-x)) := by
  have neg : r<0 := by
    by_contra ep
    unfold digit at out he
    have h := mul_le_mul_of_nonneg_left (show 2≤r+e by omega) pos.le
    omega
  exact narrow le neg hc he hx hy ax (slot.symm.trans row) (by omega)

end Green28R41
