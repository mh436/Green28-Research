import NineResults24
import TopDegree24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

theorem degree_spectrum {A B : Poly} {r : ℕ} (S : Single A B r) :
    2*(minpoly ℤ (A.coeff r)).natDegree-1≤(weightValues B).card := by
  have nine:=normalized_nine S
  by_cases high : 6≤(minpoly ℤ (A.coeff r)).natDegree
  swap
  · omega
  have base:=normalized_spectrum S
  suffices extra : (weightValues B).card≠2*((minpoly ℤ (A.coeff r)).natDegree-1) by omega
  obtain ⟨a,au,ap,least⟩:=least_positive_unit S
  obtain ⟨c,cu,cp,cleast⟩:=least_positive_unit S.reflected
  have ends:=S.ends
  have rd:=reverse_degree_eq S.a0
  have twice:=reverse_again S.a0
  have pos : A.natDegree-(A.natDegree-r)=r:=by omega
  have val : A.reverse.coeff (A.natDegree-r)=A.coeff r:=by
    rw [coeff_reverse,revAt_le (by omega),pos]
  by_cases low : a<r
  · exact interior_nonsaturation S au ap least low
  by_cases backLow : c<A.natDegree-r
  · rw [←Green28R18.reverse_values B,←val]
    exact interior_nonsaturation S.reflected cu cp cleast backLow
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
  · exact ternary_nonsaturation S (by omega) (mem_units.mpr S.ma.coeff_natDegree) (fun i iu ip=>(f i iu ip).ge)
      ends.2 late M M' rfl
  rw [←Green28R18.reverse_values B,←val]
  exact ternary_nonsaturation S.reflected (by rw [val];omega) (mem_units.mpr (rd ▸ S.reflected.ma.coeff_natDegree))
    (fun i iu ip=>(b' i iu ip).ge) (by omega) (by omega) M' (by rw [twice];exact M) rd

/-- The opposite spectrum of a raw nonnegative real binary factorization, uniformly in the
    rational algebraic degree of the unique fractional coefficient. -/
theorem single_fraction_spectrum_bound {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t}) :
    max 9 (2*(minpoly ℚ (A.coeff t)).natDegree-1)≤(weightValues B).card := by
  obtain ⟨U,V,j,S,c,w⟩:=normalize_single ma mb ha hb bits sole
  rw [rational_min_degree (factor_integral ma mb bits t),←c,←w]
  exact max_le (normalized_nine S) (degree_spectrum S)

end Green28R24
