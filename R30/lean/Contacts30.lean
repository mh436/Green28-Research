import Prefix30

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29
namespace Green28R30

open Green28R22 Green28R13.Examples

theorem coeff_at_shift (A : Poly) (p i : ℕ) : (X^p*A).coeff (p+i)=A.coeff i := by
  rw [coeff_X_pow_mul',if_pos (by omega),show p+i-p=i by omega]

/-- Both complementary values occur, and the second occurs at the final
fractional index on the right. Neither constant term is prescribed. -/
theorem end_contacts {A B : Poly} {p r : ℕ} (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A)
    (hb : Nonneg B) (bits : Binary (A*B)) (lt : p<r) (two : fracs A={p,r}) :
    1-A.coeff p∈weightValues B ∧
    ∃ j∈fracs B, B.coeff j=1-A.coeff r ∧ ∀ k∈fracs B,k≤j := by
  obtain ⟨l,m,U,W,su,sw,H⟩:=split_lowest ma mb ha hb bits
  rw [←su,fracs_shift] at two
  have pos : p∈(fracs U).image (l+·):=by rw [two];simp
  have high : r∈(fracs U).image (l+·):=by rw [two];simp
  obtain ⟨x,hx,ex⟩:=mem_image.mp pos
  obtain ⟨y,hy,ey⟩:=mem_image.mp high
  have atEnd (i) (hi : i∈fracs U) : l+i=p ∨ l+i=r:=by
    have e : l+i∈(fracs U).image (l+·):=mem_image.mpr ⟨i,hi,rfl⟩
    rwa [two,mem_insert,mem_singleton] at e
  obtain ⟨t,tu,tw,et,lo,_⟩:=first_deficit H ⟨x,hx⟩
  obtain ⟨i,iu,j,jw,e,hi,hj⟩:=last_deficit H ⟨x,hx⟩
  have ep : l+t=p:=by have :=lo x hx;have :=atEnd t tu;omega
  have er : l+i=r:=by have :=hi y hy;have :=atEnd i iu;omega
  rw [←su,←sw,←ep,←er,coeff_at_shift,coeff_at_shift]
  constructor
  · refine mem_image.mpr ⟨m+t,?_,?_⟩
    · rw [fracs_shift];exact mem_image.mpr ⟨t,tw,rfl⟩
    rw [coeff_at_shift];linarith only [et]
  refine ⟨m+j,?_,?_,?_⟩
  · rw [fracs_shift];exact mem_image.mpr ⟨j,jw,rfl⟩
  · rw [coeff_at_shift];linarith only [e]
  intro k hk
  rw [fracs_shift] at hk
  obtain ⟨z,hz,rfl⟩:=mem_image.mp hk
  exact Nat.add_le_add_left (hj z hz) m

theorem two_decomp {A : Poly} {p r : ℕ} (lt : p<r) (two : fracs A={p,r}) :
    A=ofSet (units A)+monomial p (A.coeff p)+monomial r (A.coeff r) := by
  have hp:=(mem_fracs.mp (show p∈fracs A by rw [two];simp)).2
  have hr:=(mem_fracs.mp (show r∈fracs A by rw [two];simp)).2
  ext i
  rw [coeff_add,coeff_add,ofSet_coeff,coeff_monomial,coeff_monomial]
  by_cases a : p=i
  · subst i;simp [mem_units,hp,lt.ne']
  by_cases b : r=i
  · subst i;simp [mem_units,hr,lt.ne]
  by_cases z : A.coeff i=0
  · simp [mem_units,z,a,b]
  have o : A.coeff i=1:=by
    by_contra h
    have e:=mem_fracs.mpr ⟨z,h⟩
    rw [two,mem_insert,mem_singleton] at e
    exact e.elim (Ne.symm a) (Ne.symm b)
  simp [mem_units,o,a,b]

theorem slot_in (B : Poly) (d i : ℕ) : slot B d i ∈ coeffSpan B := by
  unfold slot
  split
  · exact inSpan B _
  exact (coeffSpan B).zero_mem

theorem shifted_row {A B : Poly} {p r : ℕ} (mb : B.Monic) (bits : Binary (A*B))
    (lt : p<r) (two : fracs A={p,r}) (i : ℕ) :
    A.coeff p*B.coeff i + A.coeff r*slot B (r-p) i ∈ coeffSpan B := by
  have eq : (A*B).coeff (p+i)=(∑j∈units A,slot B j (p+i))+
      A.coeff p*slot B p (p+i)+A.coeff r*slot B r (p+i):=by
    conv_lhs => rw [two_decomp lt two]
    simp only [ofSet,←C_mul_X_pow_eq_monomial,add_mul,Finset.sum_mul,
      coeff_add,finset_sum_coeff,mul_assoc,coeff_C_mul,slot,coeff_X_pow_mul']
  have lead : slot B p (p+i)=B.coeff i:=by simp [slot]
  have lag : slot B r (p+i)=slot B (r-p) i:=by
    rw [slot,slot,show p+i-r=i-(r-p) by omega]
    split_ifs <;> first | rfl | omega
  have total : (A*B).coeff (p+i)∈coeffSpan B:=by
    rcases bits (p+i) with h|h
    · rw [h];exact (coeffSpan B).zero_mem
    rw [h];exact span_one mb
  rw [eq,lead,lag,add_assoc] at total
  have part : (∑ j∈units A,slot B j (p+i))∈coeffSpan B:=
    (coeffSpan B).sum_mem (fun j _ => slot_in _ j _)
  exact ((coeffSpan B).add_mem_iff_right part).mp total

theorem complement_row {A B : Poly} {p r : ℕ} (mb : B.Monic) (bits : Binary (A*B))
    (lt : p<r) (two : fracs A={p,r}) (i : ℕ) :
    (1-A.coeff p)*B.coeff i+(1-A.coeff r)*slot B (r-p) i ∈ coeffSpan B := by
  have h:=(coeffSpan B).sub_mem ((coeffSpan B).add_mem (inSpan B i) (slot_in B (r-p) i))
    (shifted_row mb bits lt two i)
  convert h using 1
  ring

end Green28R30
