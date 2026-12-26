import Closed106
noncomputable section
open Polynomial Finset G103.Poly G104
namespace G106
variable {a : ℝ} {A B : RP}

def places (A : RP) (a : ℝ) := A.support.filter (fun i => A.coeff i=a)
theorem place (ha : a≠0) (A : RP) (i : ℕ) :
    i ∈ places A a ↔ A.coeff i=a := by
  simp only [places,mem_filter,mem_support_iff]
  exact ⟨And.right,fun h => ⟨h.trans_ne ha,h⟩⟩

theorem encode (pa : 0<a) (la : a<1)
    (vals : ∀ i, A.coeff i=0 ∨ A.coeff i=1 ∨ A.coeff i=a) :
    act a (mask (places A 1)) (mask (places A a))=A := by
  ext i
  rw [realAct,mask_at,mask_at]
  simp only [place one_ne_zero,place pa.ne']
  rcases vals i with v|v|v <;> split_ifs <;> push_cast <;> linarith

theorem leading (pa : 0<a) (la : a<1)
    (vals : ∀ i, A.coeff i=0 ∨ A.coeff i=1 ∨ A.coeff i=a)
    (heavy : ∃ i, A.coeff i=1) (nb : B≠0) (pos : NN B) (prod : Bin (A*B)) :
    A.Monic ∧ B.Monic := by
  obtain ⟨i,hi⟩ := heavy
  have na : NN A := fun j => by rcases vals j with v|v|v <;> linarith
  have n : A≠0 := by intro en;rw [en,coeff_zero] at hi;exact zero_ne_one hi
  have le := (pair_le na pos i B.natDegree).trans (cap prod _)
  rw [hi,one_mul,←leadingCoeff] at le
  have endpt := prod (A*B).natDegree
  rw [←leadingCoeff,leadingCoeff_mul] at endpt
  have h := endpt.resolve_left (mul_ne_zero (leadingCoeff_ne_zero.mpr n) (leadingCoeff_ne_zero.mpr nb))
  have w := vals A.natDegree
  rw [←leadingCoeff] at w
  have m : A.leadingCoeff=1 := by
    rcases w with v|v|v
    · exact False.elim (leadingCoeff_ne_zero.mpr n v)
    · exact v
    rw [v] at h
    linarith only [h,mul_le_mul_of_nonneg_left le pa.le,la]
  rw [m,one_mul] at h
  exact ⟨m,h⟩

theorem unshift (pa : 0<a) (la : a<1)
    (vals : ∀ i, A.coeff i=0 ∨ A.coeff i=1 ∨ A.coeff i=a)
    (heavy : ∃ i, A.coeff i=1) (minor : (places A a).Nonempty)
    (nb : B≠0) (pos : NN B) (prod : Bin (A*B)) :
    Input a (mask (places A.reverse 1)) (mask (places A.reverse a)) B.reverse := by
  obtain ⟨m,n⟩ := leading pa la vals heavy nb pos prod
  have z : A.reverse.coeff 0=1 := by rw [coeff_reverse,revAt_zero,m.coeff_natDegree]
  have g : B.reverse.coeff 0=1 := by rw [coeff_reverse,revAt_zero,n.coeff_natDegree]
  have vs : ∀ i, A.reverse.coeff i=0 ∨ A.reverse.coeff i=1 ∨ A.reverse.coeff i=a := by
    intro i;rw [coeff_reverse];apply vals
  have bb : NN B.reverse := by intro i;rw [coeff_reverse];apply pos
  have bi : Bin (A.reverse*B.reverse) := by
    rw [←reverse_mul_of_domain];intro i;rw [coeff_reverse];apply prod
  have m' := (leading pa la vs ⟨0,z⟩ (nz0 g) bb bi).1
  have h : mask (places A.reverse a)≠0 := by
    obtain ⟨i,hi⟩ := minor
    have v := (place pa.ne' _ _).mp hi
    have l := le_natDegree_of_ne_zero (v.trans_ne pa.ne')
    have hx : A.reverse.coeff (A.natDegree-i)=a := by
      rw [coeff_reverse,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self l,v]
    have key := (place pa.ne' _ _).mpr hx
    intro q;rw [←mask_support (places A.reverse a),q,support_zero] at key
    exact not_mem_empty _ key
  refine ⟨pa,la,mask_bits _,mask_bits _,h,?_,?_,?_,bb,g,by rwa [encode pa la vs]⟩
  · have l : A.reverse.natDegree ≤ (mask (places A.reverse 1)).natDegree := by
      apply le_natDegree_of_ne_zero
      rw [mask_at,if_pos ((place one_ne_zero _ _).mpr m'.coeff_natDegree)]
      exact one_ne_zero
    apply lt_of_lt_of_le _ l
    have j := (mono_of_bit (mask_bits _) h).coeff_natDegree
    rw [mask_at,ite_eq_left_iff] at j
    have y := (place pa.ne' _ _).mp (of_not_not (fun u => zero_ne_one (j u)))
    exact lt_of_le_of_ne (le_natDegree_of_ne_zero (y.trans_ne pa.ne'))
      (fun e => la.ne (y.symm.trans (by rw [e,m'.coeff_natDegree])))
  · rw [mask_at,if_pos ((place one_ne_zero _ _).mpr z)]
  rw [mask_at,if_neg (show 0∉places A.reverse a from fun e => la.ne (((place pa.ne' _ _).mp e).symm.trans z))]

theorem count_rev (pa : 0<a) (A : RP) : (places A.reverse a).card=(places A a).card := by
  have h : places A.reverse a=(places A a).image (revAt A.natDegree) := by
    ext i
    rw [place pa.ne',coeff_reverse,mem_image]
    constructor
    · intro z
      exact ⟨_,(place pa.ne' _ _).mpr z,revAt_invol⟩
    rintro ⟨j,hj,rfl⟩
    rw [revAt_invol]
    exact (place pa.ne' _ _).mp hj
  rw [h,card_image_of_injective _ (revAt A.natDegree).injective]

/-- No condition on the first and last occupied exponents of either factor. -/
theorem actual (pa : 0<a) (la : a<1)
    (vals : ∀ i, A.coeff i=0 ∨ A.coeff i=1 ∨ A.coeff i=a)
    (heavy : ∃ i, A.coeff i=1) (minor : (places A a).Nonempty)
    (nb : B≠0) (pos : ∀ i, 0≤B.coeff i)
    (prod : ∀ i, (A*B).coeff i=0 ∨ (A*B).coeff i=1)
    (degree : (minpoly ℚ a).natDegree=3) :
    a^3+a=1 ∧ 4≤(places A a).card := by
  have k := unshift pa la vals heavy minor nb pos prod
  have g := four_or_more k degree
  rw [mask_support,count_rev pa A] at g
  exact ⟨ratio k degree,g⟩
theorem no_three_light (pa : 0<a) (la : a<1)
    (vals : ∀ i, A.coeff i=0 ∨ A.coeff i=1 ∨ A.coeff i=a)
    (heavy : ∃ i, A.coeff i=1) (three : (A.support.filter (fun i => A.coeff i=a)).card=3)
    (nb : B≠0) (pos : ∀ i, 0≤B.coeff i) (degree : (minpoly ℚ a).natDegree=3) :
    ¬ ∀ i, (A*B).coeff i=0 ∨ (A*B).coeff i=1 := by
  intro prod
  change (places A a).card=3 at three
  have h := (actual pa la vals heavy (card_pos.mp (by omega)) nb pos prod degree).2
  omega
end G106
#check G106.no_three_light
#print axioms G106.no_three_light
#check G106.actual
#print axioms G106.actual
