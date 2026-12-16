import Cancel36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

def RationalPoly (F : Poly) : Prop := ∀ i, ∃ q : ℚ, F.coeff i=(q:ℝ)

variable {g P S U V A B : Poly} {p t h d k : ℕ} {φ : Form}

theorem ratQuotient (hr : RationalPoly g) (one : g.coeff 0=1)
    (rat : RationalPoly (g*P)) : RationalPoly P := by
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    obtain ⟨x,hx⟩ := rat i
    have lower : ∃ y : ℚ, ((g-1)*P).coeff i=(y:ℝ) := by
      rw [coeff_mul]
      have term (r : ℕ × ℕ) (hr0 : r∈antidiagonal i) :
          ∃ z : ℚ, ((g-1).coeff r.1)*P.coeff r.2=(z:ℝ) := by
        by_cases e : r.1=0
        · exact ⟨0,by rw [e,coeff_sub,one,coeff_one_zero,sub_self,zero_mul,Rat.cast_zero]⟩
        have eq := mem_antidiagonal.mp hr0
        obtain ⟨u,f⟩ := hr r.1
        obtain ⟨v,l⟩ := ih r.2 (by omega)
        exact ⟨u*v,by rw [coeff_sub,f,l,coeff_one,if_neg e,sub_zero,Rat.cast_mul]⟩
      choose! z hz using term
      exact ⟨∑ r ∈ antidiagonal i, z r,by rw [Rat.cast_sum]; exact sum_congr rfl hz⟩
    obtain ⟨y,hy⟩ := lower
    rw [sub_mul,one_mul,coeff_sub,hx] at hy
    exact ⟨x-y,by rw [Rat.cast_sub]; linarith only [hy]⟩

theorem lowStrip (L : Ends A U V p t) :
    ∃ g : Poly, V=X^p*g ∧ g.coeff 0=1 ∧ g≠0 ∧ RationalPoly g ∧
      g.leadingCoeff=V.leadingCoeff := by
  obtain ⟨g,vg⟩ := X_pow_dvd_iff.mpr L.early
  have c (i : ℕ) : g.coeff i=V.coeff (p+i) := by rw [vg,shift_read]
  refine ⟨g,vg,by rw [c,add_zero,L.vp],?_,?_,?_⟩
  · intro e; apply L.nz; rw [vg,e,mul_zero]
  · intro i
    obtain ⟨_,y,_,v,_⟩ := L.split (p+i)
    exact ⟨y,(c i).trans v⟩
  rw [vg,leadingCoeff_mul,leadingCoeff_X_pow,one_mul]

theorem highStrip (H : Normalized A B) (L : Ends A U V p t)
    (top : Top (A.coeff p) h φ) (eq : B.natDegree=h*(p+t)+d) :
    ∃ S : Poly, track B (A.coeff p) h φ h=Z p^h*S ∧ S.coeff 0=1 ∧ S≠0 ∧
      RationalPoly S ∧ S.natDegree=d ∧ S.leadingCoeff=V.leadingCoeff^h := by
  obtain ⟨S,e,one,rat⟩ := stripZ H L top (k:=h) le_rfl
  have ns : S≠0 := by intro z; rw [z,coeff_zero] at one; exact zero_ne_one one
  have r := rays H L top (k:=h) le_rfl
  have deg := r.endEq
  have lc := r.high
  rw [e,Z,natDegree_mul (pow_ne_zero h (neg_ne_zero.mpr (pow_ne_zero p X_ne_zero))) ns,
    natDegree_pow,natDegree_neg,natDegree_X_pow] at deg
  rw [mul_add] at eq
  refine ⟨S,e,one,ns,rat,by omega,?_⟩
  rw [e,leadingCoeff_mul,leadingCoeff_pow,Z,leadingCoeff_neg,leadingCoeff_X_pow,
    ←neg_one_mul V.leadingCoeff,mul_pow] at lc
  exact mul_left_cancel₀ (pow_ne_zero h (neg_ne_zero.mpr one_ne_zero)) lc

theorem scaledRows (H : Normalized A B) (L : Ends A U V p t)
    (top : Top (A.coeff p) h φ) (vg : V=X^p*g) (kh : k≤h) :
    U^k*track B (A.coeff p) h φ k=Z p^k*g^k*track B (A.coeff p) h φ 0 := by
  induction k with
  | zero => simp
  | succ i ih =>
    rw [pow_succ U,mul_assoc,project H L.toLine top kh,vg,pow_succ (Z p),pow_succ g]
    have f := congrArg (fun x : Poly => Z p*g*x) (ih (by omega))
    dsimp [Z] at f ⊢
    linear_combination f

theorem divStep (H : Normalized A B) (L : Ends A U V p t)
    (top : Top (A.coeff p) h φ) (vg : V=X^p*g)
    (es : track B (A.coeff p) h φ h=Z p^h*S) :
    g^h*track B (A.coeff p) h φ 0=U^h*S := by
  have e := scaledRows H L top vg (k:=h) le_rfl
  rw [es,mul_left_comm, mul_assoc (Z p^h)] at e
  exact mul_left_cancel₀ (pow_ne_zero _ (neg_ne_zero.mpr (pow_ne_zero _ X_ne_zero))) e.symm

end Green28R36
