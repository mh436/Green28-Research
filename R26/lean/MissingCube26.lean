import FirstLoss26

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26

theorem third_diff (M:ℤ[X]) (a j:ℕ) : ((stepMask a)^3*M).coeff j=
    M.coeff j-3*shifted M a j+3*shifted M (2*a) j-shifted M (3*a) j :=by
  have eq:(stepMask a)^3*M=M-C 3*(X^a*M)+C 3*(X^(2*a)*M)-X^(3*a)*M:=by
    dsimp only [stepMask];rw [show 2*a=a*2 by omega,show 3*a=a*3 by omega,pow_mul,pow_mul];norm_num;ring
  rw [eq,coeff_sub,coeff_add,coeff_sub,coeff_C_mul,coeff_C_mul,shift_coeff,shift_coeff,shift_coeff]

theorem missing_cube_identity {P D L:ℤ[X]} {i a:ℕ} (ai:a<i) (shape:P*stepMask a=1+X^i*L) :
    let M:=P^3*D
    D.coeff (i+a)=((stepMask a)^3*M).coeff (i+a)-3*((stepMask a)^3*(L*M)).coeff a :=by
  let M:=P^3*D
  let E:=X^i*L
  let U:=(stepMask a)^3*M
  have core:U=(1+E)^3*D:=by dsimp only [U,M,E];rw [←shape];ring
  have main:D=U-C 3*(X^i*(L*U))+X^(2*i)*((6+8*E+3*E^2)*L^2*D):=by
    rw [core,show 2*i=i*2 by omega,pow_mul];dsimp only [E];norm_num;ring
  have val:=congrArg (fun R:ℤ[X]=>R.coeff (i+a)) main
  simp only [coeff_add,coeff_sub,coeff_C_mul,coeff_X_pow_mul',if_pos (show i≤i+a by omega),
    Nat.add_sub_cancel_left,if_neg (show ¬2*i≤i+a by omega),add_zero] at val
  have commute:L*U=(stepMask a)^3*(L*M):=by dsimp only [U];ring
  rw [commute] at val;exact val

/-- The center i+a can include the first fractional translate in the norm cofactor. -/
theorem mass_at_most_one {A B:Poly} {r a s j:ℕ} {m D:ℤ[X]} (G:Grid A B r a)
    (H:Side A B r s 0 m (unitMask A) D) (tr:m.coeff 3= -1) (near:j<r+a) :
    ((unitMask A)^3*D).coeff j≤1 :=by
  let P:=unitMask A
  have long:=G.long
  have nn:0≤shifted (P^2*D) r j:=by
    apply shifted_nonneg_if
    intro fit
    have early:j-r<a:=by omega
    have pref:=equal_prefix_powers H.p0 H.d0 (P:=P) (t:=j-r) (mask_prefix_one G.S.a0 G.least early)
    have b:=G.S.hb (j-r)
    rw [(H.low (j-r) (by omega)).1] at b
    change 0≤((P^3*D).coeff (j-r):ℝ) at b
    rw [pref _ 3 le_rfl] at b
    rw [pref _ 2 le_rfl];exact_mod_cast b
  have row:=H.first_two tr j (by omega)
  change B.coeff j=(((P^3*D).coeff j):ℝ)+(1-A.coeff r)*(shifted (P^2*D) r j:ℝ) at row
  have prod:=mul_nonneg (sub_nonneg.mpr G.S.below.le) (show (0:ℝ)≤shifted (P^2*D) r j by exact_mod_cast nn)
  have ub:=G.S.toNormalized.ub j
  exact_mod_cast (show (((P^3*D).coeff j):ℝ)≤1 by linarith only [row,prod,ub])

theorem first_loss_cube {A B:Poly} {r a i s:ℕ} {m D:ℤ[X]} (G:Grid A B r a)
    (H:Side A B r s 0 m (unitMask A) D) (tr:m.coeff 3= -1)
    (lo:2*a<i) (early:i<r) (prev:(unitMask A).coeff (i-a)=1) (absent:(unitMask A).coeff i=0)
    (before:∀j<i,((unitMask A)*stepMask a).coeff j=(1:ℤ[X]).coeff j) :
    D.coeff (i+a)≤ -8 :=by
  let P:=unitMask A
  let M:=P^3*D
  have ap:=G.ap
  have long:=G.long
  obtain ⟨L,shape,l0,lv⟩:=first_loss_polynomial (P:=P) (by omega) before prev absent (unitMask_bits A) (by omega)
  have low (j:ℕ) (small:j<r):B.coeff j=(M.coeff j:ℝ):=(H.low j small).1
  have nn (j:ℕ) (small:j<r):0≤M.coeff j:=by
    exact_mod_cast (show (0:ℝ)≤M.coeff j by rw [←low j small];exact G.S.hb j)
  have m0:M.coeff 0=1:=by exact_mod_cast (low 0 (by omega)).symm.trans G.S.b0
  have ma:M.coeff a=0:=by exact_mod_cast (low a (by omega)).symm.trans (G.S.least_unit_contact G.au ap G.least).1
  have au:A.coeff (i-a)=1:=by by_contra ne;rw [unitMask_coeff,if_neg ne] at prev;contradiction
  have old:M.coeff (i-a)=0:=by exact_mod_cast (low (i-a) (by omega)).symm.trans (opposite_unit_hole G.S (by omega) au)
  have edge:0≤(L*M).coeff a:=by
    rw [coeff_mul];apply sum_nonneg
    rintro ⟨z,w⟩ hit
    have eq:z+w=a:=mem_antidiagonal.mp hit
    by_cases zz:z=0
    · rw [show w=a by omega,ma,mul_zero]
    exact mul_nonneg (lv z (by omega) (by omega)) (nn w (by omega))
  have next:=missing_cube_identity (D:=D) (by omega : a<i) shape
  change D.coeff (i+a)=((stepMask a)^3*M).coeff (i+a)-3*((stepMask a)^3*(L*M)).coeff a at next
  rw [third_diff,third_diff] at next
  simp only [shifted,if_pos (show a≤i+a by omega),if_pos (show 2*a≤i+a by omega),
    if_pos (show 3*a≤i+a by omega),if_pos le_rfl,if_neg (show ¬2*a≤a by omega),
    if_neg (show ¬3*a≤a by omega),Nat.add_sub_cancel,Nat.sub_self,show i+a-2*a=i-a by omega,
    show i+a-3*a=i-2*a by omega,old,mul_coeff_zero,l0,m0] at next
  have cap:M.coeff (i+a)≤1:=mass_at_most_one G H tr (by omega)
  have non:=nn i early
  have other:=nn (i-2*a) (by omega)
  omega

end Green28R26
