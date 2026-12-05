import TwoWeights

noncomputable section
open Finset Polynomial Green28 Green28R13.Examples
namespace Green28R17

abbrev ZPoly := Polynomial ℤ
def intMask (S : Finset Nat) : ZPoly := ∑ i∈S,X^i
def asReal (P : ZPoly) : Poly := P.map (Int.castRingHom ℝ)
def atWeight (B : Poly) (w : ℝ) : Finset Nat := (fracs B).filter (fun j=>B.coeff j=w)

theorem mask_coeff (S : Finset Nat) (i : Nat) :
    (intMask S).coeff i=if i∈S then 1 else 0 := by
  classical
  simp [intMask,finset_sum_coeff,coeff_X_pow]

private theorem as_coeff (P : ZPoly) (i : Nat) : (asReal P).coeff i=(P.coeff i:ℝ) := by
  simp [asReal,coeff_map]

private theorem as_mask (S : Finset Nat) : asReal (intMask S)=ofSet S := by
  ext i;rw [as_coeff,mask_coeff,ofSet_coeff];split_ifs <;> norm_num

private theorem as_support (F : Poly) (bits : Binary F) : F=asReal (intMask F.support) := by
  ext i;rw [as_mask,ofSet_coeff];rcases bits i with zero|one
  · simp [mem_support_iff,zero]
  · simp [mem_support_iff,one]

private theorem cofactor_mask (B : Poly) (u v : ℝ) (ne : u≠v) (pair : weightValues B={u,v}) :
    B=asReal (intMask (units B))+C u*asReal (intMask (atWeight B u))+C v*asReal (intMask (atWeight B v)) := by
  ext i
  simp only [as_mask,coeff_add,coeff_C_mul,ofSet_coeff,atWeight,mem_filter,mem_units]
  rcases em (i∈fracs B) with f|f
  · have z:=(mem_fracs.mp f).2
    have w : B.coeff i∈weightValues B := mem_image_of_mem _ f
    rw [pair,mem_insert,mem_singleton] at w
    rcases w with e|e <;> simp [f,z,e,ne,Ne.symm ne] at * <;> assumption
  · by_cases unit : B.coeff i=1
    · simp [unit,f]
    · have z : B.coeff i=0 := by by_contra nz;exact f (mem_fracs.mpr ⟨nz,unit⟩)
      simp [z,f]

/-- The two integral expansions agree exactly for the golden weight. -/
theorem golden_expansion {u v : ℝ} (total : u+v=1) (gold : u^2+u=1)
    (P Q R S Z : Poly) :
    (P+C u*Z)*(Q+C u*R+C v*S)=
      C u*(P*(Q+R)+Z*(Q+S))+C v*(P*(Q+S)+Z*(R-S)) := by
  have both : (C u+C v:Poly)=1 := by rw [←map_add,total,map_one]
  have square : (C u:Poly)^2=C v := by rw [←map_pow,show u^2=v by linarith only [total,gold]]
  have mix : (C u:Poly)*C v=C u-C v := by
    rw [←map_mul,←map_sub,show u*v=u-v by rw [show v=1-u by linarith only [total]];nlinarith only [gold]]
  calc
    _=P*Q+C u*(P*R+Z*Q)+C v*(P*S)+(C u)^2*(Z*R)+(C u*C v)*(Z*S) := by ring
    _=(C u+C v)*(P*Q)+C u*(P*R+Z*Q)+C v*(P*S)+C v*(Z*R)+(C u-C v)*(Z*S) := by rw [both,one_mul,square,mix]
    _=_ := by ring

private theorem recover {u v : ℝ} (total : u+v=1)
    (indep : ∀ a b : ℤ,(a:ℝ)*u+(b:ℝ)*v=0 → a=0 ∧ b=0) (L R F : ZPoly)
    (e : C u*asReal L+C v*asReal R=asReal F) : L=F ∧ R=F := by
  have each (i : Nat) : L.coeff i=F.coeff i ∧ R.coeff i=F.coeff i := by
    have val:=congrArg (fun P : Poly=>P.coeff i) e
    simp only [coeff_add,coeff_C_mul,as_coeff] at val
    have mass : (F.coeff i:ℝ)*u+(F.coeff i:ℝ)*v=F.coeff i := by rw [←mul_add,total,mul_one]
    have eq : ((L.coeff i-F.coeff i:ℤ):ℝ)*u+((R.coeff i-F.coeff i:ℤ):ℝ)*v=0 := by
      push_cast;nlinarith only [val,mass]
    obtain ⟨a,b⟩:=indep _ _ eq
    exact ⟨sub_eq_zero.mp a,sub_eq_zero.mp b⟩
  exact ⟨Polynomial.ext (fun i=>(each i).1),Polynomial.ext (fun i=>(each i).2)⟩

/-- An actual two-value product yields two equalities of integer-coefficient polynomials. -/
theorem Single.integer_masks {A B : Poly} {t : Nat} (H : Single A B t)
    (card : (weightValues B).card=2) :
    let P:=intMask (units A)
    let Q:=intMask (units B)
    let R:=intMask (atWeight B (A.coeff t))
    let S:=intMask (atWeight B (1-A.coeff t))
    let F:=intMask (A*B).support
    P*(Q+R)+X^t*(Q+S)=F ∧ P*(Q+S)+X^t*(R-S)=F := by
  classical
  let u:=A.coeff t
  let v:=1-u
  let P:=intMask (units A);let Q:=intMask (units B)
  let R:=intMask (atWeight B u);let S:=intMask (atWeight B v)
  let F:=intMask (A*B).support
  have total : u+v=1 := by dsimp [v];ring
  have ne : u≠v := by intro e;apply H.two_values_not_half card;change u=1/2;linarith only [e,total]
  obtain ⟨ft,wf,_⟩:=H.first_weight
  obtain ⟨p,fp,wp⟩:=H.compensating
  have ut : u∈weightValues B := mem_image.mpr ⟨p,fp,wp⟩
  have vt : v∈weightValues B := mem_image.mpr ⟨t,ft,wf⟩
  have sub : ({u,v}:Finset ℝ)⊆weightValues B := by
    intro z hz;rcases mem_insert.mp hz with h|h
    · exact h ▸ ut
    · exact (mem_singleton.mp h) ▸ vt
  have pair : weightValues B={u,v} := (eq_of_subset_of_card_le sub (by rw [card];simp [ne])).symm
  have a : A=asReal P+C u*X^t := by rw [H.decomposition,as_mask,C_mul_X_pow_eq_monomial]
  have b : B=asReal Q+C u*asReal R+C v*asReal S := cofactor_mask B u v ne pair
  have exp:=golden_expansion total (H.golden_if_two card) (asReal P) (asReal Q) (asReal R) (asReal S) (X^t)
  apply recover total (H.two_independent H.positive pair)
  change C u*asReal (P*(Q+R)+X^t*(Q+S))+C v*asReal (P*(Q+S)+X^t*(R-S))=asReal F
  rw [←as_support (A*B) H.bits]
  conv_rhs=>rw [a,b]
  simpa only [asReal,Polynomial.map_add,Polynomial.map_sub,Polynomial.map_mul,Polynomial.map_pow,Polynomial.map_X] using exp.symm
end Green28R17
