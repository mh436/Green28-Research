import EndCover
import WideEnd

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R09

namespace Green28R13.Examples

/-- A polynomial with unit coefficients on a finite set, including in the
case where two expressions used to specify that set have the same value. -/
def ofSet (S : Finset Nat) : Poly := ∑ i ∈ S, X^i

theorem ofSet_coeff (S : Finset Nat) (i : Nat) : (ofSet S).coeff i = if i∈S then 1 else 0 := by
  classical
  simp [ofSet,finset_sum_coeff,coeff_X_pow]

theorem ofSet_occupied (S : Finset Nat) (i : Nat) : (ofSet S).coeff i≠0 ↔ i∈S := by
  simp only [ofSet_coeff]
  split_ifs <;> simp_all

def leftSites (g a u : Nat) : Finset Nat := {0,2*g+5-u,3*g+5+(g+a)}
def rightSites (g u z : Nat) : Finset Nat := {0,u,g+u,g+u+z}
abbrev leftPoly (g a u : Nat) := ofSet (leftSites g a u)
abbrev rightPoly (g u z : Nat) := ofSet (rightSites g u z)

theorem family_unique {g a u z i j k l : Nat} (hg : 6≤g) (w : a+u+z=5)
    (hi : i∈leftSites g a u) (hj : j∈rightSites g u z)
    (hk : k∈leftSites g a u) (hl : l∈rightSites g u z) (eq : i+j=k+l) : i=k := by
  have bound {t : Nat} (h : t∈rightSites g u z) : t≤g+u+z := by
    simp only [rightSites,Finset.mem_insert,Finset.mem_singleton] at h
    omega
  have jb := bound hj
  have lb := bound hl
  simp only [leftSites,Finset.mem_insert,Finset.mem_singleton] at hi hk
  omega

theorem family_unit {g a u z i j : Nat} (hg : 6≤g) (w : a+u+z=5)
    (hi : i∈leftSites g a u) (hj : j∈rightSites g u z) :
    (leftPoly g a u * rightPoly g u z).coeff (i+j)=1 := by
  rw [coeff_single_pair _ _ i j (fun k l eq ak bl => family_unique hg w
    ((ofSet_occupied _ _).1 ak) ((ofSet_occupied _ _).1 bl) hi hj eq),
    ofSet_coeff,ofSet_coeff,if_pos hi,if_pos hj,one_mul]

private theorem occupied_pair (S T : Finset Nat) (n : Nat) (nz : (ofSet S*ofSet T).coeff n≠0) :
    ∃ i∈S, ∃ j∈T, i+j=n := by
  by_contra absent
  apply nz
  rw [coeff_mul]
  apply Finset.sum_eq_zero
  rintro ⟨i,j⟩ pair
  by_cases hi : i∈S
  · have hj : j∉T := fun h => absent ⟨i,hi,j,h,Finset.mem_antidiagonal.mp pair⟩
    simp [ofSet_coeff,hj]
  · simp [ofSet_coeff,hi]

private theorem top_of_set (S : Finset Nat) (t : Nat) (last : t∈S) (bound : ∀ j∈S, j≤t) :
    (ofSet S).natDegree=t ∧ (ofSet S).Monic := by
  have unit : (ofSet S).coeff t=1 := by simp [ofSet_coeff,last]
  have degree := natDegree_eq_of_le_of_coeff_ne_zero (p:=ofSet S) (n:=t)
    (natDegree_le_iff_coeff_eq_zero.mpr (by
      intro j beyond
      by_contra! nz
      have := bound j ((ofSet_occupied _ _).1 nz)
      omega)) (unit ▸ one_ne_zero)
  exact ⟨degree,by change (ofSet S).leadingCoeff=1; rwa [← coeff_natDegree,degree]⟩

