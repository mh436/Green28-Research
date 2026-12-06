import Spectrum22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21
namespace Green28R22

theorem degrees_and_leads {u v : ℝ} {k l : ℕ} {a b : ℤ} (hi : IsIntegral ℤ u)
    (hk : k<(minpoly ℤ u).natDegree) (hl : l<(minpoly ℤ u).natDegree) (an : a≠0) (bn : b≠0)
    (left : Rep u k a v) (right : Rep u l b v) : (k,a)=(l,b) := by
  rcases lt_trichotomy k l with h|rfl|h
  · exact (bn (rep_unique hi hl right (rep_lift left h))).elim
  · exact Prod.ext rfl (rep_unique hi hk left right)
  · exact (an (rep_unique hi hk left (rep_lift right h))).elim

def sevenTag (c : ℤ) : ℕ → ℕ × ℤ
  | 0 => (1,-1)
  | 1 => (1,1)
  | 2 => (2,1)
  | 3 => (2,-2)
  | 4 => (3,-1)
  | 5 => (3,3)
  | _ => (3,c)

def sevenIndex (t a x : ℕ) : ℕ → ℕ
  | 0 => 1*t
  | 1 => 1*t+a
  | 2 => 2*t
  | 3 => 2*t+a
  | 4 => 3*t
  | 5 => 3*t+a
  | _ => x

theorem seven_labels {c : ℤ} (small : c< -1) {i j : Fin 7}
    (eq : sevenTag c i=sevenTag c j) : i=j := by
  have deg:=congrArg Prod.fst eq
  have coef:=congrArg Prod.snd eq
  fin_cases i <;> fin_cases j <;> first | rfl | exfalso;norm_num [sevenTag] at deg coef <;> omega

theorem seven_from_extra {A B : Poly} {t a x : ℕ} {c : ℤ} (S : Single A B t)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i) (negative : c< -1)
    (extra : Rep (A.coeff t) 3 c (B.coeff x)) : 7≤(weightValues B).card := by
  classical
  let u:=A.coeff t
  let loc (i:Fin 7):=sevenIndex t a x i
  let tag (i:Fin 7):=sevenTag c i
  have hi:=factor_integral S.ma S.mb S.bits t
  have dg:=normalized_degree_ge_four S
  have reps (i:Fin 7) : Rep u (tag i).1 (tag i).2 (B.coeff (loc i)):=by
    fin_cases i
    · exact first_tower S 1
    · exact second_tower S au ap least 1
    · exact first_tower S 2
    · exact second_tower S au ap least 2
    · exact first_tower S 3
    · exact second_tower S au ap least 3
    · exact extra
  have tags (i:Fin 7) : 0<(tag i).1 ∧ (tag i).1<(minpoly ℤ u).natDegree ∧ (tag i).2≠0:=by
    change 4≤(minpoly ℤ u).natDegree at dg
    fin_cases i <;> norm_num [tag,sevenTag] <;> omega
  let val (i:Fin 7) : ↥(weightValues B):=⟨B.coeff (loc i),mem_image_of_mem _
    (fractional_rep S (tags i).1 (tags i).2.1 (tags i).2.2 (reps i))⟩
  have inj : Function.Injective val:=by
    intro i j e
    have eq : B.coeff (loc i)=B.coeff (loc j):=congrArg Subtype.val e
    have r:=reps i
    rw [eq] at r
    exact seven_labels negative (degrees_and_leads hi (tags i).2.1 (tags j).2.1 (tags i).2.2 (tags j).2.2 r (reps j))
  simpa using Fintype.card_le_of_injective val inj

end Green28R22
