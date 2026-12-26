import FourGaps109R
noncomputable section
open Polynomial Finset G103.Poly G104 G105
namespace G109Audit
variable {s t D i j u v : ℕ} {P : ZP}

theorem fivePos (hs : First s P) (bits : Bits P) (c : P.support.card=5) :
    ∃ i j l, s<i ∧ i<j ∧ j<l ∧ l<P.natDegree ∧ P=X^s+X^i+X^j+X^l+X^P.natDegree := by
  have mem : s ∈ P.support := mem_support_iff.mpr (hs.at_s.trans_ne one_ne_zero)
  have nz : P≠0 := fun e => by simp [e] at mem
  have top : P.natDegree ∈ P.support := mem_support_iff.mpr
    (show P.coeff P.natDegree≠0 from leadingCoeff_ne_zero.mpr nz)
  have bounds (x : ℕ) (h : x ∈ P.support) : s ≤ x ∧ x ≤ P.natDegree :=
    ⟨le_of_not_gt (fun e => (mem_support_iff.mp h) (hs.low x e)),
     le_natDegree_of_ne_zero (mem_support_iff.mp h)⟩
  have lt : s<P.natDegree := by
    by_contra! h
    have sub : P.support ⊆ ({s} : Finset ℕ) := by
      intro x hx
      exact mem_singleton.mpr (by have := bounds x hx;omega)
    have e := card_le_card sub
    rw [card_singleton,c] at e
    omega
  let A := (P.support.erase s).erase P.natDegree
  have three : A.card=3 := by
    dsimp [A]
    rw [card_erase_of_mem (mem_erase.mpr ⟨lt.ne',top⟩),card_erase_of_mem mem,c]
  have order : ∃ i j l, i<j ∧ j<l ∧ A=({i,j,l} : Finset ℕ) := by
    obtain ⟨a,b,c,h1,h2,h3,e⟩ := card_eq_three.mp three
    rcases lt_or_gt_of_ne h1 with ab|ba
    · rcases lt_or_gt_of_ne h3 with bc|cb
      · exact ⟨a,b,c,ab,bc,e⟩
      rcases lt_or_gt_of_ne h2 with ac|ca
      · exact ⟨a,c,b,ac,cb,by rw [e];ext; simp only [mem_insert,mem_singleton];tauto⟩
      exact ⟨c,a,b,ca,ab,by rw [e];ext; simp only [mem_insert,mem_singleton];tauto⟩
    rcases lt_or_gt_of_ne h2 with ac|ca
    · exact ⟨b,a,c,ba,ac,by rw [e];ext; simp only [mem_insert,mem_singleton];tauto⟩
    rcases lt_or_gt_of_ne h3 with bc|cb
    · exact ⟨b,c,a,bc,ca,by rw [e];ext; simp only [mem_insert,mem_singleton];tauto⟩
    exact ⟨c,b,a,cb,ba,by rw [e];ext; simp only [mem_insert,mem_singleton];tauto⟩
  obtain ⟨i,j,l,hij,hjl,eq⟩ := order
  have inner (x : ℕ) (h : x ∈ A) : s < x ∧ x < P.natDegree := by
    obtain ⟨d,k⟩ := mem_erase.mp h
    obtain ⟨e,m⟩ := mem_erase.mp k
    have := bounds x m
    omega
  have si := (inner i (by simp [eq])).1
  have ld := (inner l (by simp [eq])).2
  have iden : P.support = {s,i,j,l,P.natDegree} := by
    ext x
    have e : (x≠P.natDegree ∧ x≠s ∧ x∈P.support) ↔ x=i ∨ x=j ∨ x=l := by
      have q : x∈A ↔ x=i ∨ x=j ∨ x=l := by simp [eq]
      simpa [A] using q
    simp only [mem_insert,mem_singleton]
    by_cases a : x=s
    · subst x;simp [mem]
    by_cases b : x=P.natDegree
    · subst x;simp [top]
    simp [a,b] at e ⊢
    exact e
  have y : P=mask P.support := by
    ext k
    rw [mask_at]
    rcases bits k with a|a <;> simp [mem_support_iff,a]
  refine ⟨i,j,l,si,hij,hjl,ld,y.trans ?_⟩
  rw [iden,mask,sum_insert (by simp;omega),sum_insert (by simp;omega),
      sum_insert (by simp;omega),sum_insert (by simp;omega),sum_singleton]
  ring


/-- Below the centre D, a term at n records a distance D-n. -/
def paired (D n : ℕ) : ZP := X^n + X^(2*D-n)
def two (D x y : ℕ) := paired D x + paired D y
def outer (D x y g : ℕ) := two D x y + two D (x+g) (y+g)
def middle (D u v j k : ℕ) := two D u v + two D j k

theorem pairedMoment (n : ℕ) (lt : n<D) : lowMoment D (paired D n)=n := by
  rw [paired,low_add,low_pow,low_pow,if_pos lt,if_neg (by omega)]
  simp

def Starts (P : ZP) (n : ℕ) := (∀ k, k<n → P.coeff k=0) ∧ 0<P.coeff n

theorem begins {n : ℕ} (h : n<D) : Starts (paired D n) n := by
  constructor
  · intro k hk
    rw [paired,coeff_add,coeff_X_pow,coeff_X_pow]
    split_ifs <;> omega
  rw [paired,coeff_add,coeff_X_pow,coeff_X_pow]
  split_ifs <;> omega

theorem Starts.sum {Q : ZP} (A : Starts P i) (B : Starts Q j) :
    Starts (P+Q) (min i j) := by
  constructor
  · intro k hk
    rw [coeff_add,A.1 _ (by omega),B.1 _ (by omega),zero_add]
  rw [coeff_add]
  rcases lt_trichotomy i j with lt|rfl|gt
  · rw [min_eq_left lt.le,B.1 _ lt,add_zero];exact A.2
  · rw [min_self];exact add_pos A.2 B.2
  rw [min_eq_right gt.le,A.1 _ gt,zero_add];exact B.2

theorem Starts.same {Q : ZP} (A : Starts P i) (B : Starts Q j) (eq : P=Q) : i=j := by
  subst Q
  by_contra! neq
  rcases lt_or_gt_of_ne neq with h|h
  · exact A.2.ne' (B.1 _ h)
  exact B.2.ne' (A.1 _ h)

theorem two_start (a : i<D) (b : j<D) : Starts (two D i j) (min i j) :=
  (begins a).sum (begins b)
theorem two_comm (D i j : ℕ) : two D i j=two D j i := add_comm _ _
theorem outer_comm (D i j g : ℕ) : outer D i j g=outer D j i g := by
  rw [outer,outer,two_comm D i j,two_comm D (i+g) (j+g)]

end G109Audit