/-- Every ordered width allocation has an actual crossing for every g >= 6. -/
theorem family_ends {g a u z : Nat} (hg : 6≤g) (w : a+u+z=5) :
    Ends (leftPoly g a u) (rightPoly g u z) g a u z ∧
    BandCrossing (leftPoly g a u) (rightPoly g u z) g 5 := by
  have da := top_of_set (leftSites g a u) (3*g+5+(g+a)) (by simp [leftSites]) (by
    intro j h; simp only [leftSites,Finset.mem_insert,Finset.mem_singleton] at h; omega)
  have db := top_of_set (rightSites g u z) (g+u+z) (by simp [rightSites]) (by
    intro j h; simp only [rightSites,Finset.mem_insert,Finset.mem_singleton] at h; omega)
  have nn (S : Finset Nat) : Nonneg (ofSet S) := by
    intro i; rw [ofSet_coeff]; split_ifs <;> norm_num
  constructor
  · refine ⟨⟨da.2,db.2,nn _,nn _,?_,by simp [ofSet_coeff,leftSites],by simp [ofSet_coeff,rightSites],
      da.1,by rw [db.1]; omega,?_⟩,hg,w,?_⟩
    · intro n
      by_cases zero : (leftPoly g a u*rightPoly g u z).coeff n=0
      · exact Or.inl zero
      obtain ⟨i,hi,j,hj,rfl⟩ := occupied_pair _ _ _ zero
      exact Or.inr (family_unit hg w hi hj)
    · intro n nz
      obtain ⟨i,hi,j,hj,rfl⟩ := occupied_pair _ _ _ nz
      simp only [leftSites,rightSites,Finset.mem_insert,Finset.mem_singleton] at hi hj
      omega
    · intro j nz
      have h := (ofSet_occupied _ _).1 nz
      simp only [rightSites,Finset.mem_insert,Finset.mem_singleton] at h
      omega
  · refine ⟨2*g+5-u,(ofSet_occupied _ _).2 (by simp [leftSites]),by omega,?_⟩
    rw [db.1]
    omega

private theorem width_of_last (F : Poly) (d s : Nat) (low : s≤d) (nz : F.coeff s≠0)
    (last : ∀ j, F.coeff j≠0 → j≤d → j≤s) : actualWidth F d=d-s := by
  unfold actualWidth
  have bound : (cut F (·≤d)).natDegree≤s := natDegree_le_iff_coeff_eq_zero.mpr (by
    intro j beyond
    by_cases keep : j≤d
    · have zero : F.coeff j=0 := by by_contra ne; exact (Nat.not_le_of_lt beyond) (last _ ne keep)
      simp [zero,keep]
    · simp [keep])
  rw [natDegree_eq_of_le_of_coeff_ne_zero bound (by simpa [low] using nz)]

/-- The two independently computed actual widths of this example family. -/
theorem family_widths {g a u z : Nat} (hg : 6≤g) (w : a+u+z=5) :
    actualWidth (leftPoly g a u) (2*g+5)=u ∧ actualWidth (leftPoly g a u).reverse (2*g+5)=z := by
  have e := (family_ends hg w).1
  have da := e.frame.da
  have occupied : (leftPoly g a u).coeff (2*g+5-u)≠0 := (ofSet_occupied _ _).2 (by simp [leftSites])
  constructor
  · rw [width_of_last _ _ (2*g+5-u) (by omega) occupied (by
      intro j nz jd
      have h := (ofSet_occupied _ _).1 nz
      simp only [leftSites,Finset.mem_insert,Finset.mem_singleton] at h
      omega)]
    omega
  · have nz : (leftPoly g a u).reverse.coeff (2*g+5-z)≠0 := by
      rw [coeff_reverse,revAt_le (by omega),show (leftPoly g a u).natDegree-(2*g+5-z)=2*g+5-u by omega]
      exact occupied
    rw [width_of_last _ _ (2*g+5-z) (by omega) nz (by
      intro j pos jd
      rw [coeff_reverse,revAt_le (by omega : j≤(leftPoly g a u).natDegree)] at pos
      have h := (ofSet_occupied _ _).1 pos
      simp only [leftSites,Finset.mem_insert,Finset.mem_singleton] at h
      omega)]
    omega

/-- A genuine boundary crossing with f_(b+3) different from a_3. -/
theorem six_contact :
    Ends (leftPoly 6 1 4) (rightPoly 6 4 0) 6 1 4 0 ∧
    BandCrossing (leftPoly 6 1 4) (rightPoly 6 4 0) 6 5 ∧
    (leftPoly 6 1 4*rightPoly 6 4 0).coeff 13=1 ∧ (leftPoly 6 1 4).coeff 3=0 := by
  have e := family_ends (g:=6) (a:=1) (u:=4) (z:=0) (by decide) (by decide)
  exact ⟨e.1,e.2,family_unit (i:=13) (j:=0) (by decide) (by decide)
    (by decide) (by decide),by norm_num [leftPoly,leftSites,ofSet_coeff]⟩

end Green28R13.Examples
