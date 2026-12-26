import Carried109
noncomputable section
open Polynomial Finset G103.Poly G103.Label G104 G105 G106Audit G108
namespace G109

/-- All pairs of partner labels in I can meet in some light sum.
    Different pairs are allowed to use different sums. -/
def Cluster (L T : Finset ℤ) (g : ℤ → ℝ) (z a c : ℝ) : Prop :=
  ∃ I : Finset ℤ, I ⊆ T ∧ 4≤I.card ∧
    (∀ x∈I, ∀ y∈I, ∃ u∈L, ∃ v∈L, x+u=y+v) ∧
    3*c<2*(z*a)*(∑ x ∈ I, g x)

variable {H L T : Finset ℤ} {a z c : ℝ} {B : RP} {W : ZP} {l b : ℤ} {g : ℤ → ℝ}
theorem cluster {s t n : ℕ} (f : Input a (indic l H) (indic l L) B) (ha : G103.Root a)
    (lo : ∀ x∈L, l≤x) (hc : 0<c)
    (r : ∀ i : ℕ, B.coeff i=z/c * zeroOutside T g (b+i))
    (h : Compatible (indic l H) (indic l L) W s t)
    (big : 3*(1+a^2)<2*((liftR W*B).coeff n)) : Cluster L T g z a c := by
  let J := fibre W B n
  let φ := fun i : ℕ => b+((n-i:ℕ):ℤ)
  have entry (i : ℕ) (hi : i∈J) : i∈W.support ∧ i≤n ∧ φ i∈T := by
    obtain ⟨f1,bi⟩ := mem_filter.mp hi
    obtain ⟨ne,le⟩ := (cell n i).mp f1
    refine ⟨mem_support_iff.mpr ne,le,?_⟩
    by_contra neg
    apply bi
    rw [r]
    change z/c * zeroOutside T g (φ i) = 0
    simp only [zeroOutside,if_neg neg,mul_zero]
  have inj : Set.InjOn φ J := by
    intro i hi j hj eq
    have ii := (entry i hi).2.1
    have jj := (entry j hj).2.1
    dsimp only [φ] at eq
    omega
  refine ⟨J.image φ,?_,?_,?_,?_⟩
  · intro x hx
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
    exact (entry i hi).2.2
  · rw [card_image_of_injOn inj]
    exact four f ha h big
  · intro x hx y hy
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
    obtain ⟨j,hj,rfl⟩ := mem_image.mp hy
    obtain ⟨pi,ii,_⟩ := entry i hi
    obtain ⟨pj,jj,_⟩ := entry j hj
    obtain ⟨u,hu,v,hv,e⟩ := distance h f.dv.le pi pj
    rw [indic,mask_support] at hu hv
    refine ⟨_,(at_label lo u).mp hu,_,(at_label lo v).mp hv,?_⟩
    dsimp only [φ]
    omega
  have eq : (liftR W*B).coeff n = z/c * ∑ i ∈ J.image φ, g i := by
    rw [G103.Poly.conv h.bits,←sum_subset (show J ⊆ cells W n from filter_subset _ _)
      (f:=fun i => B.coeff (n-i)) (by
        intro i hi hn
        by_contra non
        exact hn (mem_filter.mpr ⟨hi,non⟩)),sum_image inj,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i hi
    rw [r]
    change z/c * zeroOutside T g (φ i) = _
    simp only [zeroOutside,if_pos (entry i hi).2.2]
  have g1 : a*(1+a^2)=1 := by linarith only [ha.cubic]
  have e := mul_lt_mul_of_pos_left big (mul_pos hc f.pos)
  rw [eq,show c*a*(3*(1+a^2))=3*c by rw [show c*a*(3*(1+a^2))=3*c*(a*(1+a^2)) by ring,g1,mul_one]] at e
  convert e using 1
  rw [show c*a*(2*(z/c*(∑ i ∈ J.image φ,g i)))=2*((c*(z/c))*a)*(∑ i ∈ J.image φ,g i) by ring,
      mul_comm c (z/c),div_mul_cancel₀ z hc.ne']
end G109
#check G109.cluster
#print axioms G109.cluster
