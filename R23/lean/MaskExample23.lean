import UnitShift23

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R17 Green28R21 Green28R22
namespace Green28R23

/-- Every positive dilation of the four-unit R22 boundary mask is impossible. -/
theorem scaled_mask_impossible {A B : Poly} {n : ℕ} (pos : 0<n) (S : Single A B (7*n))
    (mask : units A={0,2*n,15*n,17*n}) : False := by
  classical
  let u:=A.coeff (7*n)
  have uns (p) (hp : p∈units A) : p=0 ∨ p=2*n ∨ p=15*n ∨ p=17*n:=by simpa [mask] using hp
  have u2 : 2*n∈units A:=by simp [mask]
  have u15 : 15*n∈units A:=by simp [mask]
  have least (p) (hp : p∈units A) (nz : p≠0) : 2*n≤p:=by have :=uns p hp;omega
  have b9 : B.coeff (9*n)=u:=by
    rw [show 9*n=2*n+7*n by omega];exact (S.least_unit_contact u2 (by omega) least).2
  have b13 : B.coeff (13*n)=0:=by
    by_contra nz
    have eq:=unit_pair_unique A B S.ha S.hb S.bits (15*n) 0 (2*n) (13*n) (mem_units.mp u15) S.b0
      (mem_units.mp u2 ▸ one_ne_zero) nz (by omega)
    omega
  have tail : (units A).erase 0={2*n,15*n,17*n}:=by ext p;simp [mask];omega
  have rows (j) (ge : 7*n≤j) (lt : j<15*n) :
      (A*B).coeff j=B.coeff j+B.coeff (j-2*n)+u*B.coeff (j-7*n):=by
    have e:=triangular_row S j
    rw [tail] at e
    have no : 2*n∉({15*n,17*n}:Finset ℕ):=by simp;omega
    have no' : 15*n∉({17*n}:Finset ℕ):=by simp;omega
    simp only [sum_insert no,sum_insert no',sum_singleton,slot,if_pos ge,if_pos (show 2*n≤j by omega),
      if_neg (not_le_of_gt lt),if_neg (show ¬17*n≤j by omega),add_zero] at e
    change B.coeff j=(A*B).coeff j-u*B.coeff (j-7*n)-B.coeff (j-2*n) at e
    linarith only [e]
  have filled : (A*B).coeff (11*n)=1:=by
    have live : B.coeff (9*n)≠0:=by rw [b9];exact S.fraction.1
    have nz:=nonzero_sum A B S.ha S.hb (mem_units.mp u2 ▸ one_ne_zero) live
    exact (S.bits _).resolve_left (show (A*B).coeff (11*n)≠0 by rwa [show 11*n=2*n+9*n by omega])
  have e11:=rows (11*n) (by omega) (by omega)
  rw [filled,show 11*n-2*n=9*n by omega,show 11*n-7*n=4*n by omega,b9] at e11
  have e13:=rows (13*n) (by omega) (by omega)
  rw [b13,zero_add,show 13*n-2*n=11*n by omega,show 13*n-7*n=6*n by omega] at e13
  have read : (A*B).coeff (13*n)=1+u*(B.coeff (6*n)-1-B.coeff (4*n)):=by linarith only [e11,e13]
  have up : 0<u:=S.positive
  have below : u<1:=S.below
  have six : B.coeff (6*n)=1:=by
    rcases low_bit S (by omega : 6*n<7*n) with zero|one
    · rw [zero] at read
      have irr:=Green28R18.fractional_irrational S (1/2)
      change u≠((1/2:ℚ):ℝ) at irr
      push_cast at irr
      rcases low_bit S (by omega : 4*n<7*n) with b|b <;> rw [b] at read
      all_goals rcases S.bits (13*n) with v|v <;> rw [v] at read <;> exfalso <;> (first | linarith only [read,up,below] | apply irr;linarith only [read])
    · exact one
  have frac:=fractional_rep S (by decide : 0<2) (by have :=normalized_degree_ge_four S;omega)
    (by decide) (first_tower S 2)
  have nz : B.coeff (2*(7*n))≠0:=(mem_fracs.mp frac).1
  have eq:=unit_pair_unique A B S.ha S.hb S.bits (15*n) (6*n) (7*n) (2*(7*n))
    (mem_units.mp u15) six S.fraction.1 nz (by omega)
  omega

end Green28R23
