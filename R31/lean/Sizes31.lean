import Fibers31
import Deficit27
import FoldCompat27

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17 Green28R27 Green28R29
namespace Green28R31

def Side (X U : Finset ℕ) : Prop :=
  U⊆X ∧ 0∈U ∧ (∃ t∈U, ∀ i∈X, i≤t) ∧ 2≤(X \ U).card

def Sizes (r c s : ℕ) : Prop :=
  19≤s ∧ s≤23 ∧ 4≤r ∧ r≤c ∧ 2*r+c≤s+2 ∧ 11≤r+c ∧ (21≤s → 12≤r+c)

def Candidate (X Y U V : Finset ℕ) : Prop :=
  Side X U ∧ Side Y V ∧ Sizes X.card Y.card (occupied X Y).card ∧
    ∀ i∈X, ∀ j∈Y, (i∈U ∧ j∈V) ↔ cells X Y (i+j)={(i,j)}

theorem large_side {P : Poly} (ma : P.Monic) (one : P.coeff 0=1) (bad : ¬Binary P)
    (different : (fracs P).card≠1) :
    Side P.support (units P) ∧ 4≤P.support.card ∧ 2≤(fracs P).card := by
  unfold Binary at bad
  push_neg at bad
  obtain ⟨i,nz,ne⟩:=bad
  have many : 2≤(fracs P).card:=by
    have h:=card_pos.mpr (show (fracs P).Nonempty from ⟨i,mem_fracs.mpr ⟨nz,ne⟩⟩)
    omega
  have pos : 0<P.natDegree:=by
    have :=le_natDegree_of_ne_zero nz
    have other : i≠0:=fun e=>ne (e ▸ one)
    omega
  have low : 0∈units P:=mem_units.mpr one
  have high : P.natDegree∈units P:=mem_units.mpr ma.coeff_natDegree
  have two : 2≤(units P).card:=one_lt_card.mpr ⟨0,low,P.natDegree,high,pos.ne⟩
  have e : P.support \ units P=fracs P:=by
    ext j
    rw [mem_sdiff,mem_units,mem_fracs,mem_support_iff]
  refine ⟨⟨filter_subset _ _,low,⟨_,high,fun _ h=>le_natDegree_of_ne_zero (mem_support_iff.mp h)⟩,
    e.symm ▸ many⟩,?_,many⟩
  have :=split_card P
  omega

theorem orientation_bound {A B : Poly} (H : Normalized A B) (na : ¬Binary A)
    (order : A.support.card≤B.support.card) :
    2*A.support.card+B.support.card≤(A*B).support.card+2 := by
  have none : A.natDegree≠B.natDegree:=by
    intro e
    have zero:=unit_pair_unique A B H.ha H.hb H.bits A.natDegree 0 0 B.natDegree
      H.ma.coeff_natDegree H.b0 (H.a0 ▸ one_ne_zero) (H.mb.coeff_natDegree ▸ one_ne_zero) (by omega)
    apply na
    intro i
    by_cases iz : i=0
    · exact Or.inr (iz ▸ H.a0)
    exact Or.inl (coeff_eq_zero_of_natDegree_lt (by omega))
  rcases lt_or_gt_of_ne none with h|h
  · have rev : Normalized B A:=⟨H.mb,H.ma,H.hb,H.ha,by rw [mul_comm];exact H.bits,H.b0,H.a0⟩
    have :=Fold.normalized_diameter rev h
    rw [mul_comm B A] at this
    omega
  have :=Fold.normalized_diameter H h
  omega

theorem mass_threshold {A B : Poly} (H : Normalized A B)
    (a : 2≤(fracs A).card) (b : 2≤(fracs B).card) (big : 21≤(A*B).support.card) :
    12≤A.support.card+B.support.card := by
  by_contra! small
  have bound : (A.support.card:ℝ)+(B.support.card:ℝ)≤11:=by
    exact_mod_cast (show A.support.card+B.support.card≤11 by omega)
  have upper : A.eval 1+B.eval 1≤9:=by linarith [combined_deficit H a b]
  have nn (P : Poly) (nonneg : Nonneg P) : 0≤P.eval 1:=by
    rw [eval_weights]
    exact add_nonneg (Nat.cast_nonneg _) (sum_nonneg (fun i _=>nonneg i))
  have sq:=mul_self_le_mul_self (add_nonneg (nn A H.ha) (nn B H.hb)) upper
  have low : (21:ℝ)≤(A*B).support.card:=by exact_mod_cast big
  rw [binary_mass H.bits,Polynomial.eval_mul] at low
  nlinarith only [low,sq,sq_nonneg (A.eval 1-B.eval 1)]

theorem extract_candidate {A B : Poly} (H : Normalized A B) (na : ¬Binary A) (nb : ¬Binary B)
    (order : A.support.card≤B.support.card) (lo : 19≤(A*B).support.card)
    (hi : (A*B).support.card≤23) :
    Candidate A.support B.support (units A) (units B) := by
  obtain ⟨x,y⟩:=no_single_through_25 H.ma H.mb H.ha H.hb H.bits (by omega)
  rw [strict_eq H.mb H.ha H.hb H.bits] at x
  rw [strict_eq H.ma H.hb H.ha (by rw [mul_comm];exact H.bits : Binary (B*A))] at y
  obtain ⟨left,low,a⟩:=large_side H.ma H.a0 na x
  obtain ⟨right,_,b⟩:=large_side H.mb H.b0 nb y
  refine ⟨left,right,?_,fun _ u _ v => unit_iff_single H u v⟩
  rw [occupied_eq H.ha H.hb]
  exact ⟨lo,hi,low,order,orientation_bound H na order,eleven_inputs H a b,mass_threshold H a b⟩

end Green28R31
