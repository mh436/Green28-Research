import OuterFamilies19

noncomputable section
open Finset Green28R18
namespace Green28R19.Word
variable {u w : ℝ} (W : Word u w)

theorem single_partner {l h : ℤ} (only : ∀ z,W.β z=w → z=l ∨ z=h) : W.cnt l w≤1 := by
  have idx {i : ℕ} (hmem : i∈W.U) (hit : W.slot l i=w) : (W.t:ℤ)+l-i=h := by
    rcases only _ hit with e|e
    · exact (W.t_not (show W.t∈W.U by rwa [show W.t=i by omega])).elim
    · exact e
  apply card_le_one.mpr
  intro i hi j hj
  obtain ⟨mi,ei⟩:=mem_filter.mp hi
  obtain ⟨mj,ej⟩:=mem_filter.mp hj
  have a:=idx mi ei
  have b:=idx mj ej
  omega

theorem golden_shadow {z : ℤ} (F : Family.Matches u w .golden)
    (ordinary : 0<W.cnt z w) (away : W.β z≠w) : W.β z=1-u ∧ W.cnt z (1-u)=0 := by
  obtain ⟨i,hi,hit⟩:=W.find_cn ordinary
  have live : W.Live z:=Or.inr ⟨i,hi,by rw [hit];exact W.alpha.wp,by rw [hit];exact W.alpha.wb⟩
  have law (X Y : ℤ) (ctr : W.β z=(X:ℝ)+(Y:ℝ)*u) :=
    (W.coordinates live (T:=-1) (N:=-1) (a:=2) (c:=-3) (X:=X) (Y:=Y)
      (by push_cast;nlinarith only [F.1]) (by push_cast;nlinarith only [F.1,F.2]) ctr).1
  rcases W.values z with e|e|e|e|e
  · have :=law 0 0 (by simpa using e);omega
  · have :=law 1 0 (by simpa using e);omega
  · have :=law 0 1 (by simpa using e);omega
  · have :=law 1 (-1) (by rw [e];push_cast;ring)
    exact ⟨e,by omega⟩
  · exact (away e).elim

theorem no_golden_two {l h : ℤ} (lt : l<h) (bl : W.β l=w) (bh : W.β h=w)
    (only : ∀ z,W.β z=w → z=l ∨ z=h) (F : Family.Matches u w .golden) : False := by
  have live : W.Live l:=Or.inl (by rw [bl];exact W.alpha.wp)
  have row:=(W.coordinates live (T:=-1) (N:=-1) (a:=2) (c:=-3) (X:=2) (Y:=-3)
      (by push_cast;nlinarith only [F.1]) (by push_cast;nlinarith only [F.1,F.2])
      (by rw [bl];push_cast;nlinarith only [F.1,F.2])).2
  obtain ⟨g,mg,eg⟩:=W.find_cn (show 0<W.cnt l w by omega)
  have shift : (W.t:ℤ)+l-g=h:=(only _ eg).resolve_left (by
    intro eq
    exact W.t_not (show W.t∈W.U by rwa [show W.t=g by omega]))
  obtain ⟨p,mp,low,other⟩ : ∃ p∈W.U,p<W.t ∧ p≠g := by
    by_cases zero : g=0
    · exact ⟨W.a,W.a_mem,W.a_lt,by have:=W.a_pos;omega⟩
    · exact ⟨0,W.zero_mem,by have:=W.a_lt;omega,Ne.symm zero⟩
  have at_shift (j : ℤ) (bj : W.β j=w) (ne : j+p-W.t≠l ∧ j+p-W.t≠h) :
      W.β (j+p-W.t)=1-u ∧ W.cnt (j+p-W.t) (1-u)=0 := by
    apply W.golden_shadow F
    · apply W.cn_pos mp
      unfold slot
      rwa [show (W.t:ℤ)+(j+p-W.t)-p=j by omega]
    · intro wj
      exact (only _ wj).elim ne.1 ne.2
  have a:=at_shift l bl (by constructor <;> omega)
  have b:=at_shift h bh (by constructor <;> omega)
  have ng:=W.cn_pos (z:=l+p-W.t) mg (x:=1-u) (by
    unfold slot
    rw [show (W.t:ℤ)+(l+p-W.t)-g=h+p-W.t by omega]
    exact b.1)
  omega

