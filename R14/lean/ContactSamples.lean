import FifthCrossing
import CrossingFamily

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R05 Green28R09 Green28R13.Examples
namespace Green28R14.Samples
open private top_of_set occupied_pair width_of_last from CrossingFamily

abbrev d (g : Nat) := 2*g+5
abbrev L (g : Nat) := 3*g+5
abbrev M (g p : Nat) := L g+p
abbrev b (g p : Nat) := d g-p

/-- A finite-support description of a real crossing and its two actual widths. -/
structure Sites (S T : Finset Nat) (g p q r : Nat) : Prop where
  sizes : 0<g ∧ p≤d g ∧ q≤d g ∧ r≤d g
  corners : 0∈S ∧ 0∈T ∧ M g p∈S ∧ b g p∈T
  occupied : d g-q∈S ∧ M g p-(d g-r)∈S
  acaps : ∀ i∈S, i≤M g p ∧ (i≤d g → i≤d g-q) ∧ (M g p-i≤d g → M g p-i≤d g-r)
  bcap : ∀ j∈T, j≤b g p
  cross : L g≤d g-q+b g p
  gap : ∀ i∈S, ∀ j∈T, i+j≤d g ∨ L g≤i+j
  unique : ∀ i∈S, ∀ j∈T, ∀ k∈S, ∀ l∈T, k+l=i+j → k=i

theorem Sites.realize {S T : Finset Nat} {g p q r : Nat} (m : Sites S T g p q r) :
    BandFrame (ofSet S) (ofSet T) g 5 p ∧ BandCrossing (ofSet S) (ofSet T) g 5 ∧
    actualWidth (ofSet S) (d g)=q ∧ actualWidth (ofSet S).reverse (d g)=r := by
  obtain ⟨hg,pd,qd,rd⟩ := m.sizes
  obtain ⟨a0,b0,am,bt⟩ := m.corners
  have ad := top_of_set S (M g p) am (fun j hj => (m.acaps j hj).1)
  have bd := top_of_set T (b g p) bt m.bcap
  have nn (U : Finset Nat) : Nonneg (ofSet U) := by intro n; rw [ofSet_coeff]; split_ifs <;> norm_num
  have dm : d g≤M g p := by dsimp [d,M,L]; omega
  refine ⟨⟨ad.2,bd.2,nn _,nn _,?_,by simp [ofSet_coeff,a0],by simp [ofSet_coeff,b0],
    ad.1,by change (ofSet T).natDegree+p=d g; rw [bd.1]; exact Nat.sub_add_cancel pd,?_⟩,?_,?_,?_⟩
  · intro n
    by_cases absent : (ofSet S*ofSet T).coeff n=0
    · exact Or.inl absent
    obtain ⟨i,hi,j,hj,rfl⟩ := occupied_pair _ _ _ absent
    right
    rw [coeff_single_pair _ _ i j (by
      intro k l eq ak bl
      exact m.unique i hi j hj k ((ofSet_occupied _ _).1 ak) l ((ofSet_occupied _ _).1 bl) eq)]
    simp [ofSet_coeff,hi,hj]
  · intro n nz
    obtain ⟨i,hi,j,hj,rfl⟩ := occupied_pair _ _ _ nz
    exact m.gap i hi j hj
  · exact ⟨d g-q,(ofSet_occupied _ _).2 m.occupied.1,Nat.sub_le _ _,bd.1.symm ▸ m.cross⟩
  · rw [width_of_last _ _ _ (Nat.sub_le (d g) q) ((ofSet_occupied _ _).2 m.occupied.1)
      (fun j nz jd => (m.acaps j ((ofSet_occupied _ _).1 nz)).2.1 jd)]
    omega
  · have nz : (ofSet S).reverse.coeff (d g-r)≠0 := by
      rw [coeff_reverse,revAt_le (by omega : d g-r≤(ofSet S).natDegree),ad.1]
      exact (ofSet_occupied _ _).2 m.occupied.2
    rw [width_of_last _ _ _ (Nat.sub_le (d g) r) nz (by
      intro j nz jd
      rw [coeff_reverse,revAt_le (by omega : j≤(ofSet S).natDegree),ad.1] at nz
      have bound := (m.acaps _ ((ofSet_occupied _ _).1 nz)).2.2
      have eq : M g p-(M g p-j)=j := by omega
      rw [eq] at bound
      exact bound jd)]
    omega

def longA (g : Nat) : Finset Nat := {0,5,g+5,g+6,3*g+10}
def longB (g : Nat) : Finset Nat := {0,6,2*g}
def doubleA (g : Nat) : Finset Nat := {0,6,2*g,4*g-7,4*g}
def doubleB (g : Nat) : Finset Nat := {0,5,g+5,g+10}
def emptyA (g : Nat) : Finset Nat := {0,2*g,3*g+5,4*g+4}
def emptyB (g : Nat) : Finset Nat := {0,5,g+6}

theorem sample_long {g : Nat} (hg : 13≤g) : Sites (longA g) (longB g) g 5 (g-1) 0 := by
  constructor <;> intros <;> simp only [longA,longB,d,L,M,b,Finset.mem_insert,Finset.mem_singleton,true_or,or_true,true_and,and_true] at *
  all_goals omega

theorem sample_double {g : Nat} (hg : 18≤g) : Sites (doubleA g) (doubleB g) g (g-5) 5 5 := by
  constructor <;> intros <;> simp only [doubleA,doubleB,d,L,M,b,Finset.mem_insert,Finset.mem_singleton,true_or,or_true,true_and,and_true] at *
  all_goals omega

theorem sample_empty {g : Nat} (hg : 7≤g) : Sites (emptyA g) (emptyB g) g (g-1) 5 1 := by
  constructor <;> intros <;> simp only [emptyA,emptyB,d,L,M,b,Finset.mem_insert,Finset.mem_singleton,true_or,or_true,true_and,and_true] at *
  all_goals omega

end Green28R14.Samples
