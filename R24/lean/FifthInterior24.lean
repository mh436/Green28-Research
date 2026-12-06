import ActualSeries24
import TowerCatalogue24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

theorem pow_low_shape {I K : ℤ[X]} {a : ℕ} (shape : I=1+X^a*K) (k : ℕ) :
    ∃T:ℤ[X],I^k=1+X^a*T := by
  induction k with
  | zero => exact ⟨0,by simp⟩
  | succ k ih =>
    obtain ⟨T,e⟩:=ih
    exact ⟨T+K+X^a*T*K,by rw [pow_succ,e,shape];ring⟩

theorem inverse_early_read {I K : ℤ[X]} {a : ℕ} (shape : I=1+X^a*K) (k : ℕ) (B : Poly) {i : ℤ} (h : i<a) :
    atZ (asReal (I^k)*B) i=atZ B i := by
  obtain ⟨T,e⟩:=pow_low_shape shape k
  have eq : asReal (I^k)*B=B+X^a*(asReal T*B):=by rw [e];simp [asReal];ring
  rw [eq,atZ_add,atZ_shift,atZ_neg _ (show i-(a:ℤ)<0 by omega),add_zero]

theorem pow_early_int {I K : ℤ[X]} {a : ℕ} (shape : I=1+X^a*K) (k : ℕ) (G : ℤ[X]) {i : ℤ} (h : i<a) :
    atZ (I^k*G) i=atZ G i := by
  obtain ⟨T,e⟩:=pow_low_shape shape k
  rw [show I^k*G=G+X^a*(T*G) by rw [e];ring,atZ_add,atZ_shift,atZ_neg _ (show i-(a:ℤ)<0 by omega),add_zero]

