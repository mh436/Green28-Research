import InverseBands23
import SevenTable23
import SquareRead23

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R23

theorem double_read {A B : Poly} {r s a} {m P D : ℤ[X]} (H : Side A B r s 0 m P D)
    (long : 2*a<r) (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (tr : m.coeff 3= -1) (sec : m.coeff 2=1) :
    let M:=P^3*D
    let v:=M.coeff (2*a)
    let z:=((P-1)*M).coeff (2*a)
    0≤v ∧ 0≤z ∧ v+z≤1 ∧ D.coeff (2*a)=v-3*z+6 ∧ (P*D).coeff (2*a)=v-2*z+3 := by
  let Z:=P-1
  let M:=P^3*D
  obtain ⟨K,form,k0⟩:=first_mask_factor H.real_factor.a0 au ap least
  rw [←H.mask] at form
  have zp : Z=X^a*K:=by dsimp [Z];rw [form];ring
  have pow:=tail_powers (M:=M) zp k0 (part_zero H.p0 H.d0 3)
  have sq:=(pow 2).1
  have cube:=(pow 3).2 (2*a) (by omega)
  have inv:=inverse_band (D:=D) form (by omega : 2*a<4*a)
  change D.coeff (2*a)=M.coeff (2*a)-3*(Z*M).coeff (2*a)+6*(Z^2*M).coeff (2*a)-10*(Z^3*M).coeff (2*a) ∧
    (P*D).coeff (2*a)=M.coeff (2*a)-2*(Z*M).coeff (2*a)+3*(Z^2*M).coeff (2*a)-4*(Z^3*M).coeff (2*a) at inv
  rw [sq,cube] at inv
  have row:=long_mass_row H long least tr sec (by omega : 2*a≤3*a)
  change 0≤M.coeff (2*a) ∧ 0≤(Z*M).coeff (2*a) ∧ 0≤shifted M r (2*a) ∧
    M.coeff (2*a)+(Z*M).coeff (2*a)+shifted M r (2*a)≤1 at row
  change 0≤M.coeff (2*a) ∧ 0≤(Z*M).coeff (2*a) ∧ M.coeff (2*a)+(Z*M).coeff (2*a)≤1 ∧ _ ∧ _
  exact ⟨row.1,row.2.1,by omega,by simpa only [Int.reduceMul,mul_one,mul_zero,sub_zero] using inv.1,
    by simpa only [Int.reduceMul,mul_one,mul_zero,sub_zero] using inv.2⟩

theorem catalogue_reads {A B : Poly} {r a} {D : ℤ[X]} (S : Single A B r)
    (dg : (minpoly ℤ (A.coeff r)).natDegree=4)
    (e : intMask (A*B).support=mix (minpoly ℤ (A.coeff r)) (unitMask A) (-X^r) 4*D)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (ge : 3≤D.coeff (2*a)) (count : (weightValues B).card=7) :
    (∀j,D.coeff j=0 ∨ D.coeff j=1 ∨ D.coeff j= -3 ∨ D.coeff j=D.coeff (2*a)) ∧
    (∀j,shifted D r j=0 → (unitMask A*D).coeff j=0 ∨ (unitMask A*D).coeff j=1 ∨ (unitMask A*D).coeff j= -2) := by
  have extra:=quartic_cofactor S dg e (3*r+2*a)
  rw [shift_at] at extra
  constructor
  · intro j;apply cubic_table
    intro nz
    have value:=quartic_cofactor S dg e (3*r+j)
    rw [shift_at] at value
    exact seven_table S au ap least (by omega) extra count (by decide : 0<3) (by omega) (by omega) value
  · intro j zero
    have zero' : shifted D (3*r) (2*r+j)=0:=by
      by_cases fit : r≤j
      · simpa only [shifted,if_pos fit,if_pos (show 3*r≤2*r+j by omega),show 2*r+j-3*r=j-r by omega] using zero
      · simp [shifted,show ¬3*r≤2*r+j by omega]
    have value:=quartic_square_read S dg e _ zero'
    rw [shift_at] at value
    apply square_table (K:=D.coeff (2*a))
    intro nz
    exact seven_table S au ap least (by omega) extra count (by decide : 0<2) (by omega) nz value

end Green28R23
