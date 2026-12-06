import SquareCover20
import RowDegrees20
noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18 Green28R19
namespace Green28R20

def doubleSites (D W : Finset ℤ) := W.filter (fun y=>(pred D W y).card=2)

theorem w_only_bounds {u w} (Q : Word u w) (F : Family.Matches u w (.second 2))
    {y : ℤ} (ctr : Q.β y=w) : 1≤Q.cnt y w ∧ Q.cnt y w≤2 := by
  have live : Q.Live y:=Or.inl (by rw [ctr];exact Q.alpha.wp)
  obtain ⟨left,right⟩ := Q.second_coords F live (X:=-1) (Y:=2) (by
    have q:=F.2.1;norm_num at q;rw [ctr,F.2.2];push_cast;nlinarith only [q])
  omega

theorem w_square_geometry {u w} (Q : Word u w) {B : Poly} (hb : Q.β=zcoeff B)
    (F : Family.Matches u w (.second 2)) :
    let D:=steps Q
    let M:=mark B w
    (∀x∈M,1≤(succ D M x).card) ∧
    (∀y∈doubleSites D M,∃x∈M,(succ D M x).card=2 ∧ top D M x=y) ∧
    ∀x,(succ D M x).card≤2 ∧ (2≤(succ D M x).card → x∈M) := by
  let D:=steps Q
  let M:=mark B w
  let J:=doubleSites D M
  have mem (y : ℤ) : y∈M ↔ Q.β y=w:=by rw [hb];exact mem_mark Q.alpha.wp.ne'
  have count (y : ℤ) : (pred D M y).card=Q.cnt y w:=pred_mark Q hb Q.alpha.wp.ne' y
  have outside {y} (away : y∉M) : (pred D M y).card≤1:=by
    have := second_else_rule Q F (fun h=>away ((mem _).mpr h))
    rw [count];omega
  have cap (y) : (pred D M y).card≤2:=by
    by_cases m : y∈M
    · rw [count];exact (w_only_bounds Q F ((mem _).mp m)).2
    · have :=outside m;omega
  have high (y : ℤ) (n : 2≤(pred D M y).card) : y∈J := by
    have m : y∈M:=by by_contra away;have :=outside away;omega
    exact mem_filter.mpr ⟨m,le_antisymm (cap _) n⟩
  have full (y) (m : y∈M) : (pred D M y).card=1+(if y∈J then 1 else 0) := by
    have lower:=(w_only_bounds Q F ((mem _).mp m)).1
    rw [←count] at lower
    by_cases jy : y∈J
    · rw [if_pos jy,(mem_filter.mp jy).2]
    · rw [if_neg jy]
      have small : ¬2≤(pred D M y).card:=fun h=>jy (high y h)
      omega
  have sub : J⊆M:=fun _ j=>(mem_filter.mp j).1
  have ⟨live,cover⟩:=golden_square_cover sub cap high full
  exact ⟨live,cover,golden_square_dual sub cap high full⟩

theorem actual_w_square_geometry {A B : Poly} {t : ℕ} {w} (P : Single A B t)
    (three : (weightValues B).card=3) (al : Alphabet (A.coeff t) w) (wt : w∈weightValues B)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w)
    (F : Family.Matches (A.coeff t) w (.second 2)) :
    let D:=(units A).image (fun i : ℕ=>(i:ℤ)-t)
    let M:=mark B w
    (∀x∈M,1≤(succ D M x).card) ∧
    (∀y∈doubleSites D M,∃x∈M,(succ D M x).card=2 ∧ top D M x=y) ∧
    ∀x,(succ D M x).card≤2 ∧ (2≤(succ D M x).card → x∈M) := by
  obtain ⟨Q,eu,et,hb⟩:=actual_word P three al wt all
  simpa only [steps,eu,et] using w_square_geometry Q hb F

end Green28R20