theorem fourth_inverse_double {A B : Poly} {r a N : ℕ} {I K L : ℤ[X]} (S : Single A B r)
    (early : a<r) (ap : 0<a) (mask : unitMask A=1+X^a*L) (l0 : L.coeff 0=1)
    (flip : I=1+X^a*K) (k0 : K.coeff 0= -1) (v : InverseAt (unitMask A) I N) (big : 2*a<N) :
    let G:=I*actualWord A B
    6≤(I^4*G).coeff (2*a) ∧ (atZ (I^5*G) ((2*a:ℕ)- (r:ℤ))=0 ∨ atZ (I^5*G) ((2*a:ℕ)-(r:ℤ))=1) := by
  let G:=I*actualWord A B
  let P:=unitMask A
  let i:ℤ:=(2*a:ℕ)-(r:ℤ)
  have small : i<a:=by dsimp [i];omega
  have lt : i<r:=by omega
  have q:=(real_quotient_row S v 1 (i:=(2*a:ℕ)) (by exact_mod_cast big))
  simp only [one_mul,asReal,Polynomial.map_one,one_mul,atZ_nat] at q
  have back : atZ (asReal I*B) i=atZ B i:=by simpa using inverse_early_read flip 1 B small
  change (G.coeff (2*a):ℝ)=B.coeff (2*a)+A.coeff r*atZ (asReal I*B) i at q
  rw [back] at q
  have nz : 0≤G.coeff (2*a):=by
    exact_mod_cast (show (0:ℝ)≤G.coeff (2*a) by rw [q];exact add_nonneg (S.hb _) (mul_nonneg (S.ha _) (zread_nonneg S.hb _)))
  have e0:=initial_cofactor S v S.ends.1 (by omega : 0<N)
  rw [S.b0] at e0
  have g0 : G.coeff 0=1:=by exact_mod_cast e0.symm
  have prod : (P*G).coeff (2*a)=(actualWord A B).coeff (2*a):=by
    rw [show P*G=actualWord A B*(P*I) by dsimp [G];ring];exact v.prefix _ big
  have ub : (P*G).coeff (2*a)≤1:=by rw [prod,actualWord,mask_coeff];split <;> decide
  have sign : ((P-1)*(I-1)*G).coeff (2*a)= -1:=by
    have f : (P-1)*(I-1)*G=X^(2*a)*(L*K*G):=by dsimp [P];rw [mask,flip,show 2*a=a*2 by omega,pow_mul];ring
    simp [f,coeff_X_pow_mul',mul_coeff_zero,l0,k0,g0]
  have id : G*(P*I)=P*G+(I-1)*G+(P-1)*(I-1)*G:=by ring
  have e:=v.prefix G big
  change (G*(P*I)).coeff (2*a)=G.coeff (2*a) at e
  rw [id,coeff_add,coeff_add,sign] at e
  have tail:=column_entries (G:=G) flip ap k0 g0 2
  have row:=column_sum (fun l=>(tail l).1) 4
  have const : localEntry I G a 2 0=G.coeff (2*a):=by simp [localEntry]
  have lin : 0≤localEntry I G a 2 1:=by simp only [localEntry,pow_one];omega
  rw [show 2+1=3 by decide,sum_range_succ,sum_range_succ,sum_range_succ,sum_range_zero,zero_add,
      Nat.choose_zero_right,Nat.choose_one_right,const,(tail 2).2] at row
  rw [show Nat.choose 4 2=6 by decide] at row
  norm_num at row
  change 6≤(I^4*G).coeff (2*a) ∧ _
  refine ⟨by omega,?_⟩
  change atZ (I^5*G) i=0 ∨ atZ (I^5*G) i=1
  rw [pow_early_int flip _ _ small]
  have eq:=real_quotient_row S v 1 (i:=i) (by dsimp [i];omega)
  simp only [one_mul,asReal,Polynomial.map_one,one_mul,atZ_neg _ (show i-(r:ℤ)<0 by omega),mul_zero,add_zero] at eq
  change (atZ (R:=ℤ) G i:ℝ)=atZ B i at eq
  rcases zread_low S lt with z|o
  · left;exact_mod_cast eq.trans z
  · right;exact_mod_cast eq.trans o

theorem fifth_interior {A B : Poly} {r a : ℕ} (S : Single A B r) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (early : a<r) (deg : (minpoly ℤ (A.coeff r)).natDegree=5) :
    9≤(weightValues B).card := by
  let m:=minpoly ℤ (A.coeff r)
  let N:=4*r+2*a+1
  obtain ⟨L,mask,l0⟩:=first_mask_factor S.a0 au ap least
  obtain ⟨I,K,v,flip,k0⟩:=band_inverse (mask_data S).2.2.1 mask l0 N (by dsimp [N];omega)
  let G:=I*actualWord A B
  let i:=4*r+2*a
  let f:=rowSeries I (actualWord A B) r 1 (i:ℤ) 5
  have vals:=fourth_inverse_double S early (Nat.pos_of_ne_zero ap) mask l0 flip k0 v (by dsimp [N];omega)
  have actual:=series_actual S v 1 (i:ℤ) 5 (by dsimp [i,N];omega) (by dsimp [i];push_cast;omega)
  have act : aeval (A.coeff r) f=B.coeff i:=by simpa [f,asReal] using actual
  have c4:=series_coeff I (actualWord A B) r 1 (i:ℤ) 5 4 (by decide)
  have c5:=series_coeff I (actualWord A B) r 1 (i:ℤ) 5 5 le_rfl
  have F4 : f.coeff 4=(I^4*G).coeff (2*a):=by
    simpa only [f,one_mul,show (i:ℤ)-(4:ℤ)*r=(2*a:ℕ) by dsimp [i];push_cast;ring,atZ_nat,
      show (4:ℕ)+1=5 by decide,show I^5*actualWord A B=I^4*G by dsimp [G];ring,
      show (-1:ℤ)^4=1 by decide,Nat.cast_ofNat] using c4
  have F5 : f.coeff 5= -atZ (I^5*G) ((2*a:ℕ)-(r:ℤ)):=by
    simpa only [f,one_mul,show (i:ℤ)-(5:ℤ)*r=(2*a:ℕ)-(r:ℤ) by dsimp [i];push_cast;ring,
      show (5:ℕ)+1=6 by decide,show I^6*actualWord A B=I^5*G by dsimp [G];ring,
      show (-1:ℤ)^5= -1 by decide,neg_one_mul,Nat.cast_ofNat] using c5
  have hi:=factor_integral S.ma S.mb S.bits r
  have rep:=lower_monic_rep (m:=m) (n:=4) (f:=f) deg (minpoly.monic hi) (minpoly.aeval ℤ (A.coeff r))
    (series_deg _ _ _ _ _ _)
  rw [act,F4,F5] at rep
  let c:=(I^4*G).coeff (2*a)-(-atZ (I^5*G) ((2*a:ℕ)-(r:ℤ)))*m.coeff 4
  change Rep (A.coeff r) 4 c (B.coeff i) at rep
  have tr:=(single_fraction_trace_coefficients S.ma S.mb S.ha S.hb S.bits S.sole).1
  change -m.coeff (m.natDegree-1)=0 ∨ -m.coeff (m.natDegree-1)=1 at tr
  rw [show m.natDegree-1=4 by change m.natDegree=5 at deg;omega] at tr
  change 6≤(I^4*G).coeff (2*a) ∧ _ at vals
  have big : 5≤c:=by
    obtain ⟨v0,v1⟩:=vals
    change atZ (I^5*G) _=0 ∨ atZ (I^5*G) _=1 at v1
    rcases v1 with z|o
    · dsimp only [c];rw [z,neg_zero,zero_mul,sub_zero];omega
    · dsimp only [c];rw [o,neg_one_mul,sub_neg_eq_add];omega
  by_contra! bad
  have cap:=normalized_spectrum S
  have full : (weightValues B).card=2*((minpoly ℤ (A.coeff r)).natDegree-1):=by rw [deg] at cap ⊢;omega
  obtain ⟨s,hit,_⟩:=saturated_read S au ap least full (by decide : 0<4) (by omega) (by omega) rep
  cases s <;> norm_num [towerLead] at hit <;> omega

end Green28R24
