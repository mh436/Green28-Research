import Powers35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

abbrev Form := ℝ →ₗ[ℚ] ℚ

def label (a : ℝ) (h : ℕ) (φ : Form) (k : ℕ) (x : ℝ) : ℝ :=
  φ (a^(h-k)*x)

/-- Reverse the coordinate index so k=0 starts at the two unit ends. -/
def track (B : Poly) (a : ℝ) (h : ℕ) (φ : Form) (k : ℕ) : Poly :=
  remap B (label a h φ k) (by simp [label])

variable {A B U V : Poly} {p t h : ℕ} {a : ℝ} {φ : Form}

theorem readTrack (B : Poly) (a : ℝ) (h : ℕ) (φ : Form) (k j : ℕ) :
    (track B a h φ k).coeff j = label a h φ k (B.coeff j) := rfl

theorem labelZero (a : ℝ) (h : ℕ) (φ : Form) (k : ℕ) :
    label a h φ k 0 = 0 := by simp [label]

theorem labelUnit (top : Top a h φ) {k : ℕ} (pos : 0<k) (le : k≤h) :
    label a h φ k 1 = 0 := by
  simp [label,top.pre (h-k) (show h-k<h by omega)]

theorem startUnit (top : Top a h φ) : label a h φ 0 1 = 1 := by
  simp [label,top.last]

theorem project (H : Normalized A B) (L : Line A U V p)
    (top : Top (A.coeff p) h φ) {k : ℕ} (hk : k<h) :
    U * track B (A.coeff p) h φ (k+1) = -(V * track B (A.coeff p) h φ k) := by
  let r := A.coeff p
  let ψ : Form := φ.comp (LinearMap.mulLeft ℚ (r^(h-(k+1))))
  have val (x : ℝ) : (ψ x : ℝ)=label r h φ (k+1) x := rfl
  have nxt (x : ℝ) : (ψ (r*x) : ℝ)=label r h φ k x := by
    rw [val,label,label,←mul_assoc,←pow_succ,show h-(k+1)+1=h-k by omega]
  have rule (i j : ℕ) : (ψ (A.coeff i*B.coeff j) : ℝ) =
      U.coeff i*(track B r h φ (k+1)).coeff j +
      V.coeff i*(track B r h φ k).coeff j := by
    obtain ⟨x,y,u,v,g⟩ := L.split i
    rw [g,add_mul,smul_mul_assoc,one_mul,smul_mul_assoc,map_add,map_smul,map_smul,u,v]
    change ((x • ψ (B.coeff j)+y • ψ (r*B.coeff j) : ℚ) : ℝ) = _
    simp only [smul_eq_mul,Rat.cast_add,Rat.cast_mul,readTrack]
    rw [nxt,val]
  ext n
  have nil : (ψ ((A*B).coeff n) : ℝ)=0 := by
    rcases H.bits n with z|z
    · simp [z]
    rw [z,val]
    exact labelUnit top (Nat.succ_pos _) hk
  rw [coeff_mul,map_sum,Rat.cast_sum] at nil
  simp only [rule,sum_add_distrib] at nil
  rw [coeff_neg,coeff_mul,coeff_mul]
  exact eq_neg_of_add_eq_zero_left nil

theorem projected_origin (H : Normalized A B) (top : Top a h φ) :
    let Z := track B a h φ 0
    Z.coeff 0=1 ∧ Z.natDegree=B.natDegree ∧ Z.leadingCoeff=1 := by
  let Z := track B a h φ 0
  have e : Z.coeff B.natDegree=1 := by rw [show Z=track B a h φ 0 from rfl,readTrack,H.mb.coeff_natDegree,startUnit top]
  have d : Z.natDegree=B.natDegree := by
    apply le_antisymm
    · apply natDegree_le_iff_coeff_eq_zero.mpr
      intro i hi
      simp only [Z,readTrack,coeff_eq_zero_of_natDegree_lt hi,labelZero]
    exact le_natDegree_of_ne_zero (show Z.coeff B.natDegree≠0 by rw [e]; exact one_ne_zero)
  refine ⟨?_,d,?_⟩
  · simp only [readTrack,H.b0,startUnit top]
  change Z.coeff Z.natDegree=1
  rwa [d]

end Green28R35
