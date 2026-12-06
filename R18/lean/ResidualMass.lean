import ThreeAlphabet

noncomputable section
open Finset Polynomial Green28 Green28R17
namespace Green28R18

private theorem pure_multiple {u v h R : ℝ} (hu : 0<u) (hv : 0<v) (both : u+v=1)
    (hugeU : 1<h+u) (hugeV : 1<h+v) (hh : 1<h+h) (hp : 0<h)
    (low : v<R) (high : R<2*v) (one : R<1) (different : R≠h)
    (i j k : ℕ) (eq : (i:ℝ)*u+(j:ℝ)*v+(k:ℝ)*h=R) : R=(i:ℝ)*u := by
  have iu:=mul_nonneg (Nat.cast_nonneg (α:=ℝ) i) hu.le
  have jv:=mul_nonneg (Nat.cast_nonneg (α:=ℝ) j) hv.le
  have ge {n : ℕ} {x : ℝ} (hn : 0<n) (hx : 0<x) : x≤(n:ℝ)*x := by
    simpa only [one_mul] using mul_le_mul_of_nonneg_right (show (1:ℝ)≤n by exact_mod_cast hn) hx.le
  have kz : k=0 := by
    by_contra nz
    have kh:=ge (Nat.pos_of_ne_zero nz) hp
    have zi : i=0 := by
      by_contra nig
      linarith only [eq,ge (Nat.pos_of_ne_zero nig) hu,jv,kh,hugeU,one]
    have zj : j=0 := by
      by_contra njg
      linarith only [eq,ge (Nat.pos_of_ne_zero njg) hv,iu,kh,hugeV,one]
    rw [zi,zj,Nat.cast_zero,zero_mul,zero_mul,zero_add,zero_add] at eq
    by_cases ko : k=1
    · rw [ko,Nat.cast_one,one_mul] at eq
      exact different eq.symm
    have kn : (2:ℝ)≤k := by exact_mod_cast (show 2≤k by omega)
    linarith only [eq,mul_le_mul_of_nonneg_right kn hp.le,hh,one]
  rw [kz,Nat.cast_zero,zero_mul,add_zero] at eq
  have jz : j=0 := by
    by_contra jnz
    have vj:=ge (Nat.pos_of_ne_zero jnz) hv
    have iz : i=0 := by
      by_contra inz
      linarith only [eq,ge (Nat.pos_of_ne_zero inz) hu,vj,both,one]
    rw [iz,Nat.cast_zero,zero_mul,zero_add] at eq
    by_cases jo : j=1
    · rw [jo,Nat.cast_one,one_mul] at eq; exact low.ne eq
    have j2 : (2:ℝ)≤j := by exact_mod_cast (show 2≤j by omega)
    linarith only [eq,high,mul_le_mul_of_nonneg_right j2 hv.le]
  simpa only [jz,Nat.cast_zero,zero_mul,add_zero] using eq.symm

/-- The residual at the first fractional column cannot be a cofactor weight when there are three. -/
theorem no_endpoint_mass {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3) :
    1-A.coeff t*(1-A.coeff t) ∉ weightValues B := by
  classical
  let u:=A.coeff t
  let v:=1-u
  let h:=1-u*v
  change h∉weightValues B
  intro hit
  obtain ⟨w,letter,_,all⟩:=alphabet_of_three P three
  have up : 0<u:=P.positive
  have ub : u<1:=P.below
  have vp : 0<v:=sub_pos.mpr ub
  have vb : v<1:=by dsimp [v];linarith only [up]
  have sum : u+v=1:=by dsimp [v];ring
  have h1 : h-u=v^2 := by dsimp [h,v];ring
  have h2 : h-v=u^2 := by dsimp [h,v];ring
  have hu : u<h := by nlinarith only [h1,sq_pos_of_pos vp]
  have hv : v<h := by nlinarith only [h2,sq_pos_of_pos up]
  have wh : h=w := ((all h hit).resolve_left hu.ne').resolve_left hv.ne'
  have label (x) (hx : x∈weightValues B) : x=u ∨ x=v ∨ x=h := by simpa only [wh] using all x hx
  obtain ⟨z,fz,ez⟩:=P.compensating
  have ut : u∈weightValues B := mem_image.mpr ⟨z,fz,ez⟩
  obtain ⟨i,j,k,_,ru⟩:=true_row_counts P ut label
  obtain ⟨m,n,l,_,rh⟩:=true_row_counts P hit label
  let R:=1-u^2
  let S:=1-u*h
  have rform : R=v*(1+u) := by dsimp [R,v];ring
  have sform : S=v*(1+u^2) := by dsimp [S,h,v];ring
  have square : u^2<u := by nlinarith only [mul_pos up vp,sum,show u*v=u-u^2 by dsimp [v];ring]
  have neu : u≠v := by
    intro eq
    apply letter.irr (1/2)
    norm_num
    change u=1-u at eq
    change u=1/2
    linarith only [eq]
  have ner : R≠h := by
    intro eq
    have zero : u*(u-v)=0 := by dsimp [R,h] at eq;nlinarith only [eq]
    exact neu (sub_eq_zero.mp ((mul_eq_zero.mp zero).resolve_left up.ne'))
  have nes : S≠h := by
    have diff : h-S=u^3 := by dsimp [S,h,v];ring
    nlinarith only [diff,pow_pos up 3]
  have uu : 1<h+u := by linarith only [hv,sum]
  have vv : 1<h+v := by linarith only [hu,sum]
  have hh : 1<h+h := by linarith only [hu,hv,sum]
  have hp:=lt_trans up hu
  have rr := pure_multiple up vp sum uu vv hh hp
    (R:=R) (by nlinarith only [rform,mul_pos vp up])
    (by nlinarith only [rform,mul_pos vp (sub_pos.mpr ub)])
    (by dsimp [R];nlinarith only [sq_pos_of_pos up]) ner i j k
    (by change u*u+_+_+_=1 at ru;dsimp [R];nlinarith only [ru])
  have ss := pure_multiple up vp sum uu vv hh hp
    (R:=S) (by nlinarith only [sform,mul_pos vp (sq_pos_of_pos up)])
    (by nlinarith only [sform,mul_pos vp (sub_pos.mpr (lt_trans square ub))])
    (by dsimp [S];nlinarith only [mul_pos up hp]) nes m n l
    (by change u*h+_+_+_=1 at rh;dsimp [S];linarith only [rh])
  have diff : R-S=u*v^2 := by dsimp [R,S,h,v];ring
  have gap : (i:ℝ)-(m:ℝ)=v^2 := by
    apply mul_left_cancel₀ up.ne'
    nlinarith only [rr,ss,diff]
  have lo : (m:ℝ)<i := by nlinarith only [gap,sq_pos_of_pos vp]
  have hi : (i:ℝ)<(m:ℝ)+1 := by nlinarith only [gap,mul_pos vp (sub_pos.mpr vb),vb]
  have il : m<i := by exact_mod_cast lo
  have ih : i<m+1 := by exact_mod_cast hi
  omega

end Green28R18
