import TraceRows21

noncomputable section
open Polynomial Finset Green28 Green28R17
namespace Green28R21

def plasticMask (P : ℤ[X]) (t : ℕ) := P^3+X^(2*t)*P+X^(3*t)

theorem plastic_row (P D : ℤ[X]) (t i : ℕ) :
    (plasticMask P t*D).coeff i = (P^3*D).coeff i+shifted (P*D) (2*t) i+shifted D (3*t) i := by
  simp only [plasticMask,add_mul,coeff_add,mul_assoc,shift_coeff]

/-- Integer prefix obstruction. The endpoint assumptions are supplied by occupied
    cells in an actual normalized convolution. No tail length or spectrum bound enters. -/
theorem plastic_early_impossible {P R D : ℤ[X]} {t s a : ℕ}
    (ts : t<s) (ap : 0<a) (at' : a<t) (p0 : P.coeff 0=1) (r0 : R.coeff 0=1)
    (d0 : D.coeff 0=1) (pa : P.coeff a=1) (early : ∀i,0<i → i<a → P.coeff i=0)
    (pb : bitZ P) (rb : bitZ R) (fb : bitZ (plasticMask P t*D)) (gb : bitZ (plasticMask R s*D))
    (fa : (plasticMask P t*D).coeff a=1)
    (fx : (plasticMask P t*D).coeff (2*t+a)=1) (px : P.coeff (2*t+a)=0) : False := by
  let x:=2*t+a
  let F:=plasticMask P t*D
  let G:=plasticMask R s*D
  have onec (j : ℕ) (lt : j<a) : P.coeff j=(1:ℤ[X]).coeff j := by
    by_cases z : j=0
    · subst j;simp [p0]
    · simp [coeff_one,eq_comm,z,early j (Nat.pos_of_ne_zero z) lt]
  have line (j k : ℕ) (le : j≤a) :
      (P^k*D).coeff j-D.coeff j=(k:ℤ)*(P.coeff j-(1:ℤ[X]).coeff j):=by
    simpa only [one_pow,one_mul] using power_gap P 1 D j k p0 (by simp) d0 (fun i hi=>onec i (hi.trans_le le))
  have plain (j) (le : j≤a) : F.coeff j=(P^3*D).coeff j:=by
    dsimp only [F];rw [plastic_row];simp [shifted,show ¬2*t≤j by omega,show ¬3*t≤j by omega]
  have pd (j) (lt : j<a) : (P*D).coeff j=D.coeff j := by
    have e:=line j 1 lt.le
    rw [onec j lt,sub_self,mul_zero,pow_one] at e;exact sub_eq_zero.mp e
  have db (j) (lt : j<a) : D.coeff j=0 ∨ D.coeff j=1 := by
    have e:=line j 3 lt.le
    rw [onec j lt,sub_self,mul_zero,←plain j lt.le] at e
    exact sub_eq_zero.mp e ▸ fb j
  have da : D.coeff a= -2 := by
    have e:=line a 3 le_rfl
    rw [←plain a le_rfl,show F.coeff a=1 from fa,pa] at e
    simp [coeff_one,ap.ne',Ne.symm ap.ne'] at e;omega
  have pda : (P*D).coeff a= -1 := by
    have e:=line a 1 le_rfl
    simp [da,pa,coeff_one,ap.ne',Ne.symm ap.ne'] at e;omega
  have rpd (i j) (lt : i<j) (lo : i<a) (same : ∀y<j,P.coeff y=R.coeff y) :
      (R*D).coeff i=D.coeff i := by
    have e:=power_gap P R D i 1 p0 r0 d0 (fun z hz=>same z (hz.trans lt))
    rw [same i lt,sub_self,mul_zero,pow_one,pow_one,pd i lo] at e
    exact (sub_eq_zero.mp e).symm
  have diff (j) (lo : j≤x) (same : ∀i<j,P.coeff i=R.coeff i) :
      F.coeff j-G.coeff j=3*(P.coeff j-R.coeff j)+shifted (P*D) (2*t) j-shifted (R*D) (2*s) j := by
    have e:=power_gap P R D j 3 p0 r0 d0 same
    dsimp only [F,G];rw [plastic_row,plastic_row]
    rw [show shifted D (3*t) j=0 by simp [shifted,show ¬3*t≤j by dsimp [x] at lo;omega],
        show shifted D (3*s) j=0 by simp [shifted,show ¬3*s≤j by dsimp [x] at lo;omega]]
    push_cast at e;linarith
  have rb' (j) (lo : j≤x) (same : ∀i<j,P.coeff i=R.coeff i) :
      shifted (R*D) (2*s) j=0 ∨ shifted (R*D) (2*s) j=1 := by
    by_cases l : 2*s≤j
    · have ij : j-2*s<a := by dsimp [x] at lo;omega
      rw [shifted,if_pos l,rpd _ j (by omega) ij same];exact db _ ij
    · simp [shifted,l]
  have ident (j : ℕ) : j<x → P.coeff j=R.coeff j := by
    induction j using Nat.strong_induction_on with
    | h j ih =>
      intro lo
      have same (i) (hi : i<j) :=ih i hi (hi.trans lo)
      have lft : shifted (P*D) (2*t) j=0 ∨ shifted (P*D) (2*t) j=1 := by
        by_cases l : 2*t≤j
        · have ij : j-2*t<a:=by dsimp [x] at lo;omega
          rw [shifted,if_pos l,pd _ ij];exact db _ ij
        · simp [shifted,l]
      have val:=diff j lo.le same
      have fj : F.coeff j=0 ∨ F.coeff j=1:=fb j
      have gj : G.coeff j=0 ∨ G.coeff j=1:=gb j
      have :=rb' j lo.le same
      have :=pb j;have :=rb j
      omega
  have endval:=diff x le_rfl ident
  have rhs:=rb' x le_rfl ident
  have lhs : shifted (P*D) (2*t) x= -1:=by dsimp only [x];rw [shifted,if_pos (by omega),show 2*t+a-2*t=a by omega,pda]
  have fe : F.coeff x=1:=fx
  have pe : P.coeff x=0:=px
  have ge : G.coeff x=0 ∨ G.coeff x=1:=gb x
  have :=rb x
  omega

end Green28R21
