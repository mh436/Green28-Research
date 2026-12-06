import SingleResults21

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21
namespace Green28R22

/-- A polynomial in the actual real u of degree at most k with specified kth coefficient. -/
def Rep (u : ℝ) (k : ℕ) (c : ℤ) (v : ℝ) : Prop :=
  ∃ f : ℤ[X], f.natDegree≤k ∧ f.coeff k=c ∧ aeval u f=v

theorem rep_zero (u : ℝ) (k : ℕ) : Rep u k 0 0:=⟨0,by simp,by simp,by simp⟩

theorem rep_integer (u : ℝ) {k : ℕ} (hk : 0<k) (z : ℤ) : Rep u k 0 (z:ℝ):=
  ⟨C z,by simp,by rw [coeff_C,if_neg (by omega)],by simp⟩

theorem rep_bit (u : ℝ) {k : ℕ} (hk : 0<k) {v : ℝ} (b : v=0 ∨ v=1) : Rep u k 0 v:=by
  rcases b with rfl|rfl
  · exact rep_zero _ _
  · simpa using rep_integer u hk 1

theorem rep_add {u v w : ℝ} {k : ℕ} {a b : ℤ} (p : Rep u k a v) (q : Rep u k b w) :
    Rep u k (a+b) (v+w):=by
  obtain ⟨f,df,cf,z⟩:=p
  obtain ⟨g,dg,cg,y⟩:=q
  exact ⟨f+g,natDegree_add_le_of_degree_le df dg,by rw [coeff_add,cf,cg],by rw [map_add,z,y]⟩

theorem rep_sub {u v w : ℝ} {k : ℕ} {a b : ℤ} (p : Rep u k a v) (q : Rep u k b w) :
    Rep u k (a-b) (v-w):=by
  obtain ⟨f,df,cf,z⟩:=p
  obtain ⟨g,dg,cg,y⟩:=q
  refine ⟨f-g,?_,by rw [coeff_sub,cf,cg],by rw [map_sub,z,y]⟩
  rw [sub_eq_add_neg];exact natDegree_add_le_of_degree_le df ((natDegree_neg g).le.trans dg)

theorem rep_sum {ι : Type*} {u : ℝ} {k : ℕ} (s : Finset ι) (f : ι→ℝ)
    (each : ∀i∈s,Rep u k 0 (f i)) : Rep u k 0 (∑i∈s,f i):=by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using rep_zero u k
  | @insert i s ne ih =>
    rw [sum_insert ne]
    simpa only [zero_add] using rep_add (each i (mem_insert_self _ _)) (ih (fun j hj=>each j (mem_insert_of_mem hj)))

theorem rep_raise {u v : ℝ} {k : ℕ} {a : ℤ} (p : Rep u k a v) : Rep u (k+1) a (u*v):=by
  obtain ⟨f,df,cf,val⟩:=p
  exact ⟨X*f,natDegree_mul_le.trans (by rw [natDegree_X];omega),by simpa only [coeff_X_mul] using cf,by rw [map_mul,aeval_X,val]⟩

theorem rep_lift {u v : ℝ} {k l : ℕ} {a : ℤ} (p : Rep u k a v) (kl : k<l) : Rep u l 0 v:=by
  obtain ⟨f,df,_,val⟩:=p
  exact ⟨f,df.trans kl.le,coeff_eq_zero_of_natDegree_lt (df.trans_lt kl),val⟩

theorem rep_unique {u v : ℝ} {k : ℕ} {a b : ℤ} (hi : IsIntegral ℤ u)
    (small : k<(minpoly ℤ u).natDegree) (p : Rep u k a v) (q : Rep u k b v) : a=b:=by
  obtain ⟨f,df,cf,val⟩:=p
  obtain ⟨g,dg,cg,w⟩:=q
  have zero : aeval u (f-g)=0:=by rw [map_sub,val,w,sub_self]
  have dvd:=minpoly.isIntegrallyClosed_dvd hi zero
  have same : f-g=0:=by
    by_contra nz
    have d:=natDegree_le_of_dvd dvd nz
    have cap : (f-g).natDegree≤k:=by rw [sub_eq_add_neg];exact natDegree_add_le_of_degree_le df ((natDegree_neg g).le.trans dg)
    omega
  rw [←cf,←cg,sub_eq_zero.mp same]

def slot (B : Poly) (p j : ℕ) : ℝ:=if p≤j then B.coeff (j-p) else 0

theorem triangular_row {A B : Poly} {t : ℕ} (S : Single A B t) (j : ℕ) :
    B.coeff j=(A*B).coeff j-A.coeff t*slot B t j-∑ p∈(units A).erase 0,slot B p j := by
  have eq : (A*B).coeff j=(∑p∈units A,slot B p j)+A.coeff t*slot B t j:=by
    conv_lhs => rw [S.decomposition]
    simp only [Green28R13.Examples.ofSet,←C_mul_X_pow_eq_monomial,add_mul,Finset.sum_mul,
      coeff_add,finset_sum_coeff,mul_assoc,coeff_C_mul,slot,coeff_X_pow_mul']
  have e:=sum_erase_add (units A) (fun p=>slot B p j) (mem_units.mpr S.a0)
  dsimp only at e
  rw [show slot B 0 j=B.coeff j by simp [slot]] at e
  linarith only [e,eq]

theorem earlier_rep {A B : Poly} {t : ℕ} (S : Single A B t) (j k : ℕ) (low : j<k*t) :
    Rep (A.coeff t) k 0 (B.coeff j):=by
  induction j using Nat.strong_induction_on generalizing k with
  | h j ih =>
    cases k with
    | zero => simp at low
    | succ k =>
      rw [triangular_row S j]
      have sum:=rep_sum (u:=A.coeff t) (k:=k+1) ((units A).erase 0) (fun p=>slot B p j) (by
        intro p hp
        change Rep (A.coeff t) (k+1) 0 (slot B p j)
        have pos:=Nat.pos_of_ne_zero (mem_erase.mp hp).1
        by_cases fit : p≤j
        · rw [slot,if_pos fit];exact ih (j-p) (by omega) (k+1) (by omega)
        · rw [slot,if_neg fit];exact rep_zero _ _)
      have center : Rep (A.coeff t) (k+1) 0 (A.coeff t*slot B t j):=by
        by_cases fit : t≤j
        · rw [slot,if_pos fit]
          apply rep_raise
          have gt:=S.ends.1
          rw [Nat.succ_mul] at low
          exact ih (j-t) (by omega) k (by omega)
        · simp [slot,fit,rep_zero]
      simpa only [sub_zero] using rep_sub (rep_sub (rep_bit _ (Nat.zero_lt_succ k) (S.bits j)) center) sum

end Green28R22
