import WeightRing
import ThreeWeights

noncomputable section
open Finset Polynomial Green28
namespace Green28R17

private def mass (T : Finset ℝ) (a : ℝ→ℤ) := ∑ x∈T,(a x:ℝ)*x
private def atom (x y : ℝ) : ℤ := if x=y then 1 else 0
private theorem mass_atom {T : Finset ℝ} {x : ℝ} (hx : x∈T) : mass T (atom x)=x := by
  classical
  simp [mass,atom,ite_mul,Finset.sum_ite_eq,hx]

private theorem equal_representations {T : Finset ℝ}
    (no : ¬∃ c : ℝ→ℤ,(∃ z∈T,c z≠0) ∧ mass T c=0)
    {a b : ℝ→ℤ} (eq : mass T a=mass T b) {z : ℝ} (hz : z∈T) : a z=b z := by
  by_contra ne
  apply no
  refine ⟨fun x=>a x-b x,⟨_,hz,sub_ne_zero.mpr ne⟩,?_⟩
  simp only [mass,Int.cast_sub,sub_mul,sum_sub_distrib]
  exact sub_eq_zero.mpr eq

private theorem real_counts {A B : Poly} {t : Nat} (H : Single A B t) {w : ℝ} (hw : w∈weightValues B) :
    ∃ N : ℝ→Nat,mass (weightValues B) (fun x=>(N x:ℤ))+A.coeff t*w=1 := by
  classical
  obtain ⟨i,fi,e⟩:=mem_image.mp hw
  let S:=fiber (units A) (fracs B) (t+i)
  let N:=fun x=>(S.filter (fun j=>B.coeff j=x)).card
  have maps : ∀ j∈S,B.coeff j∈weightValues B := fun j hj=>mem_image_of_mem _ (mem_fiber.mp hj).1
  have group : ∑ x∈weightValues B,(N x:ℝ)*x=∑ j∈S,B.coeff j := by
    refine Eq.trans (sum_congr rfl ?_) (sum_fiberwise_of_maps_to maps B.coeff)
    intro x _
    calc
      _=∑ _j∈S.filter (fun j=>B.coeff j=x),x := by simp [N]
      _=_ := sum_congr rfl (fun _ hj=>(mem_filter.mp hj).2.symm)
  refine ⟨N,?_⟩
  simp only [mass,Int.cast_natCast,group,←e]
  exact H.equation (mem_support_iff.mpr (mem_fracs.mp fi).1)

private def affineRing (u : ℝ) (p q : ℤ) (quadratic : u^2=(p:ℝ)+(q:ℝ)*u) : Subring ℝ where
  carrier:={x|∃ a b:ℤ,x=(a:ℝ)+(b:ℝ)*u}
  zero_mem':=⟨0,0,by simp⟩
  one_mem':=⟨1,0,by simp⟩
  add_mem':=by rintro x y ⟨a,b,rfl⟩ ⟨c,d,rfl⟩;exact ⟨a+c,b+d,by push_cast;ring⟩
  neg_mem':=by rintro x ⟨a,b,rfl⟩;exact ⟨-a,-b,by push_cast;ring⟩
  mul_mem':=by
    rintro x y ⟨a,b,rfl⟩ ⟨c,d,rfl⟩
    refine ⟨a*c+b*d*p,a*d+b*c+b*d*q,?_⟩
    push_cast
    calc
      _=(a:ℝ)*c+((a:ℝ)*d+(b:ℝ)*c)*u+(b:ℝ)*d*u^2 := by ring
      _=_ := by rw [quadratic];ring

