import InverseRows24
import NormQuot24
import EqualityPrefix24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

theorem inverse_difference {P I D : ℤ[X]} {s N : ℕ} (v : InverseAt P I N) (w : InverseAt P D s)
    (le : s≤N) : ∃T:ℤ[X],I=D+X^s*T := by
  obtain ⟨L,l⟩:=v
  obtain ⟨K,k⟩:=w
  refine ⟨-I*K+X^(N-s)*L*D,?_⟩
  calc I=D-I*(P*D-1)+(P*I-1)*D:=by ring
       _=D+X^s*(-I*K+X^(N-s)*L*D):=by
         rw [l,k,show (X:ℤ[X])^N=X^s*X^(N-s) by rw [←pow_add,show s+(N-s)=N by omega]]
         ring

theorem square_exact {I T : ℤ[X]} {a s : ℕ} (shape : I=stepMask a+X^s*T) (F : ℤ[X]) (i : ℕ) :
    (I^2*F).coeff i=((stepMask a)^2*F).coeff i+2*shifted (stepMask a*T*F) s i+shifted (T^2*F) (2*s) i := by
  have eq : I^2*F=(stepMask a)^2*F+C 2*(X^s*(stepMask a*T*F))+X^(2*s)*(T^2*F):=by
    rw [shape,show 2*s=s*2 by omega,pow_mul];norm_num;ring
  rw [eq,coeff_add,coeff_add,coeff_C_mul,shift_coeff,shift_coeff]

theorem square_parity {I T : ℤ[X]} {a s : ℕ} (shape : I=stepMask a+X^s*T) (F : ℤ[X]) (i : ℕ)
    (early : i<2*s) : ∃z:ℤ,(I^2*F).coeff i=F.coeff i+shifted F (2*a) i+2*z := by
  refine ⟨shifted (stepMask a*T*F) s i-shifted F a i,?_⟩
  rw [square_exact shape,step_two,show shifted (T^2*F) (2*s) i=0 by simp [shifted,not_le_of_gt early]];ring

theorem polynomial_unique {u:ℝ} (hi : IsIntegral ℤ u) {f g:ℤ[X]}
    (df:f.natDegree<(minpoly ℤ u).natDegree) (dg:g.natDegree<(minpoly ℤ u).natDegree)
    (e : aeval u f=aeval u g) : f=g := by
  have z : aeval u (f-g)=0:=by rw [map_sub,e,sub_self]
  have dvd:=minpoly.isIntegrallyClosed_dvd hi z
  apply sub_eq_zero.mp
  by_contra nz
  have upper:=(natDegree_sub_le f g).trans_lt (max_lt df dg)
  exact upper.not_le (natDegree_le_of_dvd dvd nz)

theorem actual_fill_word {A B : Poly} {t i : ℕ} (S : Single A B t) (z : (A*B).coeff i=1) :
    (actualWord A B).coeff i=1 := by
  have e : asReal (actualWord A B)=A*B:=binary_lift S.bits
  have w:=congrArg (fun P:Poly=>P.coeff i) e
  change (asReal (actualWord A B)).coeff i=(A*B).coeff i at w
  rw [as_real_coeff,z] at w;exact_mod_cast w

