import Encoding
import ThirdLeaves

noncomputable section
open Polynomial Green28 Green28R03 Std.Sat

namespace Green28R06

structure Normalized (A B : Poly) : Prop where
  ma : A.Monic
  mb : B.Monic
  ha : Nonneg A
  hb : Nonneg B
  bits : Binary (A*B)
  a0 : A.coeff 0=1
  b0 : B.coeff 0=1

theorem Normalized.ua {A B : Poly} (c : Normalized A B) : ∀ i, A.coeff i≤1 :=
  coeff_bound A B c.mb c.ha c.hb c.bits

theorem Normalized.ub {A B : Poly} (c : Normalized A B) : ∀ i, B.coeff i≤1 :=
  coeff_bound B A c.ma c.hb c.ha (by rw [mul_comm]; exact c.bits)

def meaning (A B : Poly) : Atom → Prop
  | .ap i => A.coeff i≠0
  | .au i => A.coeff i=1
  | .bp j => B.coeff j≠0
  | .bu j => B.coeff j=1
  | .fraction i => A.coeff i≠0 ∧ A.coeff i≠1
  | .pair i j => A.coeff i≠0 ∧ B.coeff j≠0

def LitOK (P : Atom → Prop) (l : Lit) : Prop := if l.2 then P l.1 else ¬P l.1
def ClauseOK (P : Atom → Prop) (cl : Clause) : Prop := ∃ l∈cl, LitOK P l
def FormOK (P : Atom → Prop) (cs : CNF Atom) : Prop := ∀ cl∈cs, ClauseOK P cl

@[simp] theorem lit_yes (P : Atom → Prop) (a : Atom) : LitOK P (yes a) ↔ P a := by simp [LitOK,yes]
@[simp] theorem lit_no (P : Atom → Prop) (a : Atom) : LitOK P (no a) ↔ ¬P a := by simp [LitOK,no]
@[simp] theorem clause_nil (P : Atom → Prop) : ¬ClauseOK P [] := by simp [ClauseOK]
@[simp] theorem clause_cons (P : Atom → Prop) (a : Lit) (l : Clause) :
    ClauseOK P (a::l) ↔ LitOK P a ∨ ClauseOK P l := by simp [ClauseOK]
@[simp] theorem clause_append (P : Atom → Prop) (l r : Clause) :
    ClauseOK P (l++r) ↔ ClauseOK P l ∨ ClauseOK P r := by
  simp [ClauseOK, or_and_right, exists_or]
@[simp] theorem form_nil (P : Atom → Prop) : FormOK P [] := by simp [FormOK]
@[simp] theorem form_cons (P : Atom → Prop) (c : Clause) (cs : CNF Atom) :
    FormOK P (c::cs) ↔ ClauseOK P c ∧ FormOK P cs := by simp [FormOK]
@[simp] theorem form_append (P : Atom → Prop) (l r : CNF Atom) :
    FormOK P (l++r) ↔ FormOK P l ∧ FormOK P r := by
  constructor
  · intro h
    exact ⟨fun c hc => h c (List.mem_append_left _ hc), fun c hc => h c (List.mem_append_right _ hc)⟩
  · rintro ⟨hl,hr⟩ c hc
    exact (List.mem_append.mp hc).elim (hl c) (hr c)

theorem form_bind {α : Type} {P : Atom → Prop} {ls : List α} {f : α → CNF Atom}
    (all : ∀ i∈ls, FormOK P (f i)) : FormOK P (ls.bind f) := by
  intro c mem
  obtain ⟨i,hi,hc⟩ := List.mem_bind.mp mem
  exact all i hi c hc

def typeOfWeight (x : ℝ) : Tag → Prop
  | .zero => x=0
  | .one => x=1
  | .frac => x≠0 ∧ x≠1

def Matches (A : Poly) (w : Word) : Prop := ∀ i∈w.enum, typeOfWeight (A.coeff i.1) i.2