/-- Distinct fractional values satisfy a nontrivial integral relation, with unbounded multiplicities. -/
theorem Single.dependent_weights {A B : Poly} {t : Nat} (H : Single A B t) :
    ∃ c : ℝ→ℤ,(∃ z∈weightValues B,c z≠0) ∧ (∑ x∈weightValues B,(c x:ℝ)*x)=0 := by
  classical
  let T:=weightValues B
  let u:=A.coeff t
  let v:=1-u
  change ∃ c : ℝ→ℤ,(∃ z∈T,c z≠0) ∧ mass T c=0
  by_contra no
  obtain ⟨i,fi,wi⟩:=H.compensating
  have ut : u∈T := mem_image.mpr ⟨i,fi,wi⟩
  have vt : v∈T := mem_image.mpr ⟨t,H.first_weight.1,H.first_weight.2.1⟩
  have uv : u+v=1 := by dsimp [v];ring
  obtain ⟨N,hN⟩:=real_counts H ut
  obtain ⟨M,hM⟩:=real_counts H vt
  change mass T (fun x=>(N x:ℤ))+u*u=1 at hN
  change mass T (fun x=>(M x:ℤ))+u*v=1 at hM
  let lhs:=fun x=>(N x:ℤ)+M x
  let rhs:=fun x=>atom u x+(atom v x+atom v x)
  have eq : mass T lhs=mass T rhs := by
    have um : u*u+u*v=u := by rw [←mul_add,uv,mul_one]
    have hu:=mass_atom ut;have hv:=mass_atom vt
    simp only [lhs,rhs,mass,Int.cast_add,Int.cast_natCast,add_mul,sum_add_distrib] at *
    linarith only [hN,hM,hu,hv,um,uv]
  let K : Finset ℝ:={u,v}
  have sub : K⊆T := by
    intro w hw;rcases mem_insert.mp hw with e|e
    · exact e ▸ ut
    · exact (mem_singleton.mp e) ▸ vt
  have nul {x : ℝ} (hx : x∈T) (out : x∉K) : N x=0 := by
    have r:=equal_representations no eq hx
    have xu : u≠x := by intro e;apply out;rw [←e];exact mem_insert_self _ _
    have xv : v≠x := by intro e;apply out;rw [←e];exact mem_insert_of_mem (mem_singleton_self _)
    simp only [lhs,rhs,atom,if_neg xu,if_neg xv] at r
    omega
  have small : (∑ x∈K,(N x:ℝ)*x)=∑ x∈T,(N x:ℝ)*x :=
    sum_subset sub (fun x hx out=>by rw [nul hx out,Nat.cast_zero,zero_mul])
  simp only [mass,Int.cast_natCast] at hN
  rw [←small] at hN
  obtain ⟨p,q,quad⟩ : ∃ p q : ℤ,u^2=(p:ℝ)+(q:ℝ)*u := by
    by_cases same : u=v
    · have single : K={u} := by simp [K,←same]
      rw [single,sum_singleton] at hN
      exact ⟨1,-(N u:ℤ),by push_cast;nlinarith only [hN]⟩
    change (∑ x∈({u,v}:Finset ℝ),(N x:ℝ)*x)+u*u=1 at hN
    rw [sum_insert (by simpa using same),sum_singleton] at hN
    exact ⟨1-(N v:ℤ),(N v:ℤ)-N u,by push_cast;dsimp [v] at hN ⊢;nlinarith only [hN]⟩
  obtain ⟨z,hz,zout⟩:=not_subset.mp (show ¬T⊆K by
    intro all;have le:=card_le_card all;have cap : K.card≤2 := card_le_two
    have big : 3≤T.card := H.at_least_three_values;omega)
  have zr : z∈affineRing u p q quad := by
    obtain ⟨j,_,e⟩:=mem_image.mp hz
    exact e ▸ H.cofactor_coeff_in_ring (affineRing u p q quad) ⟨0,1,by simp⟩ j
  obtain ⟨a,b,coords⟩:=zr
  let g:=fun x=>(a+b)*atom u x+a*atom v x
  have same : mass T (atom z)=mass T g := by
    rw [mass_atom hz]
    have hu:=mass_atom ut;have hv:=mass_atom vt
    unfold mass at hu hv ⊢
    simp only [g,Int.cast_add,Int.cast_mul,add_mul,mul_assoc,sum_add_distrib,←Finset.mul_sum]
    rw [hu,hv,coords]
    dsimp [v];ring
  have row:=equal_representations no same hz
  have nu : u≠z := by intro e;apply zout;rw [←e];exact mem_insert_self _ _
  have nv : v≠z := by intro e;apply zout;rw [←e];exact mem_insert_of_mem (mem_singleton_self _)
  simp [g,atom,nu,nv] at row

end Green28R17
