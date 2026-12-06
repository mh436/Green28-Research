import EndBands

noncomputable section
open Finset Polynomial Green28 Green28R03 Green28R04 Green28R17
namespace Green28R18

structure FirstUnit (P : Poly) (a : ℕ) : Prop where
  member : a∈units P
  positive : 0<a
  least : ∀ i∈units P, i≠0 → a≤i

theorem first_unit_exists {A B : Poly} {t} (P : Single A B t) : ∃ a,FirstUnit A a := by
  classical
  let S:=(units A).erase 0
  have m : A.natDegree∈S:=mem_erase.mpr ⟨by have :=P.ends;omega,mem_units.mpr P.ma.coeff_natDegree⟩
  let a:=S.min' ⟨_,m⟩
  have ma : a∈S:=min'_mem _ _
  obtain ⟨nz,unit⟩:=mem_erase.mp ma
  exact ⟨a,unit,Nat.pos_of_ne_zero nz,fun i hi zi=>min'_le _ i (mem_erase.mpr ⟨zi,hi⟩)⟩

/-- Distinct values other than u and 1-u each need a site strictly between two copies of u. -/
theorem span_count {A B : Poly} {t a b : ℕ} (P : Single A B t)
    (left : FirstUnit A a) (right : FirstUnit A.reverse b) (at' : a≤t) (bd : b≤A.natDegree-t) :
    let L:=t+a
    let R:=B.natDegree-((A.natDegree-t)+b)
    B.coeff L=A.coeff t ∧ B.coeff R=A.coeff t ∧ L<R ∧
      A.natDegree+a+b+(weightValues B).card≤B.natDegree+1 := by
  classical
  let L:=t+a
  let R:=B.natDegree-((A.natDegree-t)+b)
  let u:=A.coeff t
  let v:=1-u
  let T:=weightValues B
  change B.coeff L=u ∧ B.coeff R=u ∧ L<R ∧ A.natDegree+a+b+T.card≤B.natDegree+1
  have span:=degree_span P left.least right.least at' bd
  have ends:=P.ends
  have lr : L≤R := by dsimp [L,R];omega
  have el : B.coeff L=u := by simpa only [L,Nat.add_comm] using
    (P.least_unit_contact left.member left.positive.ne' left.least).2
  have er':= (P.reflected.least_unit_contact right.member right.positive.ne' right.least).2
  have rc : (revAt A.natDegree) (A.natDegree-t)=t := by rw [revAt_le (by omega)];omega
  rw [coeff_reverse,coeff_reverse,rc,revAt_le (show b+(A.natDegree-t)≤B.natDegree by omega)] at er'
  have er : B.coeff R=u := by simpa only [R,Nat.add_comm b (A.natDegree-t)] using er'
  have uv : u≠v := by
    intro eq
    apply fractional_irrational P (1/2)
    norm_num
    change u=1-u at eq
    change u=1/2
    linarith only [eq]
  have ut : u∈T := mem_image.mpr ⟨L,mem_fracs.mpr ⟨el ▸ P.fraction.1,el ▸ P.fraction.2⟩,el⟩
  have vt : v∈T.erase u := mem_erase.mpr ⟨uv.symm,mem_image.mpr ⟨t,P.first_weight.1,P.first_weight.2.1⟩⟩
  let mid:=(T.erase u).erase v
  have count : mid.card=T.card-1-1 := by dsimp [mid];rw [card_erase_of_mem vt,card_erase_of_mem ut]
  have inside {x} (hx : x∈mid) : ∃ j,L<j ∧ j<R ∧ B.coeff j=x := by
    obtain ⟨nv,rest⟩:=mem_erase.mp hx
    obtain ⟨nu,member⟩:=mem_erase.mp rest
    obtain ⟨j,fj,e⟩:=mem_image.mp member
    have bound:=two_sided_band P left.least right.least at' bd fj (fun same=>nv (e.symm.trans same))
    have nl : j≠L := fun jL=>nu (e.symm.trans (jL ▸ el))
    have nr : j≠R := fun jR=>nu (e.symm.trans (jR ▸ er))
    refine ⟨j,lt_of_le_of_ne bound.1 nl.symm,?_,e⟩
    dsimp [R] at nr ⊢
    omega
  have q : 3≤T.card:=P.at_least_three_values
  have non : mid.Nonempty:=card_pos.mp (by omega)
  obtain ⟨x,hx⟩:=non
  obtain ⟨j,jl,jr,_⟩:=inside hx
  have sub : mid⊆(range (R-L-1)).image (fun n=>B.coeff (L+1+n)) := by
    intro z hz;obtain ⟨k,lk,kr,eq⟩:=inside hz
    exact mem_image.mpr ⟨k-(L+1),mem_range.mpr (by omega),by rwa [show L+1+(k-(L+1))=k by omega]⟩
  have limit:=le_trans (card_le_card sub) card_image_le
  rw [card_range] at limit
  refine ⟨el,er,by omega,?_⟩
  dsimp [L,R] at limit
  omega

/-- The hypotheses on neighboring units follow automatically for a three-value cofactor. -/
theorem three_value_span {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3) :
    ∃ a b, FirstUnit A a ∧ FirstUnit A.reverse b ∧ A.natDegree+a+b+2≤B.natDegree ∧
      ∃ j, t+a<j ∧ B.coeff (t+a)=A.coeff t ∧ B.coeff j=A.coeff t := by
  obtain ⟨a,l⟩:=first_unit_exists P
  obtain ⟨b,r⟩:=first_unit_exists P.reflected
  obtain ⟨i,hi,ip,it⟩:=first_inner_unit P three
  obtain ⟨k,hk,kp,kt⟩:=first_inner_unit P.reflected (by rwa [reverse_values])
  have al:=l.least _ hi ip.ne'
  have bl:=r.least _ hk kp.ne'
  obtain ⟨left,right,order,span⟩:=span_count P l r (by omega) (by omega)
  exact ⟨a,b,l,r,by omega,_,order,left,right⟩
end Green28R18
