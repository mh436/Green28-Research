import LongBand23

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R23

theorem inverse_band {P K D : ℤ[X]} {a j : ℕ} (form : P=1+X^a*K) (small : j<4*a) :
    let Z:=P-1
    let M:=P^3*D
    D.coeff j=M.coeff j-3*(Z*M).coeff j+6*(Z^2*M).coeff j-10*(Z^3*M).coeff j ∧
    (P*D).coeff j=M.coeff j-2*(Z*M).coeff j+3*(Z^2*M).coeff j-4*(Z^3*M).coeff j := by
  let Z:=P-1
  let M:=P^3*D
  let V (b c e : ℤ):=M-C b*(Z*M)+C c*(Z^2*M)-C e*(Z^3*M)
  let R (b c e : ℤ):=K^4*(C b+C c*Z+C e*Z^2)*D
  have d : D=V 3 6 10+X^(4*a)*R 15 24 10:=by
    dsimp [V,M,Z,R];rw [form,show 4*a=a*4 by omega,pow_mul];norm_num;ring
  have p : P*D=V 2 3 4+X^(4*a)*R 5 9 4:=by
    dsimp [V,M,Z,R];rw [form,show 4*a=a*4 by omega,pow_mul];norm_num;ring
  have d':=congrArg (fun U:ℤ[X]=>U.coeff j) d
  have p':=congrArg (fun U:ℤ[X]=>U.coeff j) p
  simpa only [V,coeff_add,coeff_sub,coeff_C_mul,coeff_X_pow_mul',if_neg (not_le_of_gt small),add_zero]
    using And.intro d' p'

theorem tail_powers {Z K M : ℤ[X]} {a : ℕ} (shape : Z=X^a*K) (k0 : K.coeff 0=1)
    (m0 : M.coeff 0=1) (n : ℕ) :
    (Z^n*M).coeff (n*a)=1 ∧ ∀j<n*a,(Z^n*M).coeff j=0 := by
  have pol : Z^n*M=X^(n*a)*(K^n*M):=by rw [shape,mul_pow,Nat.mul_comm n a,pow_mul,mul_assoc]
  rw [pol]
  constructor
  · simp [coeff_X_pow_mul',mul_coeff_zero,zero_pow_coeff K k0,m0]
  · intro j lt;simp [coeff_X_pow_mul',not_le_of_gt lt]

theorem two_orders {Z M : ℤ[X]} {a p j : ℕ} (ord : a<p) (index : j=a+p)
    (za : Z.coeff a=1) (zp : Z.coeff p=1) (zpos : ∀i,0≤Z.coeff i)
    (m0 : M.coeff 0=1) (mp : ∀i≤j,0≤M.coeff i) : 2≤(Z^2*M).coeff j := by
  let f (v:ℕ×ℕ):=Z.coeff v.1*Z.coeff v.2
  let T:=Finset.antidiagonal j
  have one : (a,p)∈T:=mem_antidiagonal.mpr (by omega)
  have two : (p,a)∈T.erase (a,p):=mem_erase.mpr
    ⟨fun eq=>by have bad:=congrArg Prod.fst eq;change p=a at bad;omega,mem_antidiagonal.mpr (by omega)⟩
  have lower:=single_le_sum (f:=f) (fun v _=>mul_nonneg (zpos v.1) (zpos v.2)) two
  have row:=sum_erase_add T f one
  have sq : (Z^2).coeff j=∑v∈T,f v:=by rw [pow_two,coeff_mul]
  have v1 : f (a,p)=1:=by simp [f,za,zp]
  have v2 : f (p,a)=1:=by simp [f,za,zp]
  rw [v1] at row;rw [v2] at lower
  have s2 : 2≤(Z^2).coeff j:=by omega
  have spos (i) : 0≤(Z^2).coeff i:=by rw [pow_two];exact convolution_nonnegative (fun z _=>zpos z) (fun z _=>zpos z)
  let w (v:ℕ×ℕ):=(Z^2).coeff v.1*M.coeff v.2
  have nn (v) (hv : v∈T) : 0≤w v:=by
    have eq:=mem_antidiagonal.mp hv
    exact mul_nonneg (spos _) (mp _ (by omega))
  have at0 : (j,0)∈T:=mem_antidiagonal.mpr (by omega)
  have lo:=single_le_sum (f:=w) nn at0
  have top : (Z^2*M).coeff j=∑v∈T,w v:=by rw [coeff_mul]
  rw [←top,show w (j,0)=(Z^2).coeff j by simp [w,m0]] at lo
  exact s2.trans lo

theorem second_mask_band {Z : ℤ[X]} {a : ℕ} (za : Z.coeff a=1)
    (van : ∀j<2*a,j≠a → Z.coeff j=0) : ∃ K : ℤ[X],Z=X^a+X^(2*a)*K := by
  have van' (i : ℕ) (lt : i<2*a) : (Z-(X:ℤ[X])^a).coeff i=0:=by
    by_cases eq : i=a
    · subst i;simp [coeff_sub,za,coeff_X_pow]
    · simp [coeff_sub,coeff_X_pow,eq,Ne.symm eq,van i lt eq]
  obtain ⟨K,e⟩:=X_pow_dvd_iff.mpr van'
  exact ⟨K,by rw [←e];ring⟩

theorem second_mask_powers {Z K M : ℤ[X]} {a : ℕ} (pos : 0<a) (shape : Z=X^a+X^(2*a)*K)
    (m0 : M.coeff 0=1) (ma : M.coeff a=0) (hit : (Z*M).coeff (2*a)=1) :
    (Z^2*M).coeff (3*a)=2 := by
  have first : Z*M=X^a*M+X^(2*a)*(K*M):=by rw [shape];ring
  rw [first,coeff_add,coeff_X_pow_mul',if_pos (by omega),show 2*a-a=a by omega,ma,
    coeff_X_pow_mul',if_pos le_rfl,Nat.sub_self,mul_coeff_zero,m0,mul_one,zero_add] at hit
  have sq : Z^2*M=X^(2*a)*M+C 2*(X^(3*a)*(K*M))+X^(4*a)*(K^2*M):=by
    rw [shape,show 2*a=a*2 by omega,show 3*a=a*3 by omega,show 4*a=a*4 by omega,pow_mul,pow_mul,pow_mul]
    norm_num;ring
  simp only [sq,coeff_add,coeff_C_mul,coeff_X_pow_mul',if_pos (show 2*a≤3*a by omega),
    show 3*a-2*a=a by omega,ma,le_refl,if_true,Nat.sub_self,mul_coeff_zero,hit,m0,if_neg (show ¬4*a≤3*a by omega)]
  norm_num

end Green28R23
