import RealOverlap22
import ZeroThird22

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R17 Green28R21
namespace Green28R22

theorem mask_mul_row {A : Poly} (a0 : A.coeff 0=1) (N : ℤ[X]) (j : ℕ) :
    (unitMask A*N).coeff j=N.coeff j+∑p∈(units A).erase 0,shifted N p j := by
  have all : (unitMask A*N).coeff j=∑p∈units A,shifted N p j:=by
    simp only [unitMask,intMask,Finset.sum_mul,finset_sum_coeff,shift_coeff]
  rw [all,←sum_erase_add (units A) (fun p=>shifted N p j) (mem_units.mpr a0)]
  simp [shifted,add_comm]

theorem prefix_bridge {A B : Poly} {t a k : ℕ} {D : ℤ[X]} (S : Single A B t)
    (least : ∀i∈units A,i≠0 → a≤i) (near : t<2*a) (d0 : D.coeff 0=1)
    (lo : ∀i<t,B.coeff i=(((unitMask A)^(k+3)*D).coeff i:ℝ)) (j : ℕ) (jt : j≤t) :
    (((unitMask A)^(k+3)*D).coeff j:ℝ)=(((unitMask A)^(k+2)*D).coeff j:ℝ)+
      ∑p∈(units A).erase 0,slot B p j := by
  let P:=unitMask A
  let N:=P^(k+2)*D
  have each (p) (hp : p∈(units A).erase 0) : (shifted N p j:ℝ)=slot B p j:=by
    obtain ⟨nz,un⟩:=mem_erase.mp hp
    have la:=least p un nz
    by_cases fit : p≤j
    · have ja : j-p<a:=by omega
      have jp : j-p<t:=by omega
      have eq:=equal_prefix_powers (mask_data S).2.2.1 d0 (mask_prefix_one S.a0 least ja)
      rw [shifted,if_pos fit,slot,if_pos fit,lo _ jp]
      change (((unitMask A)^(k+2)*D).coeff (j-p):ℝ)=_
      rw [eq _ _ le_rfl,eq _ _ le_rfl]
    · simp [shifted,slot,fit]
  have mul : (unitMask A)^(k+3)*D=unitMask A*N:=by
    dsimp [N,P];rw [show k+3=k+2+1 by omega,pow_succ'];ring
  rw [mul,mask_mul_row S.a0,Int.cast_add,Int.cast_sum,Finset.sum_congr rfl each]

theorem signed_prefix {A B : Poly} {t a k : ℕ} {D : ℤ[X]} (S : Single A B t)
    (least : ∀i∈units A,i≠0 → a≤i) (near : t<2*a) (d0 : D.coeff 0=1)
    (lo : ∀i<t,B.coeff i=(((unitMask A)^(k+3)*D).coeff i:ℝ))
    (mt : ((unitMask A)^(k+3)*D).coeff t=0) :
    let N:=(unitMask A)^(k+2)*D
    (∀i<t,(-1≤N.coeff i ∧ N.coeff i≤1) ∧ (N.coeff i=1 → B.coeff i=1)) ∧ N.coeff t=0 := by
  let N:=(unitMask A)^(k+2)*D
  constructor
  · intro i it
    have row:=triangular_row S i
    rw [show slot B t i=0 by simp [slot,not_le_of_gt it],mul_zero,sub_zero] at row
    have br:=prefix_bridge S least near d0 lo i it.le
    rw [←lo _ it] at br
    have z : (N.coeff i:ℝ)=2*B.coeff i-(A*B).coeff i:=by
      change B.coeff i=(N.coeff i:ℝ)+_ at br
      linarith only [br,row]
    have bit:=low_bit S it
    have f:=S.bits i
    have unit (b : B.coeff i=1) : (A*B).coeff i=1:=by
      have x:=nonzero_sum A B S.ha S.hb (S.a0 ▸ one_ne_zero) (b ▸ one_ne_zero)
      exact f.resolve_left (by simpa using x)
    rcases bit with b|b
    · have bounds : (-1:ℝ)≤(N.coeff i:ℝ) ∧ (N.coeff i:ℝ)≤0:=by
        rcases f with v|v <;> rw [b,v] at z <;> constructor <;> linarith only [z]
      have zz : -1≤N.coeff i ∧ N.coeff i≤0:=by exact_mod_cast bounds
      change (-1≤N.coeff i ∧ N.coeff i≤1) ∧ (N.coeff i=1 → B.coeff i=1)
      omega
    · rw [b,unit b] at z
      have z1 : N.coeff i=1:=by exact_mod_cast (show (N.coeff i:ℝ)=1 by linarith only [z])
      change (-1≤N.coeff i ∧ N.coeff i≤1) ∧ (N.coeff i=1 → B.coeff i=1)
      exact ⟨by omega,fun _=>b⟩
  · have all (p) (un : p∈(units A).erase 0) : slot B p t=0:=by
      obtain ⟨nz,hp⟩:=mem_erase.mp un
      by_cases fit : p≤t
      · rw [slot,if_pos fit,fractional_row_hole S hp (Nat.pos_of_ne_zero nz) fit]
      · simp [slot,fit]
    have b:=prefix_bridge S least near d0 lo t le_rfl
    rw [sum_eq_zero all,mt,Int.cast_zero,add_zero] at b
    exact_mod_cast b.symm

end Green28R22
