import Factor107
import Distance106R
noncomputable section
open Polynomial Finset G103.Poly G104 G105
namespace G108
variable {U V G L R W : ZP} {a : ℝ} {B : RP} {s t n : ℕ}

theorem gap (el : U=G*L) (top : U.coeff 0=1)
    (agree : Low n (G*reflect L.natDegree L-U))
    (ne : reflect L.natDegree L≠L) :
    G.natDegree+2*n+1≤U.natDegree := by
  have h : Low n (reflect L.natDegree L-L) := by
    apply Low.strip (Q:=U) _ top
    have mul := agree.right L
    rw [el] at mul ⊢
    convert mul using 1;ring
  have deg : 2*n+1≤L.natDegree := by
    by_contra! small
    apply ne
    ext i
    by_cases l : i<n
    · exact sub_eq_zero.mp (by rw [←coeff_sub];exact h i l)
    by_cases up : i≤L.natDegree
    · rw [coeff_reflect,revAt_le up]
      by_cases mid : L.natDegree-i=i
      · rw [mid]
      have y := h (L.natDegree-i) (by omega)
      rw [coeff_sub,coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self up] at y
      exact (sub_eq_zero.mp y).symm
    rw [coeff_reflect,revAt_eq_self_of_lt (by omega)]
  have ng := mul_ne_zero_iff.mp (show G*L≠0 by rw [←el];exact nz0 top)
  rw [el,natDegree_mul ng.1 ng.2]
  omega

theorem align (d : Bridge U V R W) (hs : First s V) (ht : First t W) :
    s≠t ∧ ∃ k, 0<k ∧ 2*max s t+k≤5*min s t ∧ Low (2*max s t+k+1) (R-U) := by
  have ne := d.different hs ht
  refine ⟨ne,?_⟩
  rcases lt_or_gt_of_ne ne with h|h
  · obtain ⟨k,p,l,_,_,a,_⟩ := d.distinguish hs ht h
    rw [max_eq_right h.le,min_eq_left h.le]
    exact ⟨k,p,by omega,a⟩
  obtain ⟨k,p,l,_,_,a,_⟩ := d.rev.distinguish ht hs h
  rw [max_eq_left h.le,min_eq_right h.le]
  refine ⟨k,p,by omega,fun i hi => ?_⟩
  have q := a i hi
  rw [coeff_sub] at q ⊢
  omega
end G108