theorem short_rows {A B : Poly} {t a s : ℕ} (S : Single A B t)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i) (early : 2*a<t) (ts : t<s)
    (pref : InverseAt (unitMask A) (stepMask a) s) :
    B.coeff (2*a)=0 ∧ (actualWord A B).coeff t=1 ∧ (actualWord A B).coeff (t+2*a)=1 ∧
      (actualWord A B).coeff (t-2*a)=0 := by
  let P:=unitMask A
  have unit : P.coeff a=1:=by simp [P,unitMask_coeff,mem_units.mp au]
  have q:=pref.prefix 1 (show 2*a<s by omega)
  simp only [one_mul,mul_comm (unitMask A),step_one,shifted,if_pos (show a≤2*a by omega),
    show 2*a-a=a by omega,coeff_one,if_neg (show 2*a≠0 by omega)] at q
  change P.coeff (2*a)-P.coeff a=0 at q
  have u2 : A.coeff (2*a)=1:=by
    have bit : P.coeff (2*a)=1:=by omega
    change (unitMask A).coeff (2*a)=1 at bit
    rw [unitMask_coeff] at bit;split at bit
    · assumption
    · contradiction
  have bt:=S.first_weight.2.1
  have sa:=S.least_unit_contact au ap least
  have mt:=mass_row S (i:=(t:ℤ))
  rw [sub_self,atZ_nat,atZ_nat,show atZ B 0=1 by simpa [atZ] using S.b0,bt] at mt
  have bit:=S.bits t
  have fill:=(bit.resolve_left (by intro zz;linarith only [mt,zz,(mass_bounds S t).1]))
  have tail : tailRead A B t=0:=by linarith only [fill,mt]
  have cg:=tail_slot S au ap (t:ℤ)
  rw [tail] at cg
  have ca : atZ B ((t:ℤ)-a)=0:=by linarith only [cg,zread_nonneg S.hb ((t:ℤ)-a)]
  have cb : B.coeff (t-a)=0:=by simpa only [show (t:ℤ)-a=((t-a:ℕ):ℤ) by omega,atZ_nat] using ca
  have cslot:=tail_slot S au ap ((t+2*a:ℕ):ℤ)
  rw [show ((t+2*a:ℕ):ℤ)-a=((a+t:ℕ):ℤ) by push_cast;ring,atZ_nat,sa.2] at cslot
  have source:=mass_row S (i:=((t+2*a:ℕ):ℤ))
  rw [atZ_nat,atZ_nat] at source
  have filled:=(S.bits (t+2*a)).resolve_left (by
    intro zz
    linarith only [zz,source,cslot,S.positive,S.hb (t+2*a),mul_nonneg S.positive.le (zread_nonneg S.hb (((t+2*a:ℕ):ℤ)-t))])
  let F:=actualWord A B
  obtain ⟨I,v⟩:=integer_inverse P (mask_data S).2.2.1 (s+t+1)
  let G:=I*F
  have g:=actual_quotient_row S v 1 t (by omega)
  have ico:=v.constant (mask_data S).2.2.1 (by omega)
  have at0 : (asReal I*B).coeff 0=1:=by rw [mul_coeff_zero,as_real_coeff,ico,S.b0];norm_num
  simp only [one_mul,show asReal (1:ℤ[X])=1 by simp [asReal],slot,if_pos le_rfl,Nat.sub_self,at0,mul_one] at g
  have gt : G.coeff t=1:=by exact_mod_cast (show (G.coeff t:ℝ)=1 by dsimp only [G,F];linarith only [g,bt])
  have ga:=initial_cofactor S v (show t-a<t by omega) (by omega : t-a<s+t+1)
  rw [cb] at ga
  have ga' : G.coeff (t-a)=0:=by exact_mod_cast ga.symm
  have pe:=pref.prefix (G+X^a*G) ts
  have fe:=v.prefix ((1-X^(2*a))*F) (show t<s+t+1 by omega)
  have pol : (G+X^a*G)*(P*stepMask a)=(1-X^(2*a))*F*(P*I):=by
    dsimp [G,stepMask];rw [show 2*a=a*2 by omega,pow_mul];ring
  rw [pol,fe,sub_mul,one_mul,coeff_sub,coeff_X_pow_mul',if_pos (show 2*a≤t by omega),
    coeff_add,coeff_X_pow_mul',if_pos (show a≤t by omega),gt,ga'] at pe
  have ft:=actual_fill_word S fill
  change F.coeff t=1 at ft
  exact ⟨opposite_unit_hole S (by omega) u2,ft,actual_fill_word S filled,by change F.coeff (t-2*a)=0;omega⟩

end Green28R24