private theorem block_word (P : Atom → Prop) (pos unit : Nat → Atom) (A : Poly)
    (hp : ∀ i, P (pos i) ↔ A.coeff i≠0) (hu : ∀ i, P (unit i) ↔ A.coeff i=1)
    (w : Word) : ClauseOK P (blockWord pos unit w) ↔ ¬Matches A w := by
  classical
  have tag (i : Nat) (t : Tag) : ClauseOK P (blockTag (pos i) (unit i) t) ↔ ¬typeOfWeight (A.coeff i) t := by
    cases t <;> simp [blockTag,typeOfWeight,hp,hu,not_and_or]
    tauto
  constructor
  · rintro ⟨l,hl,ok⟩ matchA
    obtain ⟨it,mem,ht⟩ := List.mem_bind.mp hl
    exact (tag it.1 it.2).1 ⟨l,ht,ok⟩ (matchA it mem)
  · intro fails
    unfold Matches at fails
    push_neg at fails
    obtain ⟨it,mem,bad⟩ := fails
    obtain ⟨l,hl,ok⟩ := (tag it.1 it.2).2 bad
    exact ⟨l,List.mem_bind.mpr ⟨it,mem,hl⟩,ok⟩

theorem profile_ok {A B : Poly} {w : Profile} (excluded : ¬(Matches A w.1 ∧ Matches B w.2)) :
    ClauseOK (meaning A B) (blockProfile w) := by
  classical
  simp only [blockProfile,clause_append]
  rw [block_word _ _ _ A (fun _ => Iff.rfl) (fun _ => Iff.rfl),
      block_word _ _ _ B (fun _ => Iff.rfl) (fun _ => Iff.rfl)]
  exact not_and_or.mp excluded

private theorem factor_ok (P : Atom → Prop) (pos unit : Nat → Atom) (A : Poly) {d : Nat}
    (hp : ∀ i, P (pos i) ↔ A.coeff i≠0) (hu : ∀ i, P (unit i) ↔ A.coeff i=1)
    (zero : A.coeff 0=1) (top : A.coeff d=1) : FormOK P (factorClauses pos unit d) := by
  simp only [factorClauses, form_append, form_cons, form_nil, clause_cons, clause_nil, or_false,
    lit_yes, and_true,hu,zero,top]
  intro cl h
  obtain ⟨i,_,rfl⟩ := List.mem_map.mp h
  simp only [clause_cons,lit_no,lit_yes,clause_nil,or_false,hu,hp]
  by_cases h : A.coeff i=1
  · exact Or.inr (h ▸ one_ne_zero)
  · exact Or.inl h

@[simp] theorem mem_row {m n h i : Nat} : i∈row m n h ↔ i≤m ∧ i≤h ∧ h-i≤n := by
  simp [row,Nat.lt_succ_iff]

