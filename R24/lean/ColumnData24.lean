import BinomialColumns24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

theorem initial_cofactor {A B : Poly} {r N} {I : ℤ[X]} (S : Single A B r)
    (v : InverseAt (unitMask A) I N) {i : ℕ} (lt : i<r) (fit : i<N) :
    B.coeff i=((I*actualWord A B).coeff i:ℝ) := by
  have e:=actual_quotient_row S v 1 i fit
  simpa [asReal,slot,not_le_of_gt lt] using e

theorem double_entry_data {A B : Poly} {r a N : ℕ} {I K G L : ℤ[X]} (S : Single A B r)
    (shape : unitMask A=1+X^a*L) (l0 : L.coeff 0=1) (flip : I=1+X^a*K) (k0 : K.coeff 0= -1)
    (v : InverseAt (unitMask A) I N) (w : G=I*actualWord A B)
    (early : 2*a<r) (fit : 2*a<N) :
    0≤G.coeff (2*a) ∧ 0≤localEntry I G a 2 1 := by
  let P:=unitMask A
  have eq:=initial_cofactor S v early fit
  rw [←w] at eq
  have z:=S.hb (2*a);rw [eq] at z
  have non : 0≤G.coeff (2*a):=by exact_mod_cast z
  have gi:=initial_cofactor S v (i:=0) (by omega) (by omega)
  rw [←w,S.b0] at gi
  have g0 : G.coeff 0=1:=by exact_mod_cast gi.symm
  have prod : (P*G).coeff (2*a)=(actualWord A B).coeff (2*a):=by
    rw [w,show P*(I*actualWord A B)=actualWord A B*(P*I) by ring];exact v.prefix _ fit
  have ub : (P*G).coeff (2*a)≤1:=by
    rw [prod,actualWord,mask_coeff];split <;> decide
  have sign : ((P-1)*(I-1)*G).coeff (2*a)= -1:=by
    have f : (P-1)*(I-1)*G=X^(2*a)*(L*K*G):=by dsimp [P];rw [shape,flip,show 2*a=a*2 by omega,pow_mul];ring
    simp [f,coeff_X_pow_mul',mul_coeff_zero,l0,k0,g0]
  have id : G*(P*I)=P*G+(I-1)*G+(P-1)*(I-1)*G:=by ring
  have e:=v.prefix G fit
  change (G*(P*I)).coeff (2*a)=G.coeff (2*a) at e
  rw [id,coeff_add,coeff_add,sign] at e
  unfold localEntry
  rw [pow_one]
  exact ⟨non,by omega⟩

/-- All layers use a single polynomial inverse cut above the largest tested coefficient. -/
structure Columns (A B : Poly) (r a m : ℕ) where
  I : ℤ[X]
  G : ℤ[X]
  polys : ℕ → ℚ[X]
  evals : ∀(j k : ℕ),(polys j).eval (k:ℚ)=((I^k*G).coeff (j*a):ℚ)
  degree_eq : ∀j,(polys j).natDegree=j
  top : ∀j,(polys j).coeff j=(-1:ℚ)^j/j.factorial
  reps : ∀j≤m,∀k,k<(minpoly ℤ (A.coeff r)).natDegree →
    Rep (A.coeff r) k ((-1:ℤ)^k*(I^k*G).coeff (j*a)) (B.coeff (k*r+j*a))
  double : 2≤m → ∀k : ℕ,3≤k → 1<(I^k*G).coeff (2*a)

theorem columns_exist {A B : Poly} {r a : ℕ} (S : Single A B r)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (m : ℕ) (before : m*a<r) : Nonempty (Columns A B r a m) := by
  let n:=(minpoly ℤ (A.coeff r)).natDegree
  let N:=n*r+(m+2)*a+r+1
  have large : r<N:=by dsimp [N];omega
  obtain ⟨L,shape,l0⟩:=first_mask_factor S.a0 au ap least
  obtain ⟨I,K,v,flip,k0⟩:=band_inverse (mask_data S).2.2.1 shape l0 N (by omega)
  let G:=I*actualWord A B
  have low:=initial_cofactor S v (i:=0) S.ends.1 (by omega)
  rw [S.b0] at low
  have g0 : G.coeff 0=1:=by exact_mod_cast low.symm
  have pos:=Nat.pos_of_ne_zero ap
  have degrees:=layer_degree (G:=G) flip pos k0 g0
  refine ⟨⟨I,G,layerPoly I G a,layer_eval flip pos k0 g0,(fun j=>(degrees j).1),(fun j=>(degrees j).2),?_,?_⟩⟩
  · intro j jm k kn
    have h:=Nat.mul_le_mul_right a jm
    change k<n at kn
    have h':=Nat.mul_le_mul_right r kn.le
    exact column_read S v (by omega) k (by dsimp [N];omega)
  · intro big k bk
    have l:=Nat.mul_le_mul_right a big
    have ⟨non,b⟩:=double_entry_data (G:=G) S shape l0 flip k0 v rfl (by omega) (by omega)
    have tail:=column_entries (G:=G) flip pos k0 g0 2
    have row:=column_sum (fun l=>(tail l).1) k
    have const : localEntry I G a 2 0=G.coeff (2*a):=by simp [localEntry]
    rw [show 2+1=3 by decide,sum_range_succ,sum_range_succ,sum_range_succ,sum_range_zero,
      zero_add,Nat.choose_zero_right,Nat.choose_one_right,const,(tail 2).2] at row
    have three : 3≤k.choose 2:=(show (3:ℕ).choose 2=3 by decide) ▸ Nat.choose_le_choose 2 bk
    have first : (0:ℤ)≤(k:ℤ)*localEntry I G a 2 1:=mul_nonneg (by exact_mod_cast Nat.zero_le k) b
    norm_num at row
    omega

end Green28R24
