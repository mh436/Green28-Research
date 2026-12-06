import TernaryFourth25
import StrongSpectrum24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R24
namespace Green28R25

theorem oriented_ternary {A B:Poly} {r d:ℕ} (S:Single A B r)
    (rd:r<d) (late:d<2*r) (dim:A.natDegree=d)
    (front:unitMask A=1+X^d) (back:unitMask A.reverse=1+X^d)
    (dg:5≤(minpoly ℤ (A.coeff r)).natDegree) :
    3*(minpoly ℤ (A.coeff r)).natDegree-5≤(weightValues B).card :=by
  have impossible:3*r≠2*d:=by
    intro res
    exact ternary_resonance (ternary_of_real S.reflected back) (by rw [dim];omega) (by rw [dim];omega)
  exact (Trio.mk S front dim rd late impossible).spectrum dg

theorem normalized_three_columns {A B:Poly} {r:ℕ} (S:Single A B r) :
    3*(minpoly ℤ (A.coeff r)).natDegree-5≤(weightValues B).card :=by
  by_cases dg:5≤(minpoly ℤ (A.coeff r)).natDegree
  swap
  · have nine:=normalized_nine S;omega
  obtain ⟨a,au,ap,least⟩:=least_positive_unit S
  obtain ⟨c,cu,cp,cl⟩:=least_positive_unit S.reflected
  have ends:=S.ends
  have rd:=reverse_degree_eq S.a0
  have twice:=reverse_again S.a0
  have pos:A.natDegree-(A.natDegree-r)=r:=by omega
  have val:=reversed_weight S
  by_cases low:a<r
  · exact early_bound S au ap least low
  by_cases high:c<A.natDegree-r
  · rw [←Green28R18.reverse_values B,←val]
    exact early_bound S.reflected cu cp cl high
  have front (i) (iu:i∈units A) (ip:0<i):r≤i:=by have:=least _ iu ip.ne';omega
  have back (i) (iu:i∈units A.reverse) (ip:0<i):A.natDegree-r≤i:=by have:=cl _ iu ip.ne';omega
  have f:=fifth_no_early S front back
  have b:=fifth_no_early S.reflected back (by rw [twice,rd,pos];exact front)
  have M:=two_unit_mask S f
  have M':=two_unit_mask S.reflected b
  rw [rd] at M'
  have diff:=(opposite_zero S).2
  by_cases late:A.natDegree<2*r
  · exact oriented_ternary S ends.2 late rfl M M' dg
  rw [←Green28R18.reverse_values B,←val]
  exact oriented_ternary S.reflected (by omega) (by omega) rd M' (by rw [twice];exact M) (by rwa [val])

/-- For any monic nonnegative real factors with binary product, one fractional position
    in A forces at least max(9,3n-5) distinct fractional values in B. -/
theorem single_fraction_three_columns {A B:Poly} {t:ℕ} (ma:A.Monic) (mb:B.Monic)
    (ha:Nonneg A) (hb:Nonneg B) (bits:Binary (A*B)) (sole:fracs A={t}) :
    max 9 (3*(minpoly ℚ (A.coeff t)).natDegree-5)≤(weightValues B).card :=by
  obtain ⟨U,V,j,S,c,w⟩:=normalize_single ma mb ha hb bits sole
  rw [rational_min_degree (factor_integral ma mb bits t),←c,←w]
  exact max_le (normalized_nine S) (normalized_three_columns S)

theorem single_fraction_three_columns_right {A B:Poly} {t:ℕ} (ma:A.Monic) (mb:B.Monic)
    (ha:Nonneg A) (hb:Nonneg B) (bits:Binary (A*B)) (sole:fracs B={t}) :
    max 9 (3*(minpoly ℚ (B.coeff t)).natDegree-5)≤(weightValues A).card :=
  single_fraction_three_columns mb ma hb ha (by rwa [mul_comm]) sole

end Green28R25
