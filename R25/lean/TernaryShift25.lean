import TrinomialLayers25

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R24
namespace Green28R25.Trio
variable {A B:Poly} {r d:ℕ} (H:Trio A B r d)
include H

theorem strict_towers {k:ℕ} (kp:0<k) (kn:k<(minpoly ℤ (A.coeff r)).natDegree) (s:Bool) :
    let x:=B.coeff (loc r d k s)
    0<x ∧ x<1 :=by
  obtain ⟨du,dp,dl⟩:=H.unit_inputs
  have z:=mem_fracs.mp (fractional_rep H.S kp kn (lead_nonzero kp s) (tower_rep H.S du dp dl k s))
  exact ⟨lt_of_le_of_ne (H.S.hb _) (Ne.symm z.1),lt_of_le_of_ne (H.S.toNormalized.ub _) z.2⟩

theorem equal_slots {i e:ℤ} (strict:0<b B i ∧ b B i<1)
    (frac:b B (i+e-r)=b B (i-r)) (unit:b B (i+e-d)=b B (i-d)) :
    b B (i+e)=b B i :=by
  have a:=H.actual i
  have c:=H.actual (i+e)
  rw [frac,unit] at c
  rcases H.fbit i with x|x <;> rcases H.fbit (i+e) with y|y <;>
    rw [x] at a <;> rw [y] at c <;> push_cast at a c <;>
    linarith only [a,c,strict.1,strict.2,zread_nonneg H.S.hb (i+e),zread_cap H.S (i+e)]

theorem end_zeros {i:ℤ} (one:b B i=1) :
    b B (d+i)=0 ∧ b B (d+i-r)=0 :=by
  have row:=H.actual (d+i)
  rw [show (d:ℤ)+i-d=i by ring,one] at row
  have cap:(f A B (d+i):ℝ)≤1:=by rcases H.fbit (d+i) with z|z <;> rw [z] <;> norm_num
  have n:=zread_nonneg H.S.hb ((d:ℤ)+i)
  have m:=zread_nonneg H.S.hb ((d:ℤ)+i-r)
  have mul:=mul_nonneg H.S.positive.le m
  refine ⟨by linarith only [row,cap,n,mul],?_⟩
  by_contra ne
  linarith only [row,cap,n,mul_pos H.S.positive (lt_of_le_of_ne m (Ne.symm ne))]

theorem shifted_third {e:ℤ} (off:e=2*(d:ℤ)-3*r) (fe:f A B e=1)
    (dg:5≤(minpoly ℤ (A.coeff r)).natDegree) :
    b B (3*(r:ℤ)+d+e)=b B (3*(r:ℤ)+d) :=by
  have rp:=H.S.ends.1
  have rd:=H.rd
  have late:=H.late
  have erow:=H.actual e
  rw [fe,Int.cast_one,show b B (e-r)=0 from atZ_neg _ (by omega),
    show b B (e-d)=0 from atZ_neg _ (by omega),mul_zero,add_zero,add_zero] at erow
  have zero:b B 0=1:=by simpa [b,atZ] using H.S.b0
  obtain ⟨bd,bdr⟩:=H.end_zeros zero
  simp only [Int.add_zero] at bd bdr
  obtain ⟨bde,_⟩:=H.end_zeros erow.symm
  have rows:=ternary_middle (ternary_of_real H.S H.mask) (by exact_mod_cast rd)
  have z2:b B (2*(r:ℤ)-d)=0:=rows.1
  have z3:b B (3*(r:ℤ)-d)=0:=rows.2.1
  have s (k:ℕ) (kp:0<k) (kn:k≤3) (side:Bool):
      let x:=b B ((k:ℤ)*r+if side then (d:ℤ) else 0)
      0<x ∧ x<1:=by
    have eq : (k:ℤ)*r+(if side then (d:ℤ) else 0)=((loc r d k side:ℕ):ℤ):=by
      cases side <;> simp [loc]
    simpa only [eq,b,atZ_nat] using H.strict_towers kp (by omega) side
  have standard (k:ℕ) (kp:0<k) (kn:k≤3):0<b B ((k:ℤ)*r) ∧ b B ((k:ℤ)*r)<1:=by
    simpa using s k kp kn false
  have shifted (k:ℕ) (kp:0<k) (kn:k≤3):0<b B ((k:ℤ)*r+d) ∧ b B ((k:ℤ)*r+d)<1:=by
    simpa using s k kp kn true
  have a1:=H.equal_slots (i:=(1:ℕ)* (r:ℤ)) (e:=e) (standard 1 (by decide) (by decide))
    (by simpa using erow.symm.trans zero.symm)
    (by exact (atZ_neg B (show (1:ℕ)*(r:ℤ)+e-d<0 by omega)).trans (atZ_neg B (show (1:ℕ)*(r:ℤ)-d<0 by omega)).symm)
  norm_num at a1
  have a2:=H.equal_slots (i:=2*(r:ℤ)) (e:=e) (standard 2 (by decide) (by decide))
    (by rwa [show 2*(r:ℤ)+e-r=r+e by ring,show 2*(r:ℤ)-r=r by ring])
    (by rw [show 2*(r:ℤ)+e-d=d-r by omega,bdr,z2])
  have a3:=H.equal_slots (i:=3*(r:ℤ)) (e:=e) (standard 3 (by decide) (by decide))
    (by rwa [show 3*(r:ℤ)+e-r=2*r+e by ring,show 3*(r:ℤ)-r=2*r by ring])
    (by rw [show 3*(r:ℤ)+e-d=d by omega,bd,z3])
  have w1:=H.equal_slots (i:=1*(r:ℤ)+d) (e:=e) (shifted 1 (by decide) (by decide))
    (by rw [show 1*(r:ℤ)+d+e-r=d+e by ring,show 1*(r:ℤ)+d-r=d by ring,bde,bd])
    (by rwa [show 1*(r:ℤ)+d+e-d=r+e by ring,show 1*(r:ℤ)+d-d=r by ring])
  rw [one_mul] at w1
  have w2:=H.equal_slots (i:=2*(r:ℤ)+d) (e:=e) (shifted 2 (by decide) (by decide))
    (by rwa [show 2*(r:ℤ)+d+e-r=r+d+e by ring,show 2*(r:ℤ)+d-r=r+d by ring])
    (by rwa [show 2*(r:ℤ)+d+e-d=2*r+e by ring,show 2*(r:ℤ)+d-d=2*r by ring])
  exact H.equal_slots (i:=3*(r:ℤ)+d) (e:=e) (shifted 3 (by decide) (by decide))
    (by rwa [show 3*(r:ℤ)+d+e-r=2*r+d+e by ring,show 3*(r:ℤ)+d-r=2*r+d by ring])
    (by rwa [show 3*(r:ℤ)+d+e-d=3*r+e by ring,show 3*(r:ℤ)+d-d=3*r by ring])

end Green28R25.Trio
