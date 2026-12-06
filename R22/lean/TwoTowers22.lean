import ValueLayers22

noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R21
namespace Green28R22

theorem first_tower {A B : Poly} {t : ℕ} (S : Single A B t) (k : ℕ) :
    Rep (A.coeff t) k ((-1:ℤ)^k) (B.coeff (k*t)) := by
  induction k with
  | zero => exact ⟨1,by simp,by simp,by simp [S.b0]⟩
  | succ k ih =>
    let j:=(k+1)*t
    have past (p) (hp : p∈(units A).erase 0) : Rep (A.coeff t) (k+1) 0 (slot B p j):=by
      by_cases fit : p≤j
      · rw [slot,if_pos fit];apply earlier_rep S
        have :=Nat.pos_of_ne_zero (mem_erase.mp hp).1
        change j-p<j;omega
      · rw [slot,if_neg fit];exact rep_zero _ _
    have mid : slot B t j=B.coeff (k*t):=by dsimp [j,slot];rw [Nat.succ_mul,if_pos (by omega)];congr 1;omega
    have total:=rep_sub (rep_sub (rep_bit _ (Nat.succ_pos k) (S.bits j)) (rep_raise ih))
      (rep_sum _ _ past)
    rw [←mid,←triangular_row S j] at total
    simpa [j,pow_succ] using total

theorem second_tower {A B : Poly} {t a : ℕ} (S : Single A B t) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (k : ℕ) :
    Rep (A.coeff t) k (-((k:ℤ)*(-1:ℤ)^k)) (B.coeff (k*t+a)) := by
  have aa : a∈(units A).erase 0:=mem_erase.mpr ⟨ap,au⟩
  induction k with
  | zero => simpa [(S.least_unit_contact au ap least).1] using rep_zero (A.coeff t) 0
  | succ k ih =>
    let j:=(k+1)*t+a
    have past (p) (hp : p∈((units A).erase 0).erase a) : Rep (A.coeff t) (k+1) 0 (slot B p j):=by
      by_cases fit : p≤j
      · rw [slot,if_pos fit];apply earlier_rep S
        obtain ⟨ne,mem⟩:=mem_erase.mp hp
        obtain ⟨nz,un⟩:=mem_erase.mp mem
        have :=least p un nz
        dsimp [j] at fit ⊢;omega
      · rw [slot,if_neg fit];exact rep_zero _ _
    have mid : slot B t j=B.coeff (k*t+a):=by dsimp [j,slot];rw [Nat.succ_mul,if_pos (by omega)];congr 1;omega
    have alpha : slot B a j=B.coeff ((k+1)*t):=by simp [slot,j]
    have sum:=sum_erase_add ((units A).erase 0) (fun p=>slot B p j) aa
    dsimp only at sum
    have all:=rep_add (rep_sum _ _ past) (first_tower S (k+1))
    rw [←alpha,sum] at all
    have total:=rep_sub (rep_sub (rep_bit _ (Nat.succ_pos k) (S.bits j)) (rep_raise ih)) all
    rw [←mid,←triangular_row S j] at total
    convert total using 1
    simp only [pow_succ, Nat.cast_succ];ring

theorem fractional_rep {A B : Poly} {t k i : ℕ} {c : ℤ} (S : Single A B t) (pos : 0<k)
    (small : k<(minpoly ℤ (A.coeff t)).natDegree) (nz : c≠0) (r : Rep (A.coeff t) k c (B.coeff i)) :
    i∈fracs B := by
  have hi:=factor_integral S.ma S.mb S.bits t
  apply mem_fracs.mpr
  constructor
  · intro z;exact nz (rep_unique hi small r (z ▸ rep_zero _ _))
  · intro z;exact nz (rep_unique hi small r (z ▸ rep_bit _ pos (Or.inr rfl)))

theorem triple_position {A B : Poly} {t : ℕ} (S : Single A B t) : 3*t∈fracs B:=
  fractional_rep S (by decide : 0<3) (normalized_degree_ge_four S) (by decide) (first_tower S 3)

end Green28R22
