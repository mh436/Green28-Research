import Sizes37
import Catalog37

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17
open Green28R27 Green28R28 Green28R29 Green28R31
namespace Green28R37

def family : List Pattern := catalog ++ extra

theorem closed {p : Pattern} (hp : p∈family) : Impossible p := by
  rcases List.mem_append.mp hp with a|b
  · exact catalog_closed a
  exact extra_closed b

/-- Only geometry and whole-row renaming. No coefficients or degree cutoff. -/
def Covers (s : ℕ) : Prop :=
  ∀ X Y U V : Finset ℕ, Diagram X Y U V → (occupied X Y).card=s →
    ∃ p∈family, Occurs X Y U V p

def Hole (r c s : ℕ) : Prop :=
  Window r c s ∧ ∃ X Y U V : Finset ℕ,
    X.card=r ∧ Y.card=c ∧ (occupied X Y).card=s ∧ Diagram X Y U V ∧
    ∀ p∈family, ¬Occurs X Y U V p

/-- Unconditional: every actual nonbinary factorization in the new window
    would have to miss the entire combined family. -/
theorem missed {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (lo : 24≤(A*B).support.card) (hi : (A*B).support.card≤25)
    (bad : ¬(Binary A ∧ Binary B)) :
    Hole (min A.support.card B.support.card) (max A.support.card B.support.card)
      (A*B).support.card := by
  obtain ⟨P,Q,H,np,nq,l,r,eq⟩ := arranged ma mb ha hb bits bad
  have sorted : P.support.card≤Q.support.card := by rw [l,r]; exact min_le_max
  rw [←eq] at lo hi
  have dg := actual H np nq sorted lo hi
  have bound := dg.2.2.1
  have sz := congrArg Finset.card (occupied_eq H.ha H.hb)
  rw [sz,l,r,eq] at bound
  refine ⟨bound,P.support,Q.support,units P,units Q,l,r,sz.trans eq,dg,?_⟩
  intro w member hit
  exact realize H hit (closed member)

theorem outside {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (lo : 24≤(A*B).support.card) (hi : (A*B).support.card≤25)
    (out : ¬ Window (min A.support.card B.support.card)
      (max A.support.card B.support.card) (A*B).support.card) :
    Binary A ∧ Binary B := by
  by_contra bad
  exact out (missed ma mb ha hb bits lo hi bad).1

theorem fair_at (F : Poly) (bits : Binary F) (lo : 24≤F.support.card)
    (hi : F.support.card≤25) (geo : Covers F.support.card) : Fair F := by
  intro A B ma mb ha hb eq
  subst F
  by_contra bad
  obtain ⟨_,X',Y,U,V,_,_,c,d,miss⟩ := missed ma mb ha hb bits lo hi bad
  obtain ⟨w,l,r⟩ := geo X' Y U V d c
  exact miss w l r

end Green28R37
