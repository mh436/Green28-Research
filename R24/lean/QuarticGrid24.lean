import NormQuot24
import ValueCatalogue24
import InverseRows24
import ThirdUnit23

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23
namespace Green28R24

structure Grid (A B : Poly) (r a : ℕ) where
  S : Single A B r
  dg : (minpoly ℤ (A.coeff r)).natDegree=4
  pal : unitMask A=(unitMask A).reverse
  au : a∈units A
  ap : a≠0
  least : ∀i∈units A,i≠0 → a≤i
  long : 3*a<r
  I : ℤ[X]
  K : ℤ[X]
  L : ℤ[X]
  inv : InverseAt (unitMask A) I (5*r)
  flip : I=1+X^a*K
  band : unitMask A-1=X^a+X^(2*a)*L

theorem grid_exists {A B : Poly} {r a : ℕ} (S : Single A B r) (dg : (minpoly ℤ (A.coeff r)).natDegree=4)
    (pal : unitMask A=(unitMask A).reverse) (au : a∈units A) (ap : a≠0)
    (least : ∀p∈units A,p≠0 → a≤p) (long : 3*a<r) : Nonempty (Grid A B r a) := by
  obtain ⟨L,band⟩:=mask_second S au ap least pal
  obtain ⟨T,p,t0⟩:=first_mask_factor S.a0 au ap least
  obtain ⟨I,K,inv,flip,_⟩:=band_inverse (mask_data S).2.2.1 p t0 (5*r) (by omega)
  exact ⟨⟨S,dg,pal,au,ap,least,long,I,K,L,inv,flip,band⟩⟩

def sym2 (k:ℕ) : ℤ:=(k+1).choose 2
def sym3 (k:ℕ) : ℤ:=(k+2).choose 3

theorem cube_inverse_read {P I Z L G : ℤ[X]} {N a : ℕ} (v : InverseAt P I N)
    (p : P=1+Z) (z : Z=X^a*L) (k : ℕ) (kp : 1≤k) (kb : k≤3) (i : ℕ) (low : i<4*a) (fit : i<N) :
    (I^k*G).coeff i=G.coeff i-(k:ℤ)*(Z*G).coeff i+sym2 k*(Z^2*G).coeff i-sym3 k*(Z^3*G).coeff i := by
  let T:ℤ[X]:=1-C (k:ℤ)*Z+C (sym2 k)*Z^2-C (sym3 k)*Z^3
  have geom : ∃U:ℤ[X],P^k*T=1+Z^4*U:=by
    dsimp only [T]
    interval_cases k
    · refine ⟨-1,?_⟩;simp only [p,T,show sym2 1=1 by decide,show sym3 1=1 by decide];norm_num;ring
    · refine ⟨-5-4*Z,?_⟩;simp only [p,T,show sym2 2=3 by decide,show sym3 2=4 by decide];norm_num;ring
    · refine ⟨-15-24*Z-10*Z^2,?_⟩;simp only [p,T,show sym2 3=6 by decide,show sym3 3=10 by decide];norm_num;ring
  obtain ⟨U,eq⟩:=geom
  have relation : G=P^k*(T*G)+X^(4*a)*(-(L^4*U*G)):=by
    rw [←mul_assoc,eq,z,show 4*a=a*4 by omega,pow_mul];ring
  have row:=read_approx v k relation (i:=(i:ℤ)) (by exact_mod_cast fit) (by exact_mod_cast low)
  rw [atZ_nat,atZ_nat] at row
  rw [row,show T*G=G-C (k:ℤ)*(Z*G)+C (sym2 k)*(Z^2*G)-C (sym3 k)*(Z^3*G) by dsimp [T];ring]
  simp only [coeff_sub,coeff_add,coeff_C_mul]

namespace Grid
variable {A B : Poly} {r a : ℕ} (H : Grid A B r a)
def G:=H.I*actualWord A B
def z:=H.L.coeff 0
def e:=H.G.coeff (2*a)
def x:=H.G.coeff (3*a)
def y:=((unitMask A-1)*H.G).coeff (3*a)

theorem real_early {i:ℕ} (ear : i<r) : (H.G.coeff i:ℝ)=B.coeff i :=
  (initial_cofactor H.S H.inv ear (by omega)).symm

theorem put {i k : ℕ} (early : i<r) (bound : k≤3) :
    Rep (A.coeff r) k ((-1:ℤ)^k*(H.I^k*H.G).coeff i) (B.coeff (k*r+i)) := by
  have v:=Nat.mul_le_mul_right r bound
  exact column_read H.S H.inv early k (by omega)

