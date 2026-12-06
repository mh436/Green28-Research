import PairRows25
import TrinomialRows24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R24
namespace Green28R25

/-- Two shifts of the inverse of the endpoint unit mask, with signed reads. -/
theorem sparse_inverse {I : ℤ[X]} {d N : ℕ} (inv : InverseAt (1+X^d) I N)
    (F : ℤ[X]) (k : ℕ) {i : ℤ} (fit : i<N) (cut : i<3*(d:ℤ)) :
    atZ (I^k*F) i=atZ F i-(k:ℤ)*atZ F (i-d)+((k+1).choose 2:ℤ)*atZ F (i-2*d) := by
  let vals (k:ℕ) (i:ℤ):=atZ (I^k*F) i
  have step (k:ℕ) (i:ℤ) (early:i<N):vals (k+1) i+vals (k+1) (i-d)=vals k i:=by
    have one:=pow_early_int inv.choose_spec 1 (I^k*F) (i:=i) early
    have eq : ((1+X^d)*I)^1*(I^k*F)=I^(k+1)*F+X^d*(I^(k+1)*F):=by rw [pow_succ];ring
    rw [eq,atZ_add,atZ_shift] at one
    exact one
  change vals k i=_
  induction k generalizing i with
  | zero => simp [vals]
  | succ k ih =>
    have s1:=step k i fit
    have s2:=step k (i-d) (by omega)
    have s3:=step k (i-2*d) (by omega)
    rw [show i-(d:ℤ)-d=i-2*d by ring] at s2
    have neg:vals (k+1) (i-2*d-d)=0:=atZ_neg _ (by omega)
    rw [neg,add_zero] at s3
    rw [ih fit cut] at s1
    rw [ih (by omega) (by omega),show i-(d:ℤ)-d=i-2*d by ring,
      atZ_neg _ (show i-(d:ℤ)-2*d<0 by omega),mul_zero,add_zero] at s2
    rw [ih (by omega) (by omega),atZ_neg _ (show i-2*(d:ℤ)-d<0 by omega),
      atZ_neg _ (show i-2*(d:ℤ)-2*d<0 by omega),mul_zero,mul_zero,sub_zero,add_zero] at s3
    have choose:(((k+1+1).choose 2):ℤ)=(k+1:ℕ)+((k+1).choose 2:ℤ):=by
      rw [Nat.choose_succ_succ,Nat.choose_one_right,Nat.cast_add]
    rw [choose];push_cast
    linear_combination s1-s2+s3

structure Trio (A B : Poly) (r d : ℕ) : Prop where
  S : Single A B r
  mask : unitMask A=1+X^d
  dim : A.natDegree=d
  rd : r<d
  late : d<2*r
  nonres : 3*r≠2*d

namespace Trio
variable {A B : Poly} {r d : ℕ} (H : Trio A B r d)

abbrev b (B:Poly) (i:ℤ):=atZ B i
abbrev f (A B:Poly) (i:ℤ):=atZ (actualWord A B) i

include H

theorem cast_f (i:ℤ): (f A B i:ℝ)=atZ (A*B) i := by
  rw [f,←atZ_cast,show asReal (actualWord A B)=A*B from binary_lift H.S.bits]

theorem fbit (i:ℤ):IsBit (f A B i):=by
  rcases zread_binary H.S.bits i with z|o
  · left;exact_mod_cast (H.cast_f i).trans z
  · right;exact_mod_cast (H.cast_f i).trans o

theorem actual (i:ℤ): (f A B i:ℝ)=b B i+A.coeff r*b B (i-r)+b B (i-d) :=
  (H.cast_f i).trans ((ternary_of_real H.S H.mask).row i)

theorem full_at {i:ℤ} (pos:0<b B i) : f A B i=1:=by
  rcases H.fbit i with z|o
  · have e:=H.actual i;rw [z,Int.cast_zero] at e
    linarith only [e,pos,mul_nonneg H.S.positive.le (zread_nonneg H.S.hb (i-r)),zread_nonneg H.S.hb (i-d)]
  · exact o

theorem f_end : f A B 0=1 ∧ f A B (d:ℤ)=1 := by
  have z : b B 0=1:=by rw [b,show (0:ℤ)=(0:ℕ) by rfl,atZ_nat,H.S.b0]
  have row:=H.actual (d:ℤ)
  rw [sub_self,z] at row
  refine ⟨H.full_at (by rw [z];norm_num),?_⟩
  rcases H.fbit (d:ℤ) with e|e
  · rw [e,Int.cast_zero] at row
    linarith only [row,zread_nonneg H.S.hb (d:ℤ),mul_nonneg H.S.positive.le (zread_nonneg H.S.hb ((d:ℤ)-r))]
  · exact e

theorem offset_holes :
    f A B ((d:ℤ)-r)=0 ∧ ∀j:ℕ,1≤j → j≤3 → j*r<2*d → f A B ((j:ℤ)*r-d)=0 := by
  have rd:=(show (r:ℤ)<d by exact_mod_cast H.rd)
  have dd:=(show (d:ℤ)<2*r by exact_mod_cast H.late)
  have rows:=ternary_of_real H.S H.mask
  obtain ⟨z2,z3,_,_,_⟩:=ternary_middle rows rd
  change b B (2*(r:ℤ)-d)=0 at z2
  change b B (3*(r:ℤ)-d)=0 at z3
  have drow:=H.actual (d:ℤ)
  have end':b B 0=1:=by rw [b,show (0:ℤ)=(0:ℕ) by rfl,atZ_nat,H.S.b0]
  rw [H.f_end.2,Int.cast_one,sub_self,end'] at drow
  have dr:b B ((d:ℤ)-r)=0:=by
    rcases eq_or_lt_of_le (zread_nonneg H.S.hb ((d:ℤ)-r)) with e|p
    · exact e.symm
    linarith only [drow,zread_nonneg H.S.hb (d:ℤ),mul_pos H.S.positive p]
  have early:=H.actual ((d:ℤ)-r)
  rw [dr,show b B ((d:ℤ)-r-r)=0 from atZ_neg _ (by omega),show b B ((d:ℤ)-r-d)=0 from atZ_neg _ (by omega),
    mul_zero,add_zero,add_zero] at early
  refine ⟨by exact_mod_cast early,?_⟩
  intro j jp jb gap
  have less:(j:ℤ)*r<2*d:=by exact_mod_cast gap
  interval_cases j
  · simp only [Int.ofNat_one,one_mul];exact atZ_neg _ (by omega)
  · have e:=H.actual (2*(r:ℤ)-d)
    rw [z2,show b B (2*(r:ℤ)-d-r)=0 from atZ_neg _ (by omega),
      show b B (2*(r:ℤ)-d-d)=0 from atZ_neg _ (by omega),mul_zero,add_zero,add_zero] at e
    exact_mod_cast e
  · have e:=H.actual (3*(r:ℤ)-d)
    rw [z3,show 3*(r:ℤ)-d-r=2*r-d by ring,z2,
      show b B (3*(r:ℤ)-d-d)=0 from atZ_neg _ (by norm_num at less;omega),mul_zero,add_zero,add_zero] at e
    exact_mod_cast e

end Trio
end Green28R25
