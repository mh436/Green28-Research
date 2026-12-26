import Three105
noncomputable section
open Polynomial Finset G103.Poly G104 G105
namespace G109Audit
variable {s t D i j u v : ℕ} {P : ZP}

theorem fourPos (hs : First s P) (bits : Bits P) (c : P.support.card=4) :
    ∃ i j, s<i ∧ i<j ∧ j<P.natDegree ∧ P=X^s+X^i+X^j+X^P.natDegree := by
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
  have two : A.card=2 := by
    dsimp [A]
    rw [card_erase_of_mem (mem_erase.mpr ⟨lt.ne',top⟩),card_erase_of_mem mem,c]
  have order : ∃ i j, i<j ∧ A=({i,j} : Finset ℕ) := by
    obtain ⟨i,j,neq,e⟩ := card_eq_two.mp two
    rcases lt_or_gt_of_ne neq with h|h
    · exact ⟨i,j,h,e⟩
    · exact ⟨j,i,h,e.trans (pair_comm _ _)⟩
  obtain ⟨i,j,hij,eq⟩ := order
  have inner (x : ℕ) (h : x ∈ A) : s < x ∧ x < P.natDegree := by
    obtain ⟨d,k⟩ := mem_erase.mp h
    obtain ⟨e,m⟩ := mem_erase.mp k
    have := bounds x m
    omega
  have si := (inner i (by simp [eq])).1
  have jd := (inner j (by simp [eq])).2
  have iden : P.support = {s,i,j,P.natDegree} := by
    ext x
    have e : (x≠P.natDegree ∧ x≠s ∧ x∈P.support) ↔ x=i ∨ x=j := by
      have q : x∈A ↔ x=i ∨ x=j := by simp [eq]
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
  refine ⟨i,j,si,hij,jd,y.trans ?_⟩
  rw [iden,mask,sum_insert (by simp;omega),sum_insert (by simp;omega),
      sum_insert (by simp;omega),sum_singleton]
  ring

def lowMoment (D : ℕ) (P : ZP) : ℤ :=
  ∑ n ∈ range D, P.coeff n * (n:ℤ)
theorem low_add (D : ℕ) (P Q : ZP) :
    lowMoment D (P+Q)=lowMoment D P+lowMoment D Q := by
  simp [lowMoment,coeff_add,add_mul,sum_add_distrib]
theorem low_pow (D n : ℕ) : lowMoment D (X^n)=if n<D then n else 0 := by
  simp [lowMoment,coeff_X_pow,ite_mul,eq_comm]

theorem moment4 (h1 : s<i) (h2 : i<j) (h3 : j<D-t) :
    lowMoment D ((X^s+X^i+X^j+X^(D-t)) *
      reflect D (X^s+X^i+X^j+X^(D-t))) =
      3*(D:ℤ)+3*((s:ℤ)+t)+i-j := by
  rw [reflect_add,reflect_add,reflect_add,monoRef (by omega),monoRef (by omega),
      monoRef (by omega),monoRef (by omega),Nat.sub_sub_self (by omega)]
  simp only [add_mul,mul_add,←pow_add,low_add,low_pow]
  simp only [if_pos (show s+(D-i)<D by omega),if_pos (show s+(D-j)<D by omega),
    if_pos (show s+t<D by omega),if_pos (show i+(D-j)<D by omega),
    if_pos (show i+t<D by omega),if_pos (show j+t<D by omega),
    if_neg (show ¬s+(D-s)<D by omega),if_neg (show ¬i+(D-s)<D by omega),
    if_neg (show ¬i+(D-i)<D by omega),if_neg (show ¬j+(D-s)<D by omega),
    if_neg (show ¬j+(D-i)<D by omega),if_neg (show ¬j+(D-j)<D by omega),
    if_neg (show ¬D-t+(D-s)<D by omega),if_neg (show ¬D-t+(D-i)<D by omega),
    if_neg (show ¬D-t+(D-j)<D by omega),if_neg (show ¬D-t+t<D by omega)]
  omega

theorem product4 (h1 : s<i) (h2 : i<j) (h3 : j<D-t) :
    (X^s+X^i+X^j+X^(D-t) : ZP) * reflect D (X^s+X^i+X^j+X^(D-t)) =
      (X^(s+t) + X^(D+(D-s-t)) + 4*X^D + X^(D+(j-i)) + X^(D-(j-i))) +
      ((1+X^(j-i))*(1+X^(D-s-t))) * (X^(i+t)+X^(s+(D-j))) := by
  rw [reflect_add,reflect_add,reflect_add,monoRef (by omega),monoRef (by omega),
      monoRef (by omega),monoRef (by omega),Nat.sub_sub_self (by omega)]
  simp only [add_mul,mul_add,one_mul,mul_one,←pow_add]
  simp only [show s+(D-s)=D by omega,show i+(D-i)=D by omega,show j+(D-j)=D by omega,
    show D-t+t=D by omega,show D-t+(D-s)=D+(D-s-t) by omega,
    show j+(D-i)=D+(j-i) by omega,show i+(D-j)=D-(j-i) by omega,
    show D-s-t+(i+t)=i+(D-s) by omega,show D-s-t+(s+(D-j))=D-t+(D-j) by omega,
    show j-i+(i+t)=j+t by omega,show j-i+(s+(D-j))=s+(D-i) by omega,
    show j-i+(D-s-t)+(i+t)=j+(D-s) by omega,
    show j-i+(D-s-t)+(s+(D-j))=D-t+(D-i) by omega]
  ring
end G109Audit
