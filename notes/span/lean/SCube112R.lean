import SZero112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem s_monomial (i : ℕ) (A : ZP) (t : ℕ) (nn : ∀ j, j≤t → 0≤A.coeff j) :
    0≤read t i A := by
  rcases le_or_gt i t with w|w
  · rw [read_at _ w]
    exact nn _ (Nat.sub_le t i)
  rw [read_lt _ w]

set_option maxHeartbeats 450000 in
theorem s_cube_lower (d l S y : ℕ) (A : ZP)
    (nn : ∀ j, j≤2*d+y+l → 0≤A.coeff j) :
    3*(A.coeff (d+y)+2*A.coeff y+read y l A)≤
      ((1+(X^d+X^(d+l)+X^S))^3*A).coeff (2*d+y+l) := by
  let Z := X^d+X^(d+l)+(X^S:ZP)
  let C0 := X^d+(X^(d+l):ZP)
  let u := 2*d+y+l
  have pos (k : ℕ) : 0≤Z.coeff k := by
    dsimp only [Z]
    simp only [coeff_add,coeff_X_pow]
    split_ifs <;> omega
  have pos2 (k : ℕ) : 0≤(Z*Z).coeff k := nonneg_prod pos (fun _ _ => pos _)
  have pos3 (k : ℕ) : 0≤(Z^3).coeff k := by
    rw [show Z^3=Z*Z*Z by ring]
    exact nonneg_prod pos2 (fun _ _ => pos _)
  have rest (k : ℕ) : 0≤(Z^2-C0^2).coeff k := by
    rw [show Z^2-C0^2=(Z+C0)*X^S by dsimp only [Z,C0];ring]
    apply nonneg_prod
    · intro a
      rw [coeff_add]
      apply add_nonneg (pos a)
      dsimp [C0]
      simp only [coeff_add,coeff_X_pow]
      split_ifs <;> omega
    intro a _
    rw [coeff_X_pow]
    split <;> omega
  have first := nonneg_prod rest nn
  rw [sub_mul,coeff_sub,show C0^2=X^(2*d)+C (2:ℤ)*X^(2*d+l)+X^(2*d+2*l) by
    dsimp only [C0];simp only [two_mul,pow_add];norm_num;ring] at first
  simp only [add_mul,coeff_add,mul_assoc (C _),coeff_C_mul,
    show ∀ (k : ℕ) (P : ZP) (j : ℕ), (X^k*P).coeff j=read j k P from fun _ _ _ => rfl] at first
  rw [read_at _ (show 2*d+l≤2*d+y+l by omega),show 2*d+y+l-(2*d+l)=y by omega,
    read_change _ (show 2*d+y+l+l=y+(2*d+2*l) by omega)] at first
  have ax := s_monomial (2*d) A _ nn
  have third := nonneg_prod pos3 nn
  have lin : A.coeff (d+y)≤(Z*A).coeff (2*d+y+l) := by
    have eq : (Z*A).coeff u = read u d A+read u (d+l) A+read u S A := by
      dsimp only [Z]
      simp only [add_mul,coeff_add,G105.read]
    dsimp only [u] at eq
    rw [eq,read_at _ (show d+l≤2*d+y+l by omega),show 2*d+y+l-(d+l)=d+y by omega]
    have := s_monomial d A _ nn
    have := s_monomial S A _ nn
    omega
  have base := nn _ (le_refl _)
  change _ ≤ ((1+Z)^3*A).coeff (2*d+y+l)
  rw [show (1+Z)^3=1+C (3:ℤ)*Z+C (3:ℤ)*Z^2+Z^3 by norm_num;ring]
  simp only [add_mul,one_mul,coeff_add,mul_assoc (C _),coeff_C_mul]
  omega
end G112Audit
#check G112Audit.s_monomial
#print axioms G112Audit.s_monomial
#check G112Audit.s_cube_lower
#print axioms G112Audit.s_cube_lower
