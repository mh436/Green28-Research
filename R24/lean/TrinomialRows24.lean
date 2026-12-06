import SignedRead24
import TowerCatalogue24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

structure TernaryRows (b f : ℤ → ℝ) (u : ℝ) (r d : ℤ) : Prop where
  row : ∀i, f i=b i+u*b (i-r)+b (i-d)
  zero : b 0=1
  neg : ∀i<0,b i=0
  non : ∀i,0≤b i
  bit : ∀i,f i=0 ∨ f i=1
  early : ∀i<r,b i=0 ∨ b i=1
  pos : 0<u
  small : u<1

theorem ternary_of_real {A B : Poly} {r d : ℕ} (S : Single A B r) (mask : unitMask A=1+X^d) :
    TernaryRows (atZ B) (atZ (A*B)) (A.coeff r) r d := by
  refine ⟨?_,by simpa using S.b0,fun _ h=>atZ_neg _ h,zread_nonneg S.hb,zread_binary S.bits,
    fun _ h=>zread_low S h,S.positive,S.below⟩
  intro i
  have form : A*B=B+C (A.coeff r)*(X^r*B)+X^d*B:=by
    conv_lhs => rw [(mask_data S).2.2.2,mask]
    simp [asReal];ring
  rw [form,atZ_add,atZ_add,atZ_scalar,atZ_shift,atZ_shift]

theorem TernaryRows.filled {b f u r d} (H : TernaryRows b f u r d) {i : ℤ} (pos : 0<f i) : f i=1 :=
  (H.bit i).resolve_left (ne_of_gt pos)
theorem TernaryRows.cap {b f u r d} (H : TernaryRows b f u r d) (i : ℤ) : f i≤1 := by
  rcases H.bit i with z|o
  · linarith only [z]
  · exact o.le

theorem ternary_middle {b f u r d} (H : TernaryRows b f u r d) (rd : r<d) :
    b (2*r-d)=0 ∧ b (3*r-d)=0 ∧ b (r+d)=u ∧ b (2*r+d)=u-2*u^2 ∧
    b (r+2*d)=1-u-u*b (2*d) := by
  have R0:=H.row r
  rw [sub_self,H.zero,mul_one,H.neg (r-d) (by omega),add_zero] at R0
  have F0:=H.filled (i:=r) (by linarith only [R0,H.non r,H.pos])
  have br : b r=1-u:=by linarith only [R0,F0]
  have D:=H.row d
  rw [sub_self,H.zero] at D
  have bd : b d=0:=by
    linarith only [D,H.cap d,H.non d,mul_nonneg H.pos.le (H.non (d-r))]
  have e1:=H.row (r+d)
  rw [show r+d-r=d by ring,show r+d-d=r by ring,bd,mul_zero,add_zero,br] at e1
  have f1:=H.filled (i:=r+d) (by linarith only [e1,H.non (r+d),H.small])
  have b1 : b (r+d)=u:=by linarith only [e1,f1]
  have e2:=H.row (2*r)
  rw [show 2*r-r=r by ring,br] at e2
  have z2 : b (2*r-d)=0:=(H.early _ (by omega)).resolve_right (by
    intro eq;linarith only [e2,H.cap (2*r),eq,H.non (2*r),mul_pos H.pos (sub_pos.mpr H.small)])
  rw [z2,add_zero] at e2
  have f2:=H.filled (i:=2*r) (by linarith only [e2,H.non (2*r),mul_pos H.pos (sub_pos.mpr H.small)])
  have b2 : b (2*r)=1-u+u^2:=by nlinarith only [e2,f2]
  have b2pos : 0<b (2*r):=by linarith only [b2,H.small,sq_nonneg u]
  have e3:=H.row (3*r-d)
  rw [show 3*r-d-r=2*r-d by ring,z2,mul_zero,add_zero] at e3
  have old:=H.early (3*r-d-d) (by omega)
  have bit3 : b (3*r-d)=0 ∨ b (3*r-d)=1:=by
    rcases H.bit (3*r-d) with h|h <;> rcases old with o|o <;>
      first | exact Or.inl (by linarith only [h,e3,o,H.non (3*r-d)]) | exact Or.inr (by linarith only [h,e3,o])
  have end3:=H.row (3*r)
  rw [show 3*r-r=2*r by ring] at end3
  have z3:=bit3.resolve_right (by intro eq;linarith only [eq,end3,H.cap (3*r),H.non (3*r),mul_pos H.pos b2pos])
  have e4:=H.row (2*r+d)
  rw [show 2*r+d-r=r+d by ring,show 2*r+d-d=2*r by ring,b1] at e4
  have f4:=H.filled (i:=2*r+d) (by linarith only [e4,H.non (2*r+d),mul_self_nonneg u,b2pos])
  have e5:=H.row (r+2*d)
  rw [show r+2*d-r=2*d by ring,show r+2*d-d=r+d by ring,b1] at e5
  have f5:=H.filled (i:=r+2*d) (by linarith only [e5,H.non (r+2*d),mul_nonneg H.pos.le (H.non (2*d)),H.pos])
  exact ⟨z2,z3,b1,by nlinarith only [e4,f4,b2],by linarith only [e5,f5]⟩

theorem ternary_late_bit {b f u r d} (H : TernaryRows b f u r d) (rd : r<d)
    (past : 3*r<2*d) : b (4*r-d)≠u := by
  have z:=(ternary_middle H rd).2.1
  have row:=H.row (4*r-d)
  rw [show 4*r-d-r=3*r-d by ring,z,mul_zero,add_zero] at row
  rcases H.bit (4*r-d) with v|v <;> rcases H.early (4*r-d-d) (by omega) with w|w <;>
    intro eq <;> linarith only [v,w,row,eq,H.small,H.pos]

theorem ternary_resonance {b f u r d} (H : TernaryRows b f u r d) (rp : 0<r) (res : d=3*r) : False := by
  have h1:=H.row r
  rw [sub_self,H.zero,mul_one,H.neg (r-d) (by omega),add_zero] at h1
  have f1:=H.filled (i:=r) (by linarith only [h1,H.non r,H.pos])
  have h2:=H.row (2*r)
  rw [show 2*r-r=r by ring,H.neg (2*r-d) (by omega),add_zero] at h2
  have f2:=H.filled (i:=2*r) (by nlinarith only [h2,H.non (2*r),mul_pos H.pos (show 0<b r by linarith only [h1,f1,H.small])])
  have pos2 : 0<b (2*r):=by nlinarith only [h2,f2,h1,f1,H.small,sq_nonneg u]
  have h3:=H.row (3*r)
  rw [show 3*r-r=2*r by ring,show 3*r-d=0 by omega,H.zero] at h3
  linarith only [h3,H.cap (3*r),H.non (3*r),mul_pos H.pos pos2]

end Green28R24
