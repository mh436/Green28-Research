import SingleFive
import SparseNormalize

noncomputable section
open Finset Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R16
namespace Green28R17

private theorem shifted_set (P : Poly) (b : Nat) (qual : ℝ → Prop) (zero : ¬qual 0)
    (T : Poly → Finset Nat) (mem : ∀ Q i, i∈T Q ↔ qual (Q.coeff i)) :
    T (X^b*P)=(T P).image (b+·) := by
  classical
  ext j
  rw [mem,mem_image,coeff_X_pow_mul']
  by_cases h : b≤j
  · rw [if_pos h]
    constructor
    · intro q;exact ⟨j-b,(mem _ _).mpr q,by omega⟩
    · rintro ⟨i,hi,e⟩;rw [show j-b=i by omega];exact (mem _ _).mp hi
  · rw [if_neg h]
    constructor
    · exact fun v=>(zero v).elim
    · rintro ⟨i,_,e⟩;omega

theorem fracs_shift (P : Poly) (b : Nat) : fracs (X^b*P)=(fracs P).image (b+·) :=
  shifted_set P b (fun x=>x≠0 ∧ x≠1) (fun h=>h.1 rfl) fracs (fun _ _=>mem_fracs)

theorem units_shift (P : Poly) (b : Nat) : units (X^b*P)=(units P).image (b+·) :=
  shifted_set P b (fun x=>x=1) zero_ne_one units (fun _ _=>mem_units)

theorem split_lowest {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) :
    ∃ a b U V, X^a*U=A ∧ X^b*V=B ∧ Normalized U V := by
  let a:=A.natTrailingDegree
  let b:=B.natTrailingDegree
  let U:=down A a
  let V:=down B b
  have su : X^a*U=A := strip_trailing A
  have sv : X^b*V=B := strip_trailing B
  have prod : X^(a+b)*(U*V)=A*B := by rw [←su,←sv,pow_add];ac_rfl
  have buv : Binary (U*V) := by
    intro i
    have z:=bits (a+b+i)
    rwa [←prod,coeff_X_pow_mul',if_pos (by omega),show a+b+i-(a+b)=i by omega] at z
  have mu : U.Monic := (suffix_degree_monic A ma a A.natTrailingDegree_le_natDegree).2
  have mv : V.Monic := (suffix_degree_monic B mb b B.natTrailingDegree_le_natDegree).2
  have hu : Nonneg U := fun i=>(coeff_down A a i).symm ▸ ha _
  have hv : Nonneg V := fun i=>(coeff_down B b i).symm ▸ hb _
  have u0 : U.coeff 0≠0 := by simpa only [U,a,coeff_down,Nat.zero_add] using coeff_natTrailingDegree_ne_zero.mpr ma.ne_zero
  have v0 : V.coeff 0≠0 := by simpa only [V,b,coeff_down,Nat.zero_add] using coeff_natTrailingDegree_ne_zero.mpr mb.ne_zero
  have z:=buv 0
  rw [mul_coeff_zero] at z
  have swap : Binary (V*U) := by rwa [mul_comm]
  have one:=one_pair (hu 0) (hv 0) (coeff_bound U V mv hu hv buv 0)
    (coeff_bound V U mu hv hu swap 0) (z.resolve_left (mul_ne_zero u0 v0))
  exact ⟨a,b,U,V,su,sv,mu,mv,hu,hv,buv,one.1,one.2⟩

/-- Bounds and unequal weights for an actual product. Initial zero coefficients are allowed. -/
theorem single_fraction_constraints {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (one : (fracs A).card=1) :
    5≤(fracs B).card ∧
    (∃ i∈fracs B,∃ j∈fracs B,B.coeff i≠B.coeff j) ∧
    (A*B).support.card<2*(units A).card*(fracs B).card := by
  classical
  obtain ⟨a,b,U,V,su,sv,H⟩:=split_lowest ma mb ha hb bits
  have inj (c : Nat) : Function.Injective (c+·) := fun _ _ eq=>Nat.add_left_cancel eq
  have prod : X^(a+b)*(U*V)=A*B := by rw [←su,←sv,pow_add];ac_rfl
  have face : (fracs U).card=1 := by rwa [←su,fracs_shift,card_image_of_injective _ (inj a)] at one
  obtain ⟨t,ht⟩:=card_eq_one.mp face
  have S : Single U V t := ⟨H,ht⟩
  have ⟨w,wt,_⟩:=S.first_weight
  obtain ⟨j,jf,neq⟩:=S.unequal_weights
  have val (i : Nat) : B.coeff (b+i)=V.coeff i := by
    rw [←sv,coeff_X_pow_mul',if_pos (by omega),show b+i-b=i by omega]
  have member (i : Nat) (hi : i∈fracs V) : b+i∈fracs B := by
    rw [←sv,fracs_shift];exact mem_image.mpr ⟨_,hi,rfl⟩
  refine ⟨?_,⟨_,member j jf,_,member t w,?_⟩,?_⟩
  · rw [←sv,fracs_shift,card_image_of_injective _ (inj b)];exact S.at_least_five
  · rw [val,val,wt];exact neq
  · rw [←prod,card_support_shift,←su,units_shift,card_image_of_injective _ (inj a),
        ←sv,fracs_shift,card_image_of_injective _ (inj b)]
    exact S.support_upper
end Green28R17
