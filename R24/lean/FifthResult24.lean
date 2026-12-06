import FifthTrinomial24
import FifthInterior24
import OriginalColumns24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

theorem two_unit_mask {A B : Poly} {r : ℕ} (S : Single A B r)
    (outside : ∀i∈units A,i≠0 → i=A.natDegree) : unitMask A=1+X^A.natDegree := by
  have ends:=S.ends
  ext i
  rw [unitMask_coeff,coeff_add,coeff_one,coeff_X_pow]
  by_cases z : i=0
  · subst i;simp [S.a0,show 0≠A.natDegree by omega]
  by_cases d : i=A.natDegree
  · subst i;simp [S.ma.coeff_natDegree,show A.natDegree≠0 by omega]
  have gone : A.coeff i≠1:=fun x=>d (outside i (mem_units.mpr x) z)
  simp [z,d,Ne.symm d,gone]

theorem fifth_no_early {A B : Poly} {r : ℕ} (S : Single A B r)
    (front : ∀i∈units A,0<i → r≤i)
    (back : ∀i∈units A.reverse,0<i → A.natDegree-r≤i) :
    ∀i∈units A,i≠0 → i=A.natDegree := by
  intro i iu ip
  have e:=mem_units.mp iu
  have fit:=le_natDegree_of_ne_zero (show A.coeff i≠0 by rw [e];exact one_ne_zero)
  by_contra neq
  have rev : A.natDegree-i∈units A.reverse:=by apply mem_units.mpr;rw [coeff_reverse,revAt_le (by omega),show A.natDegree-(A.natDegree-i)=i by omega,e]
  have lo:=front i iu (Nat.pos_of_ne_zero ip)
  have hi:=back _ rev (by omega)
  have ends:=S.ends
  have eq : i=r:=by omega
  exact S.fraction.2 (eq ▸ e)

theorem fifth_normalized {A B : Poly} {r : ℕ} (S : Single A B r)
    (deg : (minpoly ℤ (A.coeff r)).natDegree=5) : 9≤(weightValues B).card := by
  obtain ⟨a,au,ap,least⟩:=least_positive_unit S
  obtain ⟨c,cu,cp,cleast⟩:=least_positive_unit S.reflected
  have ends:=S.ends
  have rd:=reverse_degree_eq S.a0
  have twice:=reverse_again S.a0
  have pos : A.natDegree-(A.natDegree-r)=r:=by omega
  have val : A.reverse.coeff (A.natDegree-r)=A.coeff r:=by rw [coeff_reverse,revAt_le (by omega),pos]
  have dg':=(show (minpoly ℤ (A.reverse.coeff (A.natDegree-r))).natDegree=5 by rw [val,deg])
  by_cases low : a<r
  · exact fifth_interior S au ap least low deg
  by_cases high : c<A.natDegree-r
  · rw [←Green28R18.reverse_values B];exact fifth_interior S.reflected cu cp cleast high dg'
  have front (i) (iu : i∈units A) (ip : 0<i) : r≤i:=by have:=least _ iu ip.ne';omega
  have back (i) (iu : i∈units A.reverse) (ip : 0<i) : A.natDegree-r≤i:=by have:=cleast _ iu ip.ne';omega
  have f:=fifth_no_early S front back
  have b:=fifth_no_early S.reflected back (by rw [twice,rd,pos];exact front)
  have b' (i) (iu : i∈units A.reverse) (ip : i≠0) : i=A.natDegree:=by rw [←rd];exact b i iu ip
  have M:=two_unit_mask S f
  have M':=two_unit_mask S.reflected b
  rw [rd] at M'
  have diff:=(opposite_zero S).2
  by_cases late : A.natDegree<2*r
  · exact fifth_ternary S deg (mem_units.mpr S.ma.coeff_natDegree) (fun i iu ip=>(f i iu ip).ge)
      ends.2 late M M' rfl
  rw [←Green28R18.reverse_values B]
  exact fifth_ternary S.reflected dg' (mem_units.mpr (rd ▸ S.reflected.ma.coeff_natDegree))
    (fun i iu ip=>(b' i iu ip).ge) (by omega) (by omega) M' (by rw [twice];exact M) rd

/-- Degree five, arbitrary real polynomials, including arbitrary initial zero runs. -/
theorem single_fraction_fifth {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t})
    (deg : (minpoly ℚ (A.coeff t)).natDegree=5) : 9≤(weightValues B).card := by
  obtain ⟨U,V,j,S,c,w⟩:=normalize_single ma mb ha hb bits sole
  rw [←w]
  exact fifth_normalized S (by rw [c,←rational_min_degree (factor_integral ma mb bits t),deg])

end Green28R24
