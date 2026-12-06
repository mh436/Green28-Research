import Coordinates19

noncomputable section
open Finset
namespace Green28R20

/-- Strict arithmetic-geometric inequality in the normalization where the product is at least one. -/
theorem sum_defect_of_product {ι : Type*} (s : Finset ι) : ∀ f : ι→ℝ,
    (∀ i∈s,0<f i) → 1≤∏i∈s,f i →
    0≤∑i∈s,(f i-1) ∧ ((∑i∈s,(f i-1))=0 → ∀i∈s,f i=1) := by
  classical
  induction' s using Finset.strongInductionOn with s ih
  · intro f positive product
    by_cases low : ∃a∈s,f a<1
    · obtain ⟨a,ma,la⟩:=low
      have high : ∃b∈s,1<f b := by
        by_contra! ub
        have rem:=prod_induction (s:=s.erase a) f (fun x:ℝ=>0≤x ∧ x≤1)
          (fun x y hx hy=>⟨mul_nonneg hx.1 hy.1,by
            calc x*y ≤ x*1:=mul_le_mul_of_nonneg_left hy.2 hx.1
                 _ ≤ 1:=by simpa using hx.2⟩)
          ⟨zero_le_one,le_rfl⟩ (fun i m=>⟨(positive _ (mem_of_mem_erase m)).le,ub _ (mem_of_mem_erase m)⟩)
        have le:=mul_le_mul_of_nonneg_left rem.2 (positive _ ma).le
        rw [←mul_prod_erase _ _ ma] at product
        linarith
      obtain ⟨b,mb,hb⟩:=high
      have ab : a≠b:=by rintro rfl;linarith
      let q:= (s.erase a).erase b
      let f' (i : ι) := if i=b then f a*f b else f i
      have bmem : b∈s.erase a:=mem_erase.mpr ⟨ab.symm,mb⟩
      have pos' (i) (mi : i∈s.erase a) : 0<f' i := by
        dsimp [f'];split_ifs
        · exact mul_pos (positive _ ma) (positive _ mb)
        · exact positive i (mem_of_mem_erase mi)
      have same (i) (mi : i∈q) : f' i=f i:=if_neg (ne_of_mem_erase mi)
      have prodq : (∏i∈q,f' i)=∏i∈q,f i:=prod_congr rfl same
      have eqp : (∏i∈s.erase a,f' i)=∏i∈s,f i:=by
        rw [←mul_prod_erase _ _ bmem,←mul_prod_erase _ _ ma,←mul_prod_erase _ _ bmem]
        change f' b*(∏i∈q,f' i)=f a*(f b*∏i∈q,f i)
        rw [prodq,show f' b=f a*f b by simp [f'],mul_assoc]
      obtain ⟨nn,_⟩:=ih (s.erase a) (erase_ssubset ma) f' pos' (by rwa [eqp])
      have sumq : (∑i∈q,(f' i-1))=∑i∈q,(f i-1):=sum_congr rfl (fun i m=>by rw [same i m])
      have sums : (∑i∈s,(f i-1))=(f a-1)+(f b-1)+(∑i∈q,(f i-1)):=by
        rw [←add_sum_erase _ _ ma,←add_sum_erase _ _ bmem,add_assoc]
      have sums' : (∑i∈s.erase a,(f' i-1))=(f a*f b-1)+(∑i∈q,(f i-1)):=by
        rw [←add_sum_erase _ _ bmem]
        change (f' b-1)+(∑i∈q,(f' i-1))=_
        rw [sumq,show f' b=f a*f b by simp [f']]
      rw [sums'] at nn
      rw [sums]
      have strict:=mul_pos (sub_pos.mpr la) (sub_pos.mpr hb)
      have pos : 0<(f a-1)+(f b-1)+(∑i∈q,(f i-1)):=by nlinarith only [strict,nn]
      exact ⟨pos.le,fun eq=>(pos.ne' eq).elim⟩
    · push_neg at low
      have h (i) (m : i∈s) : 0≤f i-1:=sub_nonneg.mpr (low i m)
      exact ⟨sum_nonneg h,fun eq i m =>sub_eq_zero.mp ((sum_eq_zero_iff_of_nonneg h).mp eq i m)⟩

/-- A finite real-embedding norm test. The explicit product premise is the one supplied
by a nonzero integral norm in a totally real number field. -/
theorem real_embedding_norm_test {ι σ K : Type*} [Fintype σ] [Field K] (v : σ)
    (φ : σ→K→+*ℝ) (s : Finset ι) (g : ι→K)
    (norm : ∀i∈s,1≤∏j,(2*φ j (g i)-1)^2) (zero : (∑i∈s,(g i*(g i-1)))=0) :
    ∀i∈s,g i=0 ∨ g i=1 := by
  classical
  let f (i : ι) (j : σ) := (2*φ j (g i)-1)^2
  let c (i : ι) := ∑j,(f i j-1)
  have pos {i} (mi : i∈s) j (_ : j∈(univ : Finset σ)) : 0<f i j:=by
    have nn : 0≤f i j:=sq_nonneg _
    by_contra! non
    have z : f i j=0:=le_antisymm non nn
    have bad:=prod_eq_zero (mem_univ j) z
    have good:=norm i mi
    change 1≤∏j,f i j at good
    linarith only [bad,good]
  have law {i} (mi : i∈s) := sum_defect_of_product univ (f i) (pos mi) (norm i mi)
  have col (j : σ) : (∑i∈s,(f i j-1))=0 := by
    have q:=congrArg (φ j) zero
    simp only [map_sum,map_mul,map_sub,map_one,map_zero] at q
    calc
      _=∑i∈s,(4*(φ j (g i)*(φ j (g i)-1))) := by apply sum_congr rfl;intro i _;dsimp [f];ring
      _=0:=by rw [←mul_sum,q,mul_zero]
  have all : (∑i∈s,c i)=0 := by
    dsimp only [c]
    rw [sum_comm]
    exact sum_eq_zero (fun j _=>col j)
  have each:=(sum_eq_zero_iff_of_nonneg (fun i (m : i∈s)=>(law m).1)).mp all
  intro i m
  have row:=(law m).2 (each i m) v (mem_univ _)
  change (2*φ v (g i)-1)^2=1 at row
  have poly : φ v (g i)*(φ v (g i)-1)=0:=by nlinarith only [row]
  rcases mul_eq_zero.mp poly with z|o
  · exact Or.inl ((φ v).injective (by simpa using z : φ v (g i)=φ v 0))
  · exact Or.inr ((φ v).injective (by simpa using sub_eq_zero.mp o : φ v (g i)=φ v 1))

end Green28R20
