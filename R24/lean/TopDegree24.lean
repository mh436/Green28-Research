import FifthInterior24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

theorem double_inputs {A B : Poly} {r a N : ℕ} {I K L : ℤ[X]} (S : Single A B r)
    (early : a<r) (mask : unitMask A=1+X^a*L) (l0 : L.coeff 0=1)
    (flip : I=1+X^a*K) (k0 : K.coeff 0= -1) (v : InverseAt (unitMask A) I N) (big : 2*a<N) :
    let G:=I*actualWord A B
    let b:=atZ G ((2*a:ℕ)-(r:ℤ))
    IsBit b ∧ b≤G.coeff (2*a) ∧ 0≤localEntry I G a 2 1 := by
  let G:=I*actualWord A B
  let i:ℤ:=(2*a:ℕ)-(r:ℤ)
  let b:=atZ G i
  have small : i<a:=by dsimp [i];omega
  have lt : i<r:=by omega
  have low:=real_quotient_row S v 1 (i:=i) (by dsimp [i];omega)
  simp only [one_mul,asReal,Polynomial.map_one,one_mul,atZ_neg _ (show i-(r:ℤ)<0 by omega),mul_zero,add_zero] at low
  change (b:ℝ)=atZ B i at low
  have bi:=zread_low S lt
  rw [←low] at bi
  have bit : IsBit b:=by change b=0 ∨ b=1;exact_mod_cast bi
  have q:=real_quotient_row S v 1 (i:=(2*a:ℕ)) (by exact_mod_cast big)
  simp only [one_mul,asReal,Polynomial.map_one,one_mul,atZ_nat] at q
  change (G.coeff (2*a):ℝ)=B.coeff (2*a)+A.coeff r*atZ (asReal I*B) i at q
  rw [show atZ (asReal I*B) i=atZ B i by simpa using inverse_early_read flip 1 B small,←low] at q
  have lb : b≤G.coeff (2*a):=by
    rcases bit with z|o
    · rw [z,Int.cast_zero,mul_zero,add_zero] at q
      rw [z];exact_mod_cast (show (0:ℝ)≤G.coeff (2*a) by rw [q];exact S.hb _)
    · rw [o,Int.cast_one,mul_one] at q
      have pos : 0<G.coeff (2*a):=by exact_mod_cast (show (0:ℝ)<G.coeff (2*a) by rw [q];exact add_pos_of_nonneg_of_pos (S.hb _) S.positive)
      omega
  have g:=initial_cofactor S v S.ends.1 (by omega : 0<N)
  rw [S.b0] at g
  have g0 : G.coeff 0=1:=by exact_mod_cast g.symm
  let P:=unitMask A
  have prod : (P*G).coeff (2*a)=(actualWord A B).coeff (2*a):=by
    rw [show P*G=actualWord A B*(P*I) by dsimp [G];ring];exact v.prefix _ big
  have ub : (P*G).coeff (2*a)≤1:=by rw [prod,actualWord,mask_coeff];split <;> decide
  have sign : ((P-1)*(I-1)*G).coeff (2*a)= -1:=by
    have f : (P-1)*(I-1)*G=X^(2*a)*(L*K*G):=by dsimp [P];rw [mask,flip,show 2*a=a*2 by omega,pow_mul];ring
    simp [f,coeff_X_pow_mul',mul_coeff_zero,l0,k0,g0]
  have e:=v.prefix G big
  change (G*(P*I)).coeff (2*a)=G.coeff (2*a) at e
  rw [show G*(P*I)=P*G+(I-1)*G+(P-1)*(I-1)*G by ring,coeff_add,coeff_add,sign] at e
  refine ⟨bit,lb,?_⟩
  change 0≤localEntry I G a 2 1
  simp only [localEntry,pow_one]
  rcases bit with z|o <;> omega

/-- The largest possible degree in the unreduced coefficient word is one above the tested layer.
    Reduction at that degree subtracts at most one unit from the normalized leading coordinate. -/
theorem highest_extra {A B : Poly} {r a k : ℕ} (S : Single A B r) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (early : a<r) (deg : (minpoly ℤ (A.coeff r)).natDegree=k+1) :
    ∃c:ℤ,(k.choose 2:ℤ)≤c ∧ Rep (A.coeff r) k ((-1:ℤ)^k*c) (B.coeff (k*r+2*a)) := by
  let m:=minpoly ℤ (A.coeff r)
  let N:=k*r+2*a+1
  obtain ⟨L,mask,l0⟩:=first_mask_factor S.a0 au ap least
  obtain ⟨I,K,v,flip,k0⟩:=band_inverse (mask_data S).2.2.1 mask l0 N (by dsimp [N];omega)
  let F:=actualWord A B
  let G:=I*F
  let j:=k*r+2*a
  let i:ℤ:=(2*a:ℕ)-(r:ℤ)
  let b:=atZ G i
  let M:=(I^k*G).coeff (2*a)
  let f:=rowSeries I F r 1 (j:ℤ) (k+1)
  have small : i<a:=by dsimp [i];omega
  obtain ⟨bit,glo,nn⟩:=double_inputs S early mask l0 flip k0 v (by dsimp [N];omega)
  change IsBit b at bit
  change b≤G.coeff (2*a) at glo
  change 0≤localEntry I G a 2 1 at nn
  have g:=initial_cofactor S v S.ends.1 (by dsimp [N];omega : 0<N)
  rw [S.b0] at g
  have g0 : G.coeff 0=1:=by exact_mod_cast g.symm
  have tails:=column_entries (G:=G) flip (Nat.pos_of_ne_zero ap) k0 g0 2
  have row:=column_sum (fun l=>(tails l).1) k
  rw [show 2+1=3 by decide,sum_range_succ,sum_range_succ,sum_range_succ,sum_range_zero,zero_add,
    Nat.choose_zero_right,Nat.choose_one_right,show localEntry I G a 2 0=G.coeff (2*a) by simp [localEntry],(tails 2).2] at row
  norm_num at row
  have non:=mul_nonneg (Nat.cast_nonneg k) nn
  have bound : (k.choose 2:ℤ)+b≤M:=by dsimp only [M];omega
  have hi:=factor_integral S.ma S.mb S.bits r
  have actual:=series_actual S v 1 (i:=(j:ℤ)) (k+1) (by dsimp [N,j];omega) (by dsimp [j];push_cast;nlinarith only [early])
  have ev : aeval (A.coeff r) f=B.coeff j:=by simpa [f,F,asReal] using actual
  have c0:=series_coeff I F r 1 (i:=(j:ℤ)) (k+1) k (by omega)
  have c1:=series_coeff I F r 1 (i:=(j:ℤ)) (k+1) (k+1) le_rfl
  have F0 : f.coeff k=(-1:ℤ)^k*M:=by
    simpa only [f,one_mul,show (j:ℤ)-(k:ℤ)*r=((2*a:ℕ):ℤ) by dsimp [j];push_cast;ring,atZ_nat,M,show I^(k+1)*F=I^k*G by dsimp [G];rw [pow_succ];ring] using c0
  have F1 : f.coeff (k+1)=(-1:ℤ)^(k+1)*b:=by
    have eq : (j:ℤ)-((k+1:ℕ):ℤ)*r=i:=by dsimp [i,j];push_cast;ring
    simpa only [f,one_mul,eq,show I^(k+1+1)*F=I^(k+1)*G by dsimp [G];rw [pow_succ I (k+1)];ring,pow_early_int flip _ _ small,b] using c1
  have rep:=lower_monic_rep (m:=m) (n:=k) (f:=f) deg (minpoly.monic hi) (minpoly.aeval ℤ (A.coeff r)) (series_deg _ _ _ _ _ _)
  rw [ev,F0,F1,pow_succ (-1:ℤ) k] at rep
  have tr:=(single_fraction_trace_coefficients S.ma S.mb S.ha S.hb S.bits S.sole).1
  change -m.coeff (m.natDegree-1)=0 ∨ -m.coeff (m.natDegree-1)=1 at tr
  rw [show m.natDegree-1=k by change m.natDegree=k+1 at deg;omega] at tr
  refine ⟨M+b*m.coeff k,?_,?_⟩
  · rcases bit with z|o
    · rw [z,zero_mul,add_zero];omega
    · rw [o,one_mul];omega
  · convert rep using 1;ring

theorem interior_nonsaturation {A B : Poly} {r a : ℕ} (S : Single A B r)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i) (early : a<r) :
    (weightValues B).card≠2*((minpoly ℤ (A.coeff r)).natDegree-1) := by
  let n:=(minpoly ℤ (A.coeff r)).natDegree
  let k:=n-1
  have d : 4≤n:=normalized_degree_ge_four S
  have dg : (minpoly ℤ (A.coeff r)).natDegree=k+1:=by change n=k+1;dsimp [k];omega
  have kt : 3≤k:=by dsimp [k];omega
  obtain ⟨c,lb,rep⟩:=highest_extra S au ap least early dg
  have ch : 3≤k.choose 2:=(show (3:ℕ).choose 2=3 by decide) ▸ Nat.choose_le_choose 2 kt
  have big : 3≤c:=by omega
  intro full
  have sign : (-1:ℤ)^k≠0:=pow_ne_zero _ (by decide)
  obtain ⟨s,tag,_⟩:=saturated_read S au ap least full (by omega) (by omega) (mul_ne_zero sign (by omega)) rep
  cases s
  · change (-1:ℤ)^k*c=(-1:ℤ)^k at tag
    have one : c=1:=mul_left_cancel₀ sign (by simpa using tag)
    omega
  · change (-1:ℤ)^k*c= -((k:ℤ)*(-1:ℤ)^k) at tag
    have negative : c= -(k:ℤ):=mul_left_cancel₀ sign (by rw [tag];ring)
    omega

end Green28R24