private theorem row_ok {A B : Poly} (c : Normalized A B) {m n : Nat}
    (da : A.natDegree=m) (db : B.natDegree=n) (h : Nat) : FormOK (meaning A B) (rowClauses m n h) := by
  classical
  apply (form_append _ _ _).2
  constructor
  · apply form_bind
    intro i _
    simp [pairClauses, meaning, not_and_or]
    tauto
  apply form_bind
  intro i hi
  have ii := mem_row.mp hi
  let alt := (row m n h).filter fun j => decide (j≠i)
  have sole (ap : A.coeff i≠0) (bp : B.coeff (h-i)≠0)
      (none : ¬ ∃ j∈alt, A.coeff j≠0 ∧ B.coeff (h-j)≠0) :
      A.coeff i=1 ∧ B.coeff (h-i)=1 := by
    have eq := coeff_single_pair A B i (h-i) (by
      intro x y xy ax by'
      by_contra ne
      have xm := le_natDegree_of_ne_zero ax
      have yn := le_natDegree_of_ne_zero by'
      have hj : x∈alt := by
        simp only [alt,List.mem_filter,decide_eq_true_eq,mem_row]
        omega
      exact none ⟨x,hj,ax,(show h-x=y by omega) ▸ by'⟩)
    have unit := (c.bits (i+(h-i))).resolve_left (eq ▸ mul_ne_zero ap bp)
    exact one_pair (c.ha _) (c.hb _) (c.ua _) (c.ub _) (eq.symm ▸ unit)
  have alternatives : ClauseOK (meaning A B) (alt.map fun k => yes (.pair k (h-k))) ↔
      ∃ j∈alt, A.coeff j≠0 ∧ B.coeff (h-j)≠0 := by
    simp only [ClauseOK, List.mem_map, exists_exists_and_eq_and, lit_yes, meaning]
  have force : ¬(A.coeff i≠0 ∧ B.coeff (h-i)≠0) ∨
      (A.coeff i=1 ∧ B.coeff (h-i)=1) ∨ ClauseOK (meaning A B) (alt.map fun k => yes (.pair k (h-k))) := by
    by_cases present : A.coeff i≠0 ∧ B.coeff (h-i)≠0
    · by_cases extra : ∃ j∈alt, A.coeff j≠0 ∧ B.coeff (h-j)≠0
      · exact Or.inr (Or.inr (alternatives.2 extra))
      · exact Or.inr (Or.inl (sole present.1 present.2 extra))
    · exact Or.inl present
  apply (form_append _ _ _).2
  constructor
  · change FormOK _ [_ :: _ :: alt.map _, _ :: _ :: alt.map _]
    simp only [form_cons,form_nil,and_true,clause_cons,lit_yes,lit_no,meaning]
    tauto
  · intro cl mem
    obtain ⟨j,hj,rfl⟩ := List.mem_map.mp mem
    have jj := List.mem_filter.mp hj
    have jrow := mem_row.mp jj.1
    have ne : j≠i := of_decide_eq_true jj.2
    simp only [clause_cons,lit_yes,lit_no,clause_nil,or_false,meaning]
    by_contra! fail
    obtain ⟨au,bu,aj,bj⟩ := fail
    exact ne (unit_pair_unique A B c.ha c.hb c.bits i (h-i) j (h-j) au bu aj bj (by omega))

theorem normalized_model {A B : Poly} (c : Normalized A B) {m n : Nat}
    (da : A.natDegree=m) (db : B.natDegree=n) (bad : ¬Binary A) (ws : List Profile)
    (leaves : ∀ w∈ws, ¬(Matches A w.1 ∧ Matches B w.2)) :
    FormOK (meaning A B) (specification m n ws) := by
  classical
  simp only [specification,form_append,form_cons,form_nil,and_true]
  refine ⟨⟨⟨⟨⟨factor_ok _ _ _ A (fun _ => Iff.rfl) (fun _ => Iff.rfl) c.a0 (da ▸ c.ma.coeff_natDegree),
    factor_ok _ _ _ B (fun _ => Iff.rfl) (fun _ => Iff.rfl) c.b0 (db ▸ c.mb.coeff_natDegree)⟩,?_⟩,?_⟩,?_⟩,?_⟩
  · apply form_bind
    intro i _
    simp [fractionClauses,meaning,not_and_or]
    tauto
  · unfold Binary at bad
    push_neg at bad
    obtain ⟨i,nz,nu⟩ := bad
    have deg := le_natDegree_of_ne_zero nz
    exact ⟨yes (.fraction i), List.mem_map.mpr ⟨i,List.mem_range.mpr (by omega),rfl⟩,
      (lit_yes _ _).2 ⟨nz,nu⟩⟩
  · exact form_bind (fun h _ => row_ok c da db h)
  · intro cl mem
    obtain ⟨w,hw,rfl⟩ := List.mem_map.mp mem
    exact profile_ok (leaves w hw)

theorem model_eval {P : Atom → Prop} {f : CNF Atom} (h : FormOK P f) :
    ∃ assign : Atom → Bool, f.eval assign=true := by
  classical
  refine ⟨fun a => decide (P a), List.all_eq_true.mpr ?_⟩
  intro clause mem
  obtain ⟨⟨a,b⟩,hm,hl⟩ := h clause mem
  apply List.any_eq_true.mpr
  refine ⟨(a,b),hm,?_⟩
  cases b <;> simpa [LitOK] using hl

theorem normalized_fair_pair {A B : Poly} (c : Normalized A B) {m n : Nat}
    (da : A.natDegree=m) (db : B.natDegree=n) (ws : List Profile)
    (leaves : ∀ w∈ws, ¬(Matches A w.1 ∧ Matches B w.2))
    (unsat : (specification m n ws).Unsat) : Binary A ∧ Binary B := by
  classical
  have bits : Binary A := by
    by_contra bad
    obtain ⟨a,model⟩ := model_eval (normalized_model c da db bad ws leaves)
    rw [unsat a] at model
    contradiction
  exact ⟨bits,binary_cofactor B A c.ma bits c.hb c.ha (by rw [mul_comm]; exact c.bits)⟩

end Green28R06