theorem two_third_spectrum {l h : ℤ} (lt : l<h) (bl : W.β l=w) (bh : W.β h=w)
    (only : ∀ z,W.β z=w → z=l ∨ z=h) {f} (F : Family.Matches u w f) :
    u^2+u=1 ∧ w=u*(1-u) := by
  have le:=W.single_partner only
  have live : W.Live l:=Or.inl (by rw [bl];exact W.alpha.wp)
  cases f with
  | first K =>
    have row:=(W.coordinates live (T:=-(K:ℤ)) (N:=-1) (a:=1) (c:=-(K:ℤ)) (X:=1) (Y:=-(K:ℤ))
      (by push_cast;nlinarith only [F.2.1]) (by push_cast;nlinarith only [F.2.1,F.2.2])
      (by rw [bl];push_cast;nlinarith only [F.2.1,F.2.2])).2
    have k2 : 2≤(K:ℤ):=by exact_mod_cast F.1
    have small:=mul_le_mul_of_nonneg_left (show (W.cnt l w:ℤ)≤1 by omega) (show 0≤(K:ℤ)-1 by omega)
    have positive:=sq_pos_of_pos (show 0<(K:ℤ)-1 by omega)
    exfalso
    nlinarith only [row,small,positive,Int.natCast_nonneg (W.cnt l u)]
  | second K =>
    have row:=(W.second_coords F live (X:=1-(K:ℤ)) (Y:=(K:ℤ))
      (by rw [bl,F.2.2];push_cast;nlinarith only [F.2.1])).1
    have k2:=F.1
    have eq : K=2:=by
      by_contra diff
      have small:=mul_le_mul_of_nonneg_left (show (W.cnt l w:ℤ)≤1 by omega) (show 0≤(K:ℤ)-1 by omega)
      have positive:=mul_pos (show (0:ℤ)<(K:ℤ)-2 by omega) (show (0:ℤ)<(K:ℤ) by omega)
      nlinarith only [row,small,positive,Int.natCast_nonneg (W.cnt l (1-u))]
    subst K
    exact ⟨by have :=F.2.1;norm_num at this;linarith only [this],F.2.2⟩
  | golden => exact (W.no_golden_two lt bl bh only F).elim
theorem two_translates {l h : ℤ} (lt : l<h) (bl : W.β l=w) (bh : W.β h=w)
    (only : ∀ z,W.β z=w → z=l ∨ z=h) (q : u^2+u=1) (co : w=u*(1-u)) :
    ∀ p∈W.U,∀ r∈W.U,l+p≠h+r := by
  have F : Family.Matches u w (.second 2):=⟨by decide,by norm_num;linarith only [q],co⟩
  intro p mp r mr eq
  let z:=l+p-W.t
  have ep : W.slot z p=w := by unfold slot;rw [show (W.t:ℤ)+z-p=l by dsimp [z];omega];exact bl
  have er : W.slot z r=w := by unfold slot;rw [show (W.t:ℤ)+z-r=h by dsimp [z];omega];exact bh
  have two : 1<W.cnt z w:=one_lt_card.mpr
    ⟨p,mem_filter.mpr ⟨mp,ep⟩,r,mem_filter.mpr ⟨mr,er⟩,by omega⟩
  have live : W.Live z:=Or.inr ⟨p,mp,by rw [ep];exact W.alpha.wp,by rw [ep];exact W.alpha.wb⟩
  have rule (X Y : ℤ) (ctr : W.β z=(X:ℝ)+(Y:ℝ)*u) := (W.second_coords F live ctr).2
  rcases W.values z with e|e|e|e|e
  · have:=rule 0 0 (by simpa using e);omega
  · have:=rule 1 0 (by simpa using e);omega
  · have:=rule 0 1 (by simpa using e);omega
  · have:=rule 1 (-1) (by rw [e];push_cast;ring);omega
  · rcases only _ e with at_l|at_h
    · rw [at_l] at two
      exact (not_lt_of_ge (W.single_partner only)) two
    · rw [at_h] at two
      exact (not_lt_of_ge (W.single_partner (l:=h) (h:=l) (fun j b=>(only j b).symm))) two

end Green28R19.Word
