import TopDegree24
import ParityWords24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R24
namespace Green28R25

/-- Two consecutive coordinates of an integer representative, evaluated at the actual u. -/
def PairRep (u : ℝ) (k : ℕ) (lo top : ℤ) (v : ℝ) : Prop :=
  ∃f:ℤ[X],f.natDegree≤k+1 ∧ f.coeff k=lo ∧ f.coeff (k+1)=top ∧ aeval u f=v

theorem PairRep.high {u v : ℝ} {k : ℕ} {l c : ℤ} (h : PairRep u k l c v) : Rep u (k+1) c v := by
  obtain ⟨f,d,_,t,e⟩:=h
  exact ⟨f,d,t,e⟩

theorem PairRep.drop {u v : ℝ} {k : ℕ} {l : ℤ} (h : PairRep u k l 0 v) : Rep u k l v := by
  obtain ⟨f,d,c,t,e⟩:=h
  exact ⟨f,natDegree_le_iff_coeff_eq_zero.mpr (by
    intro j hj
    by_cases eq : j=k+1
    · simpa only [eq] using t
    exact coeff_eq_zero_of_natDegree_lt (by omega)),c,e⟩

theorem PairRep.compare {u v w : ℝ} {k : ℕ} {l l' c c' : ℤ} (hi : IsIntegral ℤ u)
    (kn : k+1<(minpoly ℤ u).natDegree) (x : PairRep u k l c v) (y : PairRep u k l' c' w)
    (eq : v=w) : l=l' := by
  obtain ⟨f,d,a,_,e⟩:=x
  obtain ⟨g,d',a',_,e'⟩:=y
  have pol:=polynomial_unique hi (d.trans_lt kn) (d'.trans_lt kn) (e.trans (eq.trans e'.symm))
  exact a.symm.trans ((congrArg (fun Q:ℤ[X]=>Q.coeff k) pol).trans a')

theorem paired_row {A B : Poly} {r N : ℕ} {I : ℤ[X]} (S : Single A B r)
    (inv : InverseAt (unitMask A) I N) (k j : ℕ) (rangeJ : j<2*r) (fit : k*r+j<N) :
    let G:=I*actualWord A B
    PairRep (A.coeff r) k ((-1:ℤ)^k*(I^k*G).coeff j)
      ((-1:ℤ)^(k+1)*atZ (I^(k+1)*G) ((j:ℤ)-r)) (B.coeff (k*r+j)) := by
  let F:=actualWord A B
  let i:=k*r+j
  let f:=rowSeries I F r 1 (i:ℤ) (k+1)
  have ev:=series_actual S inv 1 (i:=(i:ℤ)) (k+1) (by exact_mod_cast fit)
    (by dsimp [i];push_cast;nlinarith only [rangeJ])
  have l:=series_coeff I F r 1 (i:=(i:ℤ)) (k+1) k (by omega)
  have t:=series_coeff I F r 1 (i:=(i:ℤ)) (k+1) (k+1) le_rfl
  refine ⟨f,series_deg _ _ _ _ _ _,?_,?_,by simpa [f,F,i,asReal] using ev⟩
  · simpa only [f,F,one_mul,show (i:ℤ)-(k:ℤ)*r=(j:ℤ) by dsimp [i];push_cast;ring,atZ_nat,
      pow_succ I k,mul_assoc] using l
  · simpa only [f,F,one_mul,show (i:ℤ)-((k+1:ℕ):ℤ)*r=(j:ℤ)-r by dsimp [i];push_cast;ring,
      show I^(k+1+1)=I^(k+1)*I by rw [pow_succ],mul_assoc] using t

theorem first_integer_rows {A B : Poly} {r N : ℕ} {I : ℤ[X]} (S : Single A B r)
    (inv : InverseAt (unitMask A) I N) (fit : r<N) :
    (I*actualWord A B).coeff 0=1 ∧ (I*actualWord A B).coeff r=1 ∧ (actualWord A B).coeff r=1 := by
  have rp:=S.ends.1
  have z:=initial_cofactor S inv (i:=0) rp (by omega)
  rw [S.b0] at z
  have g:(I*actualWord A B).coeff 0=1:=by exact_mod_cast z.symm
  have q:=real_quotient_row S inv 1 (i:=(r:ℤ)) (by exact_mod_cast fit)
  have ico:=inv.constant (mask_data S).2.2.1 (by omega)
  simp only [one_mul,asReal,map_one,sub_self,atZ_nat,show (0:ℤ)=(0:ℕ) by rfl,atZ_nat,mul_coeff_zero,as_real_coeff,ico,S.b0,Int.cast_one,mul_one] at q
  simp [ico] at q
  have one : (I*actualWord A B).coeff r=1:=by
    exact_mod_cast (show ((I*actualWord A B).coeff r:ℝ)=1 by rw [q,S.first_weight.2.1];ring)
  have fill:=S.live (mem_support_iff.mpr (S.b0 ▸ one_ne_zero))
  rw [Nat.add_zero] at fill
  exact ⟨g,one,by simp [actualWord,mask_coeff,mem_support_iff,fill]⟩

theorem lin_below_double {P I K L G F : ℤ[X]} {a i N : ℕ}
    (inv : InverseAt P I N) (mask : P=1+X^a*L) (flip : I=1+X^a*K)
    (w : G=I*F) (lo : i<2*a) (fit : i<N) (k : ℕ) :
    (I^k*G).coeff i=G.coeff i+(k:ℤ)*(G.coeff i-F.coeff i) := by
  have term:((P-1)*(I-1)*G).coeff i=0:=by
    have f:(P-1)*(I-1)*G=X^(2*a)*(L*K*G):=by rw [mask,flip,show 2*a=a*2 by omega,pow_mul];ring
    simp [f,coeff_X_pow_mul',not_le_of_gt lo]
  have prod:(P*G).coeff i=F.coeff i:=by rw [w,show P*(I*F)=F*(P*I) by ring];exact inv.prefix _ fit
  have id:=inv.prefix G fit
  rw [show G*(P*I)=P*G+(I-1)*G+(P-1)*(I-1)*G by ring,coeff_add,coeff_add,term,prod] at id
  have low:∀l:ℕ,2≤l → ((I-1)^l*G).coeff i=0:=by
    intro l hl
    have f:(I-1)^l*G=X^(l*a)*(K^l*G):=by rw [flip,add_sub_cancel_left,mul_pow,Nat.mul_comm l a,pow_mul,mul_assoc]
    have fit':=Nat.mul_le_mul_right a hl
    simp [f,coeff_X_pow_mul',not_le_of_gt (show i<l*a by omega)]
  have h:∀v:ℕ,(I^v*G).coeff i=G.coeff i+(v:ℤ)*((I-1)*G).coeff i:=by
    intro v
    have pol : I^v*G=∑l∈Finset.range (v+1),C (v.choose l:ℤ)*((I-1)^l*G):=by
      have f:=add_pow (I-1) 1 v
      rw [sub_add_cancel] at f
      conv_lhs => rw [f,sum_mul]
      apply sum_congr rfl;intro l _
      rw [one_pow,mul_one,C_eq_natCast];ring
    rw [pol,finset_sum_coeff]
    simp only [coeff_C_mul]
    cases v with
    | zero => simp
    | succ v =>
      let seq (l:ℕ):ℤ:=((v+1).choose l:ℤ)*((I-1)^l*G).coeff i
      have cut : ∑l∈range (v+1+1),seq l=∑l∈range 2,seq l:=by
        symm;apply sum_subset (range_mono (by omega))
        intro j _ outside
        dsimp [seq];rw [low j (by simpa using outside),mul_zero]
      change ∑l∈range (v+1+1),seq l=_
      rw [cut];simp [seq,sum_range_succ]
  rw [h,show ((I-1)*G).coeff i=G.coeff i-F.coeff i by omega]

end Green28R25
