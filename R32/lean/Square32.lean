import Rows32

noncomputable section
open Polynomial Finset Green28
namespace Green28R32

theorem bit_bounds {x : ℝ} (b : x=0 ∨ x=1) : 0≤x ∧ x≤1 := by
  rcases b with rfl|rfl <;> norm_num

theorem step_value {w x y z k : ℝ}
    (bx : x=0 ∨ x=1) (by' : y=0 ∨ y=1) (bz : z=0 ∨ z=1)
    (bk : k=0 ∨ k=1 ∨ k= -1) (eq : w=x-y-k*z) (ne : w≠0) :
    w≤ -1 ∨ 1≤w := by
  rcases bk with rfl|rfl|rfl <;> rcases bx with rfl|rfl <;>
    rcases by' with rfl|rfl <;> rcases bz with rfl|rfl <;> norm_num at eq <;>
    rw [eq] at ne ⊢ <;> norm_num at ne ⊢

/-- A gap in the correction W persists up to twice its first possible nonzero index. -/
theorem square_lock {f P Q : Poly} {m : ℕ} {k : ℝ} (mp : 0<m) (f0 : f.coeff 0=1)
    (bf : Binary f) (bp : Binary P) (bq : Binary Q)
    (bk : k=0 ∨ k=1 ∨ k= -1)
    (eq : P^2-f*Q=C (2*k)*(X^m*f^2))
    (same : ∀ i<m,P.coeff i=f.coeff i) (atM : k=P.coeff m-f.coeff m) :
    P=f+C k*(X^m*f) := by
  let W:=P-f-C k*(X^m*f)
  have wc (i : ℕ) : W.coeff i=P.coeff i-f.coeff i-k*(X^m*f).coeff i:=by
    simp only [W,coeff_sub,coeff_C_mul]
  have start : Below W (m+1):=by
    intro i lt
    rw [wc]
    rcases (show i<m ∨ i=m by omega) with l|rfl
    · rw [same _ l,shift_low _ _ _ l];ring
    rw [coeff_X_pow_mul',if_pos le_rfl,Nat.sub_self,f0,atM];ring
  suffices nil : W=0 by
    have e : P-f=C k*(X^m*f):=sub_eq_zero.mp nil
    exact sub_eq_iff_eq_add'.mp e
  by_contra bad
  obtain ⟨d,hd,first⟩:=Finset.exists_min_image W.support id
    (support_nonempty.mpr bad)
  have ne : W.coeff d≠0:=mem_support_iff.mp hd
  have dm : m<d:=by by_contra! le; exact ne (start _ (by omega))
  have low : Below W d:=by
    intro i lt
    by_contra h
    exact (not_le_of_gt lt) (first _ (mem_support_iff.mpr h))
  let T:=Q-f-C (k^2)*(X^m*(X^m*f))-C 2*W-C (2*k)*(X^m*W)
  have rel : f*T=W*W:=by
    dsimp only [T,W]
    simp only [map_mul,map_ofNat,map_pow] at eq ⊢
    linear_combination -eq
  have delay : Below T (d+d):=by
    apply below_cancel (p:=0) (P:=f) (below_zero _) (by rw [f0];exact one_ne_zero)
    rw [zero_add,rel]
    exact below_mul low low
  have zero (i : ℕ) (lt : i<d+d) :
      Q.coeff i-f.coeff i-k^2*(X^m*(X^m*f)).coeff i-2*W.coeff i-
      2*k*(X^m*W).coeff i=0:=by
    simpa only [T,coeff_sub,coeff_C_mul] using delay i lt
  have atd:=zero d (by omega)
  have before : (X^m*W).coeff d=0:=by
    rw [coeff_X_pow_mul',if_pos dm.le]
    exact low _ (by omega)
  rw [before] at atd
  have step:=step_value (bp d) (bf d) (shift_bit bf m d) bk (wc d) ne
  have fq:=bit_bounds (bf d)
  have qq:=bit_bounds (bq d)
  have tq:=bit_bounds (shift_bit (shift_bit bf m) m d)
  have sq : k^2=0 ∨ k^2=1:=by rcases bk with u|u|u <;> rw [u] <;> norm_num
  have fixed : k^2=1 ∧ W.coeff d= -1 ∧ f.coeff d=1:=by
    rcases sq with u|u <;> rw [u] at atd <;> rcases step with e|e <;>
      first | exfalso; linarith only [atd,fq,qq,tq,e] | exact ⟨u,by linarith only [atd,fq,qq,tq,e],by linarith only [atd,fq,qq,tq,e]⟩
  obtain ⟨ks,wd,fd⟩:=fixed
  have next:=zero (m+d) (by omega)
  rw [ks,shift_read,shift_read,wd] at next
  have e:=wc (m+d)
  rw [shift_read,fd] at e
  have r:=bit_bounds (bq (m+d))
  have s:=bit_bounds (bf (m+d))
  have t:=bit_bounds (bp (m+d))
  have v:=bit_bounds (shift_bit bf m d)
  rcases bk with a|a|a
  · rw [a] at ks;norm_num at ks
  all_goals rw [a] at next e;linarith only [next,e,r,s,t,v]

end Green28R32