theorem mask_coeffs :
    let Z:=unitMask A-1
    H.G.coeff 0=1 ∧ H.G.coeff a=0 ∧ Z.coeff (2*a)=H.z ∧
    (Z*H.G).coeff (2*a)=H.z ∧ (Z^2*H.G).coeff (2*a)=1 ∧ (Z^3*H.G).coeff (2*a)=0 ∧
    (Z^2*H.G).coeff (3*a)=2*H.z ∧ (Z^3*H.G).coeff (3*a)=1 := by
  let Z:=unitMask A-1
  have ap:=H.ap
  have long:=H.long
  have z0:=H.real_early (i:=0) (by omega)
  rw [H.S.b0] at z0
  have g0 : H.G.coeff 0=1:=by exact_mod_cast z0
  have aa:=H.real_early (i:=a) (by omega)
  rw [(H.S.least_unit_contact H.au ap H.least).1] at aa
  have ga : H.G.coeff a=0:=by exact_mod_cast aa
  have ex2 : Z^2*H.G=X^(2*a)*H.G+C 2*(X^(3*a)*(H.L*H.G))+X^(4*a)*(H.L^2*H.G):=by
    dsimp [Z];rw [H.band,show 2*a=a*2 by omega,show 3*a=a*3 by omega,show 4*a=a*4 by omega,pow_mul,pow_mul,pow_mul];norm_num;ring
  have ex3 : Z^3*H.G=X^(3*a)*H.G+X^(4*a)*((C 3*H.L+C 3*X^a*H.L^2+X^(2*a)*H.L^3)*H.G):=by
    dsimp [Z];rw [H.band,show 2*a=a*2 by omega,show 3*a=a*3 by omega,show 4*a=a*4 by omega,pow_mul,pow_mul,pow_mul];norm_num;ring
  have ex1 : Z*H.G=X^a*H.G+X^(2*a)*(H.L*H.G):=by dsimp [Z];rw [H.band];ring
  change H.G.coeff 0=1 ∧ H.G.coeff a=0 ∧ Z.coeff (2*a)=H.z ∧ _
  refine ⟨g0,ga,?_,?_,?_,?_,?_,?_⟩
  · dsimp [Z,z];rw [H.band];simp [coeff_X_pow,coeff_X_pow_mul',show 2*a≠a by omega,show a≠2*a by omega]
  all_goals simp only [ex1,ex2,ex3,coeff_add,coeff_C_mul,coeff_X_pow_mul',if_pos (show a≤2*a by omega),
    if_pos (show 2*a≤3*a by omega),if_pos le_rfl,if_neg (show ¬4*a≤2*a by omega),if_neg (show ¬3*a≤2*a by omega),
    if_neg (show ¬4*a≤3*a by omega),show 2*a-a=a by omega,show 3*a-2*a=a by omega,Nat.sub_self,mul_coeff_zero,g0,ga,z]
  all_goals ring

theorem limits : IsBit H.z ∧ IsBit H.e ∧ IsBit H.x ∧ 0≤H.y ∧ H.e≤H.y ∧ H.z+H.e≤1 ∧ H.x+H.y≤1 := by
  have long:=H.long
  have ap:=H.ap
  obtain ⟨_,_,zl,ze,_⟩:=H.mask_coeffs
  have v:=(unitMask_bits A) (2*a)
  rw [coeff_sub,coeff_one,if_neg (show 2*a≠0 by omega),sub_zero] at zl
  have bit (i:ℕ) (e:i<r) : IsBit (H.G.coeff i):=by
    have b:=low_bit H.S e
    rw [←H.real_early e] at b
    exact_mod_cast b
  have mass (i:ℕ) (lt:i<r) : ((unitMask A-1)*H.G).coeff i+H.G.coeff i=(actualWord A B).coeff i:=by
    rw [sub_mul,one_mul,coeff_sub,sub_add_cancel,show unitMask A*H.G=actualWord A B*(unitMask A*H.I) by dsimp [G];ring]
    exact H.inv.prefix _ (by omega)
  have cap (i:ℕ) : (actualWord A B).coeff i≤1:=by rw [actualWord,mask_coeff];split <;> decide
  have two:=mass (2*a) (by omega)
  have three:=mass (3*a) long
  have row:=mass_row H.S (i:=((3*a:ℕ):ℤ))
  have fill:=congrArg (fun U:Poly=>U.coeff (3*a)) (binary_lift H.S.bits)
  change (asReal (actualWord A B)).coeff (3*a)=(A*B).coeff (3*a) at fill
  rw [as_real_coeff] at fill
  have pair:=tail_slot H.S H.au ap ((3*a:ℕ):ℤ)
  rw [show ((3*a:ℕ):ℤ)-a=((2*a:ℕ):ℤ) by push_cast;ring,atZ_nat,←H.real_early (by omega)] at pair
  rw [atZ_nat,atZ_nat,atZ_neg _ (show ((3*a:ℕ):ℤ)-r<0 by omega),mul_zero,add_zero,←H.real_early long,←fill] at row
  change ((actualWord A B).coeff (3*a):ℝ)=_ at row
  change H.y+H.x=_ at three
  rw [←three,Int.cast_add] at row
  have yy : H.e≤H.y:=by exact_mod_cast (show (H.G.coeff (2*a):ℝ)≤H.y by dsimp only [x] at three;change (H.y:ℝ)+(H.G.coeff (3*a):ℝ)=_ at row;linarith only [row,pair])
  rw [ze] at two
  rw [zl] at v
  refine ⟨v,bit _ (by omega),bit _ long,?_,yy,?_,?_⟩
  · have be:=bit (2*a) (by omega);change IsBit H.e at be;rcases be with z|o <;> omega
  · have c:=cap (2*a);change _+H.G.coeff (2*a)≤1;omega
  · have c:=cap (3*a);omega

end Grid
end Green28R24
