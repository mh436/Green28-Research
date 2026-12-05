import CentralCheck
import RealEncoding

noncomputable section
open Polynomial Green28 Green28R03 Green28R06

namespace Green28R12

/-- All positive positions are represented. The two implications in sums are needed
in different directions by the uniqueness and unit-conflict rules. -/
structure Table (A B : Poly) where
  idx : Nat → Nat
  sa : Nat → Prop
  sb : Nat → Prop
  coverA : ∀ n, A.coeff n ≠ 0 → ∃ i, sa i ∧ idx i=n
  coverB : ∀ n, B.coeff n ≠ 0 → ∃ j, sb j ∧ idx j=n
  injA : ∀ k i, sa k → sa i → idx k=idx i → k=i
  sums : ∀ i j k l, sa i → sb j → sa k → sb l → (idx k+idx l=idx i+idx j ↔ k+l=i+j)
  gap : ∀ i j, sa i → sb j → A.coeff (idx i)≠0 → B.coeff (idx j)≠0 → 27<i+j → i+j<38 → False

variable {A B : Poly}

def Table.model (t : Table A B) (c : Normalized A B) : Model where
  a i := t.sa i ∧ A.coeff (t.idx i)≠0
  b j := t.sb j ∧ B.coeff (t.idx j)≠0
  ua i := t.sa i ∧ A.coeff (t.idx i)=1
  ub j := t.sb j ∧ B.coeff (t.idx j)=1
  gap i j ai bj := t.gap i j ai.1 bj.1 ai.2 bj.2
  single i j ai bj only := by
    have mul := coeff_single_pair A B (t.idx i) (t.idx j) (by
      intro n m eq an bm
      obtain ⟨k,sk,rfl⟩ := t.coverA n an
      obtain ⟨l,sl,rfl⟩ := t.coverB m bm
      exact congrArg t.idx (only k l ⟨sk,an⟩ ⟨sl,bm⟩ ((t.sums i j k l ai.1 bj.1 sk sl).1 eq)))
    have nonzero := nonzero_sum A B c.ha c.hb ai.2 bj.2
    have unit := mul.symm.trans ((c.bits _).resolve_left nonzero)
    obtain ⟨oneA,oneB⟩ := one_pair (c.ha _) (c.hb _) (c.ua _) (c.ub _) unit
    exact ⟨⟨ai.1,oneA⟩,⟨bj.1,oneB⟩⟩
  clash i j k l ai bj ak bl eq := t.injA k i ak.1 ai.1
    (unit_pair_unique A B c.ha c.hb c.bits (t.idx i) (t.idx j) (t.idx k) (t.idx l)
      ai.2 bj.2 ak.2 bl.2 ((t.sums i j k l ai.1 bj.1 ak.1 bl.1).2 eq))

/-- A coefficient of the original polynomial has at most one positive ordered pair. -/
def SingleSums (A B : Poly) : Prop :=
  ∀ i j k l, A.coeff i≠0 → B.coeff j≠0 → A.coeff k≠0 → B.coeff l≠0 → k+l=i+j → k=i

theorem Table.single_sums (t : Table A B) (c : Normalized A B) (unique : Unique (t.model c)) :
    SingleSums A B := by
  intro n m v w an bm av bw eq
  obtain ⟨i,ai,rfl⟩ := t.coverA n an
  obtain ⟨j,bj,rfl⟩ := t.coverB m bm
  obtain ⟨k,ak,rfl⟩ := t.coverA v av
  obtain ⟨l,bl,rfl⟩ := t.coverB w bw
  exact congrArg t.idx (unique i j k l ⟨ai,an⟩ ⟨bj,bm⟩ ⟨ak,av⟩ ⟨bl,bw⟩
    ((t.sums i j k l ai bj ak bl).1 eq))

theorem binary_of_single_sums (c : Normalized A B) (sing : SingleSums A B) : Binary A ∧ Binary B := by
  suffices bb : Binary B from ⟨binary_cofactor A B c.mb bb c.ha c.hb c.bits,bb⟩
  intro j
  by_cases z : B.coeff j=0
  · exact Or.inl z
  have eq := coeff_single_pair A B 0 j (fun k l kl ak bl =>
    sing 0 j k l (c.a0.trans_ne one_ne_zero) z ak bl kl)
  simpa only [eq,c.a0,one_mul] using c.bits (0+j)

end Green28R12
