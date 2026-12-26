import FiveProduct109R
noncomputable section
open Polynomial Finset G103.Poly G104 G105
namespace G109Audit
variable {D s t i j l u v h : ℕ}

def Mates (x y p q : ℕ) := (x=p ∧ y=q) ∨ (x=q ∧ y=p)
theorem mates {x y p q : ℕ} (sum : x+y=p+q) (low : min x y=min p q) : Mates x y p q := by
  unfold Mates
  omega
theorem Mates.two_equal {x y p q : ℕ} (z : Mates x y p q) :
    two D x y=two D p q := by
  rcases z with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · rfl
  exact two_comm _ _ _
theorem Mates.outer_equal {x y p q g : ℕ} (z : Mates x y p q) :
    outer D x y g=outer D p q g := by
  rcases z with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · rfl
  exact outer_comm _ _ _ _

theorem same_side (a : s<i) (b : i<j) (c : j<l) (d : l<D-t)
    (a' : t<u) (b' : u<v) (c' : v<h) (d' : h<D-s)
    (f : Mates (i+t) (s+(D-l)) (u+s) (t+(D-h)))
    (g : Mates (j+t) (s+(D-j)) (v+s) (t+(D-v)))
    (k : Mates (i+(D-j)) (j+(D-l)) (u+(D-v)) (v+(D-h))) :
    (i+t=u+s ∧ j+t=v+s ∧ l+t=h+s) ∨ (u=D-l ∧ v=D-j ∧ h=D-i) := by
  rcases f with f|f <;> rcases g with g|g <;> rcases k with k|k <;> omega

/-- Rigidity of five ordered points with the same multiset of differences.
    Reflection lengths are padded to the same degree. -/
theorem five_align (a : s<i) (b : i<j) (c : j<l) (d : l<D-t)
    (a' : t<u) (b' : u<v) (c' : v<h) (d' : h<D-s)
    (eq : (X^t+X^u+X^v+X^h+X^(D-s) : ZP) * reflect D (X^t+X^u+X^v+X^h+X^(D-s)) =
      (X^s+X^i+X^j+X^l+X^(D-t)) * reflect D (X^s+X^i+X^j+X^l+X^(D-t))) :
    (i+t=u+s ∧ j+t=v+s ∧ l+t=h+s) ∨ (u=D-l ∧ v=D-j ∧ h=D-i) := by
  rw [five_prod a' b' c' d',five_prod a b c d,Nat.add_comm t s,
    add_assoc (5*X^D + paired D (s+t)),add_assoc (5*X^D + paired D (s+t)),
    add_right_inj] at eq
  have score := congrArg (lowMoment D) eq
  rw [five_moment a' b' c' d',five_moment a b c d] at score
  have gap : h-u=l-i := by omega
  rw [gap,add_right_inj] at eq
  have out := mates (show (i+t)+(s+(D-l))=(u+s)+(t+(D-h)) by omega)
    ((five_start a b c d).same (five_start a' b' c' d') eq.symm)
  unfold fiveBody at eq
  rw [gap,out.outer_equal,add_right_inj] at eq
  have mid := mates (show (j+t)+(s+(D-j))=(v+s)+(t+(D-v)) by omega)
    ((mid_start a b c d).same (mid_start a' b' c' d') eq.symm)
  unfold middle at eq
  rw [mid.two_equal,add_right_inj] at eq
  have z := two_start (D:=D) (show i+(D-j)<D by omega) (show j+(D-l)<D by omega)
  have z' := two_start (D:=D) (show u+(D-v)<D by omega) (show v+(D-h)<D by omega)
  exact same_side a b c d a' b' c' d' out mid (mates (by omega) (z.same z' eq.symm))

end G109Audit
#check G109Audit.five_align
#print axioms G109Audit.five_align
