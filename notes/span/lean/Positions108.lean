import Labels108
noncomputable section
open Polynomial Finset G103.Poly G103.Label G104 G105 G106Audit
namespace G108
variable {H L : Finset ℤ} {l r i j : ℤ} {a : ℝ} {B : RP}

def Endpoints (S : Finset ℤ) (l r : ℤ) : Prop :=
  l∈S ∧ r∈S ∧ ∀ x∈S, l≤x ∧ x≤r

theorem edges (S : Finset ℤ) (h : S.Nonempty) : Endpoints S (S.min' h) (S.max' h) :=
  ⟨min'_mem _ _,max'_mem _ _,fun x hx => ⟨min'_le _ x hx,le_max' _ x hx⟩⟩

def Bounds (D S p q : ℕ) : Prop :=
  0<p ∧ p<q ∧ 2*q≤3*p ∧ D=p+q+S ∧ 4*q+5≤D ∧ D+7≤2*S

def Condition (a : ℝ) (m k : ℕ) : Prop :=
  ¬ Nonempty (G103.Algebra.ArrayProof a m k ℕ)

theorem by_count (ha : G103.Root a) {m k : ℕ} (kp : 0<k) (slope : 4*k≤3*m) :
    Condition a m k := by
  rintro ⟨u⟩
  exact G103.Algebra.high_slope ha u kp slope

theorem positions (main : Endpoints (H ∪ L) l r) (light : Endpoints L i j)
    (c : Input a (indic l H) (indic l L) B) (deg : (minpoly ℚ a).natDegree=3)
    (ban : Condition a H.card L.card) :
    l∈H ∧ r∈H ∧ Bounds (off l r) (off i j) (min (off l i) (off j r)) (max (off l i) (off j r)) := by
  have lo : ∀ x∈H, l≤x := fun _ h => (main.2.2 _ (mem_union.mpr (.inl h))).1
  have hi : ∀ x∈H, x≤r := fun _ h => (main.2.2 _ (mem_union.mpr (.inl h))).2
  have lv : ∀ x∈L, l≤x := fun _ h => (main.2.2 _ (mem_union.mpr (.inr h))).1
  have tv : ∀ x∈L, x≤r := fun _ h => (main.2.2 _ (mem_union.mpr (.inr h))).2
  have lm : l∈H := by
    rcases mem_union.mp main.1 with h|h
    · exact h
    have f := first_mask h
    rw [c.v] at f;contradiction
  have rm : r∈H := by
    rcases mem_union.mp main.2.1 with h|h
    · exact h
    have v := c.dv
    rw [deg_mask h tv] at v
    have u : (indic l H).natDegree≤off l r := by
      apply G103.mask_le
      intro n hn
      obtain ⟨x,hx,rfl⟩ := mem_image.mp hn
      exact Int.toNat_le_toNat (sub_le_sub_right (hi x hx) l)
    omega
  have dv := deg_mask light.2.1 (fun _ h => (light.2.2 _ h).2) l
  have du := deg_mask rm hi l
  have e := c.dv
  have a1 := off_cast (lv _ light.1)
  have a2 := off_cast (lv _ light.2.1)
  have a3 := off_cast (tv _ light.2.1)
  have a4 := off_cast (lo _ rm)
  have a5 := off_cast (light.2.2 _ light.2.1).1
  have ht : First (off j r) (reflect (indic l H).natDegree (indic l L)) := by
    obtain ⟨t,b⟩ := existsFirst c.reverse.hv c.reverse.v c.reverse.nv
    have w := gapTop c.hv c.nv c.dv.le b
    rwa [show off j r=t by omega]
  have hs : First (off l i) (indic l L) := by
    have val : (indic l L).coeff (off l i)=1 := by
      rw [indic,mask_at,if_pos (show off l i ∈ shifts l L from mem_image_of_mem _ light.1)]
    refine ⟨Nat.pos_of_ne_zero (fun f => ?_),val,?_⟩
    · rw [f,c.v] at val;contradiction
    intro n hn
    rw [indic,mask_at,if_neg]
    intro v
    have h := (light.2.2 _ ((at_label lv n).mp v)).1
    omega
  refine ⟨lm,rm,?_⟩
  rcases alternative c deg hs ht with w|u
  · obtain ⟨p,q,f,d,_,g,b⟩ := w
    unfold Bounds
    exact ⟨p,q,f,by omega,by omega,by omega⟩
  rw [G103.Label.count lo,G103.Label.count lv] at u
  exact (ban u).elim
end G108
