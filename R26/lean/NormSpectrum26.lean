import FourthNorm26
import QuarticBand24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26

theorem norm_fourth_bound {A B:Poly} {r a:ℕ} (G:Grid A B r a) {s:ℕ} {m D:ℤ[X]}
    (H:Side A B r s 0 m (unitMask A) D) (tr:m.coeff 3= -1)
    (two:(unitMask A).coeff (2*a)=1) :
    D.coeff (4*a)≤12*(unitMask A).coeff (3*a)-8 :=by
  let P:=unitMask A
  let M:=P^3*D
  have long:=G.long
  have ap:=G.ap
  obtain ⟨L,shape,l0⟩:=long_mask G.S G.dg G.pal G.au ap G.least long two
  have un:A.coeff (2*a)=1:=by by_contra ne;rw [unitMask_coeff,if_neg ne] at two;omega
  have ba:=opposite_unit_hole G.S (Nat.pos_of_ne_zero ap) (mem_units.mp G.au)
  have b2:=opposite_unit_hole G.S (by omega : 0<2*a) un
  have low (j:ℕ) (early:j<r):B.coeff j=(M.coeff j:ℝ):=(H.low j early).1
  have m0:M.coeff 0=1:=by exact_mod_cast (low 0 (by omega)).symm.trans G.S.b0
  have ma:M.coeff a=0:=by exact_mod_cast (low a (by omega)).symm.trans ba
  have m2:M.coeff (2*a)=0:=by exact_mod_cast (low (2*a) (by omega)).symm.trans b2
  have nz:0≤((P-1)*M).coeff (4*a):=by
    rw [coeff_mul]
    apply sum_nonneg
    rintro ⟨p,j⟩ mem
    have e:p+j=4*a:=mem_antidiagonal.mp mem
    by_cases early:p<a
    · rw [coeff_sub,show P.coeff p=(1:ℤ[X]).coeff p from mask_prefix_one G.S.a0 G.least early _ le_rfl,sub_self,zero_mul]
    have nn:=G.S.hb j
    rw [low j (by omega)] at nn
    have bit:=bit_bounds (unitMask_bits A p)
    change 0≤(P-1).coeff p*M.coeff j
    rw [coeff_sub,coeff_one,if_neg (show p≠0 by omega),sub_zero]
    exact mul_nonneg bit.1 (by exact_mod_cast nn)
  have nn:0≤shifted (P^2*D) r (4*a):=by
    apply shifted_nonneg_if
    intro fit
    have early:4*a-r<a:=by omega
    have pref:=equal_prefix_powers H.p0 H.d0 (P:=P) (t:=4*a-r) (mask_prefix_one G.S.a0 G.least early)
    have b:=G.S.hb (4*a-r)
    rw [low _ (by omega)] at b
    change 0≤((P^3*D).coeff (4*a-r):ℝ) at b
    rw [pref _ 3 le_rfl] at b
    rw [pref _ 2 le_rfl];exact_mod_cast b
  have row:=H.first_two tr (4*a) (by omega)
  change B.coeff (4*a)=(M.coeff (4*a):ℝ)+(1-A.coeff r)*(shifted (P^2*D) r (4*a):ℝ) at row
  have prod:=mul_nonneg (sub_nonneg.mpr G.S.below.le) (show (0:ℝ)≤shifted (P^2*D) r (4*a) by exact_mod_cast nn)
  have ub:=G.S.toNormalized.ub (4*a)
  have mm:M.coeff (4*a)≤1:=by exact_mod_cast (show (M.coeff (4*a):ℝ)≤1 by linarith only [row,ub,prod])
  have eq:=inverse_cube_fourth (D:=D) (Nat.pos_of_ne_zero ap) shape
  change D.coeff (4*a)=M.coeff (4*a)-3*((P-1)*M).coeff (4*a)+6*M.coeff (2*a)+2*M.coeff a+
    (12*L.coeff 0-9)*M.coeff 0 at eq
  rw [m2,ma,m0,l0,mul_one] at eq;omega

theorem grid_nine_zero : ∀b:Bool,(gridTags 1 0 (bitInt b) 0).card=9 ∧
    ∀v∈gridTags 1 0 (bitInt b) 0,v.1=3 → v.2<8 :=by decide

theorem long_ten_of_third_hole {A B:Poly} {r a:ℕ} (G:Grid A B r a)
    (two:(unitMask A).coeff (2*a)=1) (three:(unitMask A).coeff (3*a)=0) :
    10≤(weightValues B).card :=by
  have ap:=G.ap
  have long:=G.long
  obtain ⟨L,shape,l0⟩:=long_mask G.S G.dg G.pal G.au ap G.least long two
  have vs:=G.mask_coeffs
  have z:=vs.2.2.1
  change (unitMask A-1).coeff (2*a)=G.z at z
  rw [coeff_sub,coeff_one,if_neg (show 2*a≠0 by omega),sub_zero,two] at z
  obtain ⟨_,be,bx,_,_,ze,_⟩:=G.limits
  have e:G.e=0:=by rcases be with b|b <;> omega
  have zz:(unitMask A-1)*G.G=X^a*G.G+X^(2*a)*G.G+X^(3*a)*(L*G.G):=by rw [shape];ring
  have y:G.y=0:=by
    change ((unitMask A-1)*G.G).coeff (3*a)=0
    rw [zz,coeff_add,coeff_add,coeff_X_pow_mul',if_pos (by omega),show 3*a-a=2*a by omega,
      show G.G.coeff (2*a)=0 from e,coeff_X_pow_mul',if_pos (by omega),show 3*a-2*a=a by omega,vs.2.1,
      coeff_X_pow_mul',if_pos le_rfl,Nat.sub_self,mul_coeff_zero,l0,three];ring
  obtain ⟨bit,eb⟩:∃b:Bool,bitInt b=G.x:=by rcases bx with b|b;exact ⟨false,b.symm⟩;exact ⟨true,b.symm⟩
  let T:=gridTags G.z G.e G.x G.y
  have table:T.card=9 ∧ ∀v∈T,v.1=3 → v.2<8:=by dsimp [T];rw [←z,e,y,←eb];exact grid_nine_zero bit
  obtain ⟨D,H⟩:=side_exists (k:=0) G.S G.dg
  have tr:=quartic_trace_and_second G.S.ma G.S.mb G.S.ha G.S.hb G.S.bits G.S.sole
    ((rational_min_degree (factor_integral G.S.ma G.S.mb G.S.bits r)).trans G.dg)
  have bd:=norm_fourth_bound G H (by omega) two
  rw [three] at bd
  let v:ℕ×ℤ:=(3,-D.coeff (4*a))
  have outside:v∉T:=by intro hit;have smaller:=table.2 v hit rfl;dsimp [v] at smaller;omega
  have witnessed:Witnessed A B r (insert v T):=by
    intro l mem;rcases mem_insert.mp mem with eq|old
    · subst l
      have rep:=quartic_cofactor G.S G.dg H.actual (3*r+4*a)
      rw [shift_at] at rep
      exact ⟨by change 0<3;decide,by change 3<_;rw [G.dg];decide,by dsimp [v];omega,_,rep⟩
    exact G.witnesses _ old
  have grow:=tag_bound G.S witnessed
  rwa [card_insert_of_not_mem outside,table.1] at grow

end Green28R26
