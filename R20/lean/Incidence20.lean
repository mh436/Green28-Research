import Cube20

noncomputable section
open Finset
namespace Green28R20

theorem edge_count (D S E : Finset ℤ) :
    (∑ x∈S,(succ D E x).card)=∑ y∈E,(pred D S y).card := by
  calc
    _=∑ x∈S,∑ y∈E,if y-x∈D then (1:ℕ) else 0 := by simp [succ]
    _=∑ y∈E,∑ x∈S,if y-x∈D then (1:ℕ) else 0 := sum_comm
    _=_ := by simp [pred]

theorem one_above (S : Finset ℤ) (K : ℕ) (P : ℤ→Prop) [DecidablePred P] :
    (∑ x∈S,(K+(if P x then 1 else 0)))=S.card*K+(S.filter P).card := by
  simp [sum_add_distrib]

private theorem strict_extra {D W E : Finset ℤ} (sub : W⊆E)
    (extra : ∃ y∈E,y∉W ∧ (pred D W y).Nonempty) :
    (∑ y∈W,(pred D W y).card)<∑ y∈E,(pred D W y).card := by
  obtain ⟨y,hy,ny,m⟩:=extra
  have inc : insert y W⊆E:=insert_subset hy sub
  have bound:=sum_le_sum_of_subset_of_nonneg (f:=fun n=>(pred D W n).card) inc (fun _ _ _=>Nat.zero_le _)
  rw [sum_insert ny] at bound
  dsimp only at bound
  have pos:=card_pos.mpr m
  omega

theorem second_exclusion {D E W : Finset ℤ} {K : ℕ} (sub : W⊆E)
    (cap : ∀y,(pred D E y).card≤K) (inside : ∀y,2≤(pred D E y).card→y∈E)
    (full : ∀y∈W,(pred D W y).card=K) (extra : ∃y∈E,y∉W ∧ (pred D W y).Nonempty) : False := by
  have upper:=sum_le_sum (s:=W) (g:=fun _=>K) (fun x hx=>cube_out_bound cap inside (sub hx))
  have lower:=sum_congr rfl full
  have excess:=strict_extra sub extra
  dsimp only at upper
  rw [edge_count] at upper
  omega

theorem first_two_exclusion {D E W : Finset ℤ} (sub : W⊆E)
    (cap : ∀y,(pred D E y).card≤3) (inside : ∀y,2≤(pred D E y).card→y∈E)
    (high : ∀y,3≤(pred D E y).card→y∈W)
    (rows : ∀y∈E,(pred D E y).card=2+(if y∈W then 1 else 0))
    (idle : ∃ x∈E,(succ D E x).card=0) : False := by
  classical
  let T:=E.filter (fun x=>(succ D E x).card=3)
  have count : T.card≤W.card:=by
    apply card_le_card_of_injOn (top D E)
    · intro x hx
      obtain ⟨xe,fx⟩:=mem_filter.mp hx
      have bound:=cube_corner_count inside xe (S:=successorSteps D E x) (Subset.rfl)
      rw [steps_card,fx] at bound
      exact high _ bound
    · intro x hx y hy eq
      exact full_top_inj cap inside (mem_filter.mp hx).1 (mem_filter.mp hy).1
        (mem_filter.mp hx).2 (mem_filter.mp hy).2 eq
  have bnd (x) (m : x∈E) : (succ D E x).card≤2+(if (succ D E x).card=3 then 1 else 0) := by
    have:=cube_out_bound cap inside m
    split <;> omega
  obtain ⟨a,am,zero⟩:=idle
  have strict:=sum_lt_sum bnd ⟨a,am,by simp [zero]⟩
  rw [edge_count,one_above] at strict
  have eq:=sum_congr rfl rows
  rw [one_above] at eq
  have fl : E.filter (·∈W)=W:=by ext i;simp only [mem_filter];exact ⟨And.right, fun h=>⟨sub h,h⟩⟩
  rw [fl] at eq
  change (E.filter _).card≤_ at count
  omega

theorem first_large_exclusion {D E W : Finset ℤ} {K : ℕ} (three : 3≤K)
    (sub : W⊆E) (cap : ∀y,(pred D E y).card≤K+1)
    (inside : ∀y,2≤(pred D E y).card→y∈E) (high : ∀y,3≤(pred D E y).card→y∈W)
    (full : ∀y∈W,K≤(pred D W y).card)
    (extra : ∃y∈E,y∉W ∧ (pred D W y).Nonempty) : False := by
  classical
  let U:=W.filter (fun x=>(succ D E x).card=K+1)
  let V:=W.filter (fun x=>(pred D W x).card=K+1)
  have count : U.card≤V.card:=by
    apply card_le_card_of_injOn (top D E)
    · intro x hx
      obtain ⟨xw,hf⟩:=mem_filter.mp hx
      have xe:=sub xw
      let b:=top D E x
      have equal:=full_pred cap inside xe hf
      have num : (pred D E b).card=K+1:=by rw [←equal,faces_card,steps_card,hf]
      have all : pred D W b=pred D E b:=by
        ext j
        constructor
        · intro m;obtain ⟨jw,d⟩:=mem_filter.mp m;exact mem_filter.mpr ⟨sub jw,d⟩
        · intro m
          have fc : j∈faces (top D E x) (successorSteps D E x):=equal.symm ▸ m
          have ge:=face_depth inside xe fc
          rw [hf] at ge
          exact mem_filter.mpr ⟨high _ (by omega),(mem_filter.mp m).2⟩
      exact mem_filter.mpr ⟨high _ (by change 3≤(pred D E b).card;omega),by change (pred D W b).card=K+1;rw [all,num]⟩
    · intro x hx y hy eq
      exact full_top_inj cap inside (sub (mem_filter.mp hx).1) (sub (mem_filter.mp hy).1)
        (mem_filter.mp hx).2 (mem_filter.mp hy).2 eq
  have upper:=sum_le_sum (s:=W) (f:=fun x=>(succ D E x).card)
    (g:=fun x=>K+(if (succ D E x).card=K+1 then 1 else 0)) (by
      intro x xw
      have:=cube_out_bound cap inside (sub xw)
      dsimp only
      split <;> omega)
  have lower:=sum_le_sum (s:=W) (g:=fun y=>(pred D W y).card)
    (f:=fun y=>K+(if (pred D W y).card=K+1 then 1 else 0)) (by
      intro y yw
      have:=full y yw
      dsimp only
      split <;> omega)
  dsimp only at upper lower
  rw [edge_count,one_above] at upper
  rw [one_above] at lower
  have ex:=strict_extra sub extra
  change (W.filter _).card≤(W.filter _).card at count
  omega

end Green28R20
