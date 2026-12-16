import Local36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {A B g U V S P : Poly} {h p t d j : ℕ} {φ : Form}

def Large (h : ℕ) (x : ℝ) : Prop := x≤1-(h:ℝ) ∨ (h:ℝ)≤x

def Jump (S : Poly) (h p : ℕ) : Prop :=
  (∃ i : ℕ, 0<i ∧ Large h (S.coeff i)) ∨
  (∃ r : ℕ, 0<r ∧ r<p ∧ S.coeff r=1 ∧
    (h:ℝ)≤|S.coeff p-S.coeff (p+r)|)

theorem heavy {x y z : ℝ} (lo : 0≤z) (hi : z≤1) (nz : y≠0)
    (int : ∃ a : ℤ, y=(a:ℝ)) (eq : z=x+h*y) : Large h x := by
  obtain ⟨a,rfl⟩ := int
  have ne : a≠0 := by exact_mod_cast nz
  rcases lt_or_gt_of_ne ne with l|l
  · have neg : (a:ℝ)≤ -1 := by exact_mod_cast (show a≤ -1 by omega)
    exact Or.inr (by nlinarith)
  have gt : (1:ℝ)≤a := by exact_mod_cast (show 1≤a by omega)
  exact Or.inl (by nlinarith)

theorem firstNoncentral (s : Split A B U V p t h d φ g P S) (L : Ends A U V p t) :
    ∃ j, 0<j ∧ j≠p ∧ j≤p+t ∧ P.coeff j≠0 ∧
      ∀ i, 0<i → i<j → i≠p → P.coeff i=0 := by
  classical
  have pos := L.later
  have witness : ∃ j, 0<j ∧ j≠p ∧ P.coeff j≠0 :=
    ⟨p+t,by omega,by omega,by rw [←s.dp]; exact leadingCoeff_ne_zero.mpr (constantNZ s.p0)⟩
  obtain ⟨ip,ne,nz⟩ := Nat.find_spec witness
  refine ⟨Nat.find witness,ip,ne,?_,nz,?_⟩
  · apply Nat.find_min' witness
    exact ⟨by omega,by omega,by rw [←s.dp]; exact leadingCoeff_ne_zero.mpr (constantNZ s.p0)⟩
  intro r rp lt np
  by_contra bad
  exact Nat.find_min witness lt ⟨rp,np,bad⟩

theorem forceJump (s : Split A B U V p t h d φ g P S)
    (H : Normalized A B) (L : Ends A U V p t)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    (hp : 0<h) (orient : t<p) : Jump S h p := by
  obtain ⟨j,jp,ne,b,nz,gap⟩ := firstNoncentral s L
  have int := s.intPart H L ne
  rcases lt_or_gt_of_ne ne with l|l
  · exact Or.inl ⟨j,jp,heavy (H.hb j) (H.ub j) nz int
      (atEarly s H L degree top jp l (fun i ip lt => gap i ip lt (by omega)))⟩
  let r := j-p
  have rp : 0<r := by dsimp [r];omega
  have eq : j=p+r := by dsimp [r];omega
  have lt : r<p := by omega
  have low := oneGap s.p0 (p:=p) (fun i pi ip => gap i pi (by omega) ip.ne)
  have mid (i) (pi : p<i) (ij : i<p+r) : P.coeff i=0 := gap i (by omega) (by omega) pi.ne'
  rcases (earlyS s H L degree top low lt).2 with z|z
  · have e := atLate s H L degree top hp low rp lt mid
    rw [←eq,z,mul_zero,add_zero] at e
    exact Or.inl ⟨j,jp,heavy (H.hb j) (H.ub j) nz int e⟩
  have e := lateEqual s H L degree top hp low rp lt mid z
  refine Or.inr ⟨r,rp,lt,z,?_⟩
  rw [e,←eq,abs_mul,abs_of_nonneg (Nat.cast_nonneg _)]
  apply le_mul_of_one_le_right (Nat.cast_nonneg _)
  obtain ⟨w,v⟩ := int
  rw [v] at nz ⊢
  have nw : w≠0 := by exact_mod_cast nz
  have pw := abs_pos.mpr nw
  exact_mod_cast (show (1:ℤ)≤|w| by omega)

end Green28R36
