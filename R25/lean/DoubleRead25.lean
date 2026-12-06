import PairRows25
import ActualMass24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R24
namespace Green28R25

structure Window (A B : Poly) (r a N : ℕ) where
  S : Single A B r
  ap : 0<a
  I : ℤ[X]
  L : ℤ[X]
  K : ℤ[X]
  inv : InverseAt (unitMask A) I N
  mask : unitMask A=1+X^a*L
  l0 : L.coeff 0=1
  flip : I=1+X^a*K
  k0 : K.coeff 0= -1

theorem window_for {A B : Poly} {r a N : ℕ} (S : Single A B r) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (pos : 0<N) : Nonempty (Window A B r a N) := by
  obtain ⟨L,mask,l0⟩:=first_mask_factor S.a0 au ap least
  obtain ⟨I,K,inv,flip,k0⟩:=band_inverse (mask_data S).2.2.1 mask l0 N pos
  exact ⟨⟨S,Nat.pos_of_ne_zero ap,I,L,K,inv,mask,l0,flip,k0⟩⟩

namespace Window
variable {A B : Poly} {r a N : ℕ} (W : Window A B r a N)

abbrev G := W.I*actualWord A B
abbrev z := (actualWord A B).coeff (2*a)-W.G.coeff (2*a)

theorem data (early : a<r) (fit : 2*a<N) :
    let i:ℤ:=(2*a:ℕ)-(r:ℤ)
    (atZ (R:=ℤ) W.G i:ℝ)=atZ B i ∧ IsBit (atZ W.G i) ∧ IsBit W.z ∧
    (W.z:ℝ)=tailRead A B (2*a:ℕ) ∧
    (atZ W.G i=1 → W.G.coeff (2*a)=1 ∧ (actualWord A B).coeff (2*a)=1 ∧ W.z=0) ∧
    localEntry W.I W.G a 2 1=1-W.z := by
  let i:ℤ:=(2*a:ℕ)-(r:ℤ)
  have small:i<a:=by dsimp [i];omega
  have q:=real_quotient_row W.S W.inv 1 (i:=i) (by dsimp [i];omega)
  simp only [one_mul,asReal,Polynomial.map_one,atZ_neg _ (show i-(r:ℤ)<0 by omega),mul_zero,add_zero] at q
  change (atZ (R:=ℤ) W.G i:ℝ)=atZ B i at q
  obtain ⟨bit,ge,_⟩:=double_inputs W.S early W.mask W.l0 W.flip W.k0 W.inv fit
  change IsBit (atZ W.G i) at bit
  change atZ W.G i≤W.G.coeff (2*a) at ge
  have q2:=real_quotient_row W.S W.inv 1 (i:=(2*a:ℕ)) (by exact_mod_cast fit)
  simp only [one_mul,asReal,Polynomial.map_one,atZ_nat] at q2
  change (W.G.coeff (2*a):ℝ)=B.coeff (2*a)+A.coeff r*atZ (asReal W.I*B) i at q2
  rw [show atZ (asReal W.I*B) i=atZ B i by simpa using inverse_early_read W.flip 1 B small] at q2
  have mass:=mass_row W.S (i:=(2*a:ℕ))
  rw [atZ_nat,atZ_nat] at mass
  change (A*B).coeff (2*a)=B.coeff (2*a)+tailRead A B (2*a:ℕ)+A.coeff r*atZ B i at mass
  have castF : ((actualWord A B).coeff (2*a):ℝ)=(A*B).coeff (2*a):=by
    rw [←as_real_coeff,show asReal (actualWord A B)=A*B from binary_lift W.S.bits]
  have tail:(W.z:ℝ)=tailRead A B (2*a:ℕ):=by dsimp only [z];rw [Int.cast_sub];linarith only [q2,mass,castF]
  have non:0≤W.z:=by exact_mod_cast (show (0:ℝ)≤W.z by rw [tail];exact (mass_bounds W.S _).1)
  have fb : IsBit ((actualWord A B).coeff (2*a)):=by unfold actualWord;rw [mask_coeff];split <;> simp [IsBit]
  have prod : (unitMask A*W.G).coeff (2*a)=(actualWord A B).coeff (2*a):=by
    rw [show unitMask A*W.G=actualWord A B*(unitMask A*W.I) by dsimp [G];ring];exact W.inv.prefix _ fit
  have g0 : W.G.coeff 0=1:=by
    have z0:=initial_cofactor W.S W.inv (i:=0) W.S.ends.1 (by omega)
    rw [W.S.b0] at z0;exact_mod_cast z0.symm
  have sign : ((unitMask A-1)*(W.I-1)*W.G).coeff (2*a)= -1:=by
    have form:(unitMask A-1)*(W.I-1)*W.G=X^(2*a)*(W.L*W.K*W.G):=by
      rw [W.mask,W.flip,show 2*a=a*2 by omega,pow_mul];ring
    simp [form,coeff_X_pow_mul',mul_coeff_zero,W.l0,W.k0,g0]
  have eq:=W.inv.prefix W.G fit
  rw [show W.G*(unitMask A*W.I)=unitMask A*W.G+(W.I-1)*W.G+(unitMask A-1)*(W.I-1)*W.G by ring,
    coeff_add,coeff_add,sign,prod] at eq
  change _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _
  refine ⟨q,bit,?_,tail,?_,?_⟩
  · change W.z=0 ∨ W.z=1
    dsimp only [z] at non ⊢
    rcases fb with f|f <;> rcases bit with b|b <;> omega
  · intro one
    change atZ W.G i=1 at one
    rw [one] at ge
    dsimp only [z] at non ⊢
    rcases fb with f|f <;> omega
  · dsimp only [localEntry,z];rw [pow_one];omega

theorem double_pair (early : a<r) (fit : 2*a<N) (k : ℕ) (far : k*r+2*a<N) :
    PairRep (A.coeff r) k
      ((-1:ℤ)^k*(W.G.coeff (2*a)+(k:ℤ)*(1-W.z)+(k.choose 2:ℤ)))
      ((-1:ℤ)^(k+1)*atZ W.G ((2*a:ℕ)-(r:ℤ))) (B.coeff (k*r+2*a)) := by
  let i:ℤ:=(2*a:ℕ)-(r:ℤ)
  have small:i<a:=by dsimp [i];omega
  obtain ⟨_,_,_,_,_,lin⟩:=W.data early fit
  have g0 : W.G.coeff 0=1:=by
    have z0:=initial_cofactor W.S W.inv (i:=0) W.S.ends.1 (by omega)
    rw [W.S.b0] at z0;exact_mod_cast z0.symm
  have parts:=column_entries (G:=W.G) W.flip W.ap W.k0 g0 2
  have row:=column_sum (fun l=>(parts l).1) k
  rw [show 2+1=3 by decide,sum_range_succ,sum_range_succ,sum_range_succ,sum_range_zero,zero_add,
    Nat.choose_zero_right,Nat.choose_one_right,show localEntry W.I W.G a 2 0=W.G.coeff (2*a) by simp [localEntry],lin,(parts 2).2] at row
  norm_num at row
  have actual:=paired_row W.S W.inv k (2*a) (by omega) far
  change PairRep _ _ (_*(W.I^k*W.G).coeff (2*a)) (_*atZ (W.I^(k+1)*W.G) i) _ at actual
  rw [pow_early_int W.flip _ _ small,row] at actual
  exact actual

end Window
end Green28R25
