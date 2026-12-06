import ThreeAlphabet

noncomputable section
open Finset Polynomial Green28 Green28R17
namespace Green28R18

private theorem cubic_integer_root (r : ℚ) (l m k : ℤ)
    (root : r^3+(l:ℚ)*r^2+(m:ℚ)*r+k=0) : ∃ z : ℤ, r=(z:ℚ) := by
  let n:=r.num
  let d:=r.den
  have eq : r=(n:ℚ)/(d:ℚ):=r.num_div_den.symm
  have nd : (d:ℚ)≠0:=by exact_mod_cast r.den_nz
  have rd : r*(d:ℚ)=n:=(eq_div_iff nd).mp eq
  have cleared : (n:ℚ)^3+(l:ℚ)*(n:ℚ)^2*d+(m:ℚ)*n*(d:ℚ)^2+(k:ℚ)*(d:ℚ)^3=0 := by
    rw [←rd]
    calc
      _=(d:ℚ)^3*(r^3+(l:ℚ)*r^2+(m:ℚ)*r+k) := by ring
      _=0 := by rw [root,mul_zero]
  have integer : n^3+l*n^2*(d:ℤ)+m*n*(d:ℤ)^2+k*(d:ℤ)^3=0 := by
    exact_mod_cast cleared
  have dvd : (d:ℤ)∣n^3:=⟨-(l*n^2+m*n*d+k*(d:ℤ)^2),by linarith only [integer]⟩
  have dn : d∣n.natAbs^3 := by simpa only [Int.natAbs_ofNat,Int.natAbs_pow] using Int.natAbs_dvd_natAbs.mpr dvd
  have cop : Nat.Coprime (n.natAbs^3) d:=r.reduced.pow_left _
  have one : d=1:=Nat.eq_one_of_dvd_coprimes cop dn dvd_rfl
  exact ⟨n,by rw [eq,one];simp⟩

/-- A rational quadratic relation at an irrational root of a monic integral cubic is monic integral. -/
theorem integral_quadratic_of_cubic {u : ℝ} (irr : NoRat u) (s n : ℚ) (l m k : ℤ)
    (quad : u^2=(s:ℝ)*u-(n:ℝ)) (cubic : u^3+(l:ℝ)*u^2+(m:ℝ)*u+k=0) :
    ∃ T N : ℤ,u^2=(T:ℝ)*u-(N:ℝ) := by
  let r : ℚ:= -l-s
  have rl : (r:ℝ)= -(l:ℝ)-(s:ℝ) := by simp [r]
  have scaled:=congrArg (fun x : ℝ=>u*x) quad
  have scaled2:=congrArg (fun x : ℝ=>((l:ℝ)+(s:ℝ))*x) quad
  have rem : ((k+r*n:ℚ):ℝ)+((m-n-r*s:ℚ):ℝ)*u=0 := by
    push_cast
    rw [rl]
    dsimp only at scaled scaled2
    nlinarith only [quad,cubic,scaled,scaled2]
  obtain ⟨constant,linear⟩:=affine_unique irr rem
  have ratroot : r^3+(l:ℚ)*r^2+(m:ℚ)*r+k=0 := by
    have rr : (l:ℚ) = -r-s := by dsimp [r];ring
    rw [rr,show (m:ℚ)=n+r*s by linarith only [linear],show (k:ℚ)= -r*n by linarith only [constant]]
    ring
  obtain ⟨z,hz⟩:=cubic_integer_root r l m k ratroot
  let T : ℤ:= -z-l
  have ts : (T:ℚ)=s := by dsimp [r] at hz;dsimp [T];push_cast;linarith only [hz]
  let N : ℤ:= m-z*T
  have ns : (N:ℚ)=n := by dsimp [N];push_cast;rw [ts,←hz];linarith only [linear]
  exact ⟨T,N,by rw [←ts,←ns] at quad;exact_mod_cast quad⟩

private theorem row_integer {A B : Poly} {t} (P : Single A B t) {w z}
    (az : z∈weightValues B)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w) :
    ∃ a b c : ℤ, c≤0 ∧ A.coeff t*z=(a:ℝ)+(b:ℝ)*A.coeff t+(c:ℝ)*w := by
  obtain ⟨i,j,k,_,eq⟩:=true_row_counts P az all
  exact ⟨1-(j:ℤ),(j:ℤ)-i,-(k:ℤ),by omega,by push_cast;nlinarith only [eq]⟩

/-- Complete rows at all three fractional weights make u a quadratic algebraic integer. -/
theorem three_value_quadratic {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3) :
    ∃ T N : ℤ,(A.coeff t)^2=(T:ℝ)*A.coeff t-(N:ℝ) := by
  obtain ⟨w,alpha,wt,all⟩:=alphabet_of_three P three
  let u:=A.coeff t
  obtain ⟨i,fi,eq⟩:=P.compensating
  have ut : u∈weightValues B:=mem_image.mpr ⟨i,fi,eq⟩
  have vt : 1-u∈weightValues B:=mem_image.mpr ⟨t,P.first_weight.1,P.first_weight.2.1⟩
  obtain ⟨a,b,c,cs,first⟩:=row_integer P ut all
  obtain ⟨d,e,f,fs,second⟩:=row_integer P vt all
  obtain ⟨z,y,x,_,last⟩:=row_integer P wt all
  change u*u=(a:ℝ)+(b:ℝ)*u+(c:ℝ)*w at first
  change u*(1-u)=(d:ℝ)+(e:ℝ)*u+(f:ℝ)*w at second
  change u*w=(z:ℝ)+(y:ℝ)*u+(x:ℝ)*w at last
  by_cases zero : c+f=0
  · have clear : c=0:=by omega
    exact ⟨b,-a,by change u^2=(b:ℝ)*u-((-a:ℤ):ℝ);rw [clear] at first;push_cast at first ⊢;nlinarith only [first]⟩
  have den : (c:ℝ)+(f:ℝ)≠0:=by exact_mod_cast zero
  let I : ℚ:=(-(a:ℚ)-d)/(c+f)
  let J : ℚ:=(1-(b:ℚ)-e)/(c+f)
  have coord : w=(I:ℝ)+(J:ℝ)*u := by
    have ic : (I:ℝ)*((c:ℝ)+f) = -(a:ℝ)-d := by dsimp [I];push_cast;exact div_mul_cancel₀ _ den
    have jc : (J:ℝ)*((c:ℝ)+f) = 1-(b:ℝ)-e := by dsimp [J];push_cast;exact div_mul_cancel₀ _ den
    apply mul_right_cancel₀ den
    calc
      _=(-(a:ℝ)-d)+(1-(b:ℝ)-e)*u := by nlinarith only [first,second]
      _=_ := by rw [←ic,←jc];ring
  let s : ℚ:=b+c*J
  let n : ℚ:= -a-c*I
  have quad : u^2=(s:ℝ)*u-(n:ℝ) := by
    dsimp [s,n]
    push_cast
    rw [coord] at first
    nlinarith only [first]
  apply integral_quadratic_of_cubic alpha.irr s n (-(b+x)) (b*x-a-c*y) (a*x-c*z) quad
  change u^3+((-(b+x):ℤ):ℝ)*u^2+((b*x-a-c*y:ℤ):ℝ)*u+((a*x-c*z:ℤ):ℝ)=0
  push_cast
  have up:=congrArg (fun v : ℝ=>u*v) first
  have xp:=congrArg (fun v : ℝ=>(x:ℝ)*v) first
  have cp:=congrArg (fun v : ℝ=>(c:ℝ)*v) last
  dsimp only at up xp cp
  nlinarith only [up,xp,cp]
end Green28R18
