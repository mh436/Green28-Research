import Peak110
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit
namespace G110
variable {U V W : ZP} {p q n d i j : ℕ}

theorem sole (sym : U=reflect U.natDegree U) (five : U.support.card≤5) (u : U.coeff 0=1)
    (pi : 0<i) (ij : i<j) (lt : 2*j<U.natDegree)
    (a : U.coeff i=1) (b : U.coeff j=1) : False := by
  let D := U.natDegree
  have rev (t : ℕ) (l : t≤D) (val : U.coeff t=1) : U.coeff (D-t)=1 := by
    have z := congrArg (fun P : ZP => P.coeff (D-t)) sym
    change U.coeff (D-t)=(reflect D U).coeff (D-t) at z
    rw [coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self l] at z
    exact z.trans val
  have m : U.coeff (D-j)=1 := rev j (by omega) b
  have r : U.coeff (D-i)=1 := rev i (by omega) a
  have z : U.coeff D=1 := by simpa using rev 0 (by omega) u
  have sub : ({0,i,j,D-j,D-i,D} : Finset ℕ) ⊆ U.support := by
    intro t ht
    simp only [mem_insert,mem_singleton] at ht
    apply mem_support_iff.mpr
    rcases ht with h|h|h|h|h|h <;> subst t <;> omega
  have le := (card_le_card sub).trans five
  simp only [card_insert_of_not_mem (show 0 ∉ ({i,j,D-j,D-i,D} : Finset ℕ) by simp;omega),
    card_insert_of_not_mem (show i ∉ ({j,D-j,D-i,D} : Finset ℕ) by simp;omega),
    card_insert_of_not_mem (show j ∉ ({D-j,D-i,D} : Finset ℕ) by simp;omega),
    card_insert_of_not_mem (show D-j ∉ ({D-i,D} : Finset ℕ) by simp;omega),
    card_insert_of_not_mem (show D-i ∉ ({D} : Finset ℕ) by simp;omega),card_singleton] at le
  omega

theorem half (b : Bridge U V U W) (hs : First p V) (ht : First q W)
    (eq : W=reflect U.natDegree V)
    (ne : V.coeff (p+d)≠W.coeff (q+d))
    (earlier : ∀ j, j<d → V.coeff (p+j)=W.coeff (q+j)) :
    p+q+2*d<U.natDegree := by
  have v := b.width ht
  have w := b.rev.width hs
  have bound : p+q+d≤U.natDegree := by
    by_contra! l
    exact ne ((coeff_eq_zero_of_natDegree_lt (show V.natDegree<p+d by omega)).trans
      (coeff_eq_zero_of_natDegree_lt (show W.natDegree<q+d by omega)).symm)
  let t := U.natDegree-(p+q+d)
  by_contra! short
  have h : V.coeff (p+t)=W.coeff (q+t) := by
    rcases lt_trichotomy t d with l|l|l
    · exact earlier _ l
    · rw [eq,coeff_reflect,revAt_le (by omega),show U.natDegree-(q+t)=p+t by omega]
    · exfalso
      omega
  apply ne
  rw [eq,coeff_reflect,revAt_le (by omega),show U.natDegree-(q+d)=p+t by omega,h,
    eq,coeff_reflect,revAt_le (by omega),show U.natDegree-(q+t)=p+d by omega]
end G110
