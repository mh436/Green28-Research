import ThirdPartner
import OriginalEnds

noncomputable section
open Finset Polynomial Green28 Green28R17
namespace Green28R18

/-- Extremal third-weight columns force one translation in each direction. -/
theorem partner_span {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3) :
    ∃ a b i j, FirstUnit A a ∧ FirstUnit A.reverse b ∧ i∈units A ∧ j∈units A ∧ i<t ∧ t<j ∧
      A.natDegree+a+b+2+max (t-i) (j-t)≤B.natDegree := by
  classical
  obtain ⟨w,alpha,wt,_⟩:=alphabet_of_three P three
  let S:=(fracs B).filter (fun n=>B.coeff n=w)
  obtain ⟨n,fn,en⟩:=mem_image.mp wt
  have ne : S.Nonempty:=⟨n,mem_filter.mpr ⟨fn,en⟩⟩
  let lo:=S.min' ne
  let hi:=S.max' ne
  have lo_mem : lo∈S:=min'_mem _ _
  have hi_mem : hi∈S:=max'_mem _ _
  obtain ⟨fl,el⟩:=mem_filter.mp lo_mem
  obtain ⟨fh,eh⟩:=mem_filter.mp hi_mem
  obtain ⟨m,fm,ml,em⟩:=third_weight_partner P three fl (el ▸ alpha.wu) (el ▸ alpha.wv)
  obtain ⟨k,fk,kh,ek⟩:=third_weight_partner P three fh (eh ▸ alpha.wu) (eh ▸ alpha.wv)
  obtain ⟨mf,i,iu,ie⟩:=mem_fiber.mp fm
  obtain ⟨kf,j,ju,je⟩:=mem_fiber.mp fk
  have ms : m∈S:=mem_filter.mpr ⟨mf,em.trans el⟩
  have ks : k∈S:=mem_filter.mpr ⟨kf,ek.trans eh⟩
  have mlo : lo≤m:=min'_le _ _ ms
  have mhi : m≤hi:=le_max' _ _ ms
  have klo : lo≤k:=min'_le _ _ ks
  have khi : k≤hi:=le_max' _ _ ks
  obtain ⟨a,left⟩:=first_unit_exists P
  obtain ⟨b,right⟩:=first_unit_exists P.reflected
  obtain ⟨v,hv,vp,vt⟩:=first_inner_unit P three
  obtain ⟨y,hy,yp,yt⟩:=first_inner_unit P.reflected (by rwa [reverse_values])
  have al:=left.least _ hv vp.ne'
  have bl:=right.least _ hy yp.ne'
  have h1 : a≤t:=by omega
  have h2 : b≤A.natDegree-t:=by omega
  obtain ⟨ul,ur,_,_⟩:=span_count P left right h1 h2
  have low:=two_sided_band P left.least right.least h1 h2 fl (el ▸ alpha.wv)
  have high:=two_sided_band P left.least right.least h1 h2 fh (eh ▸ alpha.wv)
  have nl : lo≠t+a := fun e=>alpha.wu (el.symm.trans (e ▸ ul))
  have nh : hi≠B.natDegree-((A.natDegree-t)+b) := fun e=>alpha.wu (eh.symm.trans (e ▸ ur))
  have bounds:=P.ends
  exact ⟨a,b,i,j,left,right,iu,ju,by omega,by omega,by omega⟩

/-- All three strict values of a three-value cofactor occur at least twice. -/
theorem three_values_repeat {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3)
    {w : ℝ} (wt : w∈weightValues B) : ∃ n m : ℕ,n<m ∧ B.coeff n=w ∧ B.coeff m=w := by
  obtain ⟨a,b,_,_,span,j,order,el,er⟩:=three_value_span P three
  by_cases same : w=A.coeff t
  · exact ⟨_,j,order,el.trans same.symm,er.trans same.symm⟩
  by_cases v : w=1-A.coeff t
  · have rev:=P.reflected.first_weight.2.1
    have ends:=P.ends
    rw [coeff_reverse,revAt_le (show A.natDegree-t≤B.natDegree by omega),
      coeff_reverse,revAt_le (show A.natDegree-t≤A.natDegree by omega),
      show A.natDegree-(A.natDegree-t)=t by omega] at rev
    exact ⟨t,_,by omega,P.first_weight.2.1.trans v.symm,rev.trans v.symm⟩
  obtain ⟨n,h,e⟩:=mem_image.mp wt
  obtain ⟨m,_,diff,wm⟩:=third_weight_partner P three h (e ▸ same) (e ▸ v)
  rcases lt_or_gt_of_ne diff with lt|gt
  · exact ⟨m,n,lt,wm.trans e,e⟩
  · exact ⟨n,m,gt,e,wm.trans e⟩
end Green28R18
