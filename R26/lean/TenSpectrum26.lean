import MissingCube26
import OriginalSpectrum25

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26

theorem occupied_tags {A B:Poly} {r a:ℕ} (G:Grid A B r a)
    (two:(unitMask A).coeff (2*a)=1) (three:(unitMask A).coeff (3*a)=1) :
    Witnessed A B r (gridTags 1 0 0 1) :=by
  have ap:=G.ap
  obtain ⟨L,shape,l0⟩:=long_mask G.S G.dg G.pal G.au ap G.least G.long two
  have vs:=G.mask_coeffs
  have z:=vs.2.2.1
  change (unitMask A-1).coeff (2*a)=G.z at z
  rw [coeff_sub,coeff_one,if_neg (show 2*a≠0 by omega),sub_zero,two] at z
  obtain ⟨_,be,bx,_,_,ze,xy⟩:=G.limits
  have e:G.e=0:=by rcases be with b|b <;> omega
  have zz:(unitMask A-1)*G.G=X^a*G.G+X^(2*a)*G.G+X^(3*a)*(L*G.G):=by rw [shape];ring
  have y:G.y=1:=by
    change ((unitMask A-1)*G.G).coeff (3*a)=1
    rw [zz,coeff_add,coeff_add,coeff_X_pow_mul',if_pos (by omega),show 3*a-a=2*a by omega,
      show G.G.coeff (2*a)=0 from e,coeff_X_pow_mul',if_pos (by omega),show 3*a-2*a=a by omega,vs.2.1,
      coeff_X_pow_mul',if_pos le_rfl,Nat.sub_self,mul_coeff_zero,l0,three,vs.1];ring
  have x:G.x=0:=by rcases bx with b|b <;> omega
  simpa only [←z,e,x,y] using G.witnesses

theorem grid_cubic_upper : ∀w∈gridTags 1 0 0 1,w.1=3 → w.2≤3 :=by decide

/-- A missing grid unit supplies a new quadratic tag and a distinct new cubic tag one step later. -/
theorem least_loss_ten {A B:Poly} {r a i:ℕ} (G:Grid A B r a) (after:2*a<i) (early:i<r)
    (prev:(unitMask A).coeff (i-a)=1) (absent:(unitMask A).coeff i=0)
    (quadratic:2≤(G.I^2*G.G).coeff i)
    (before:∀j<i,(unitMask A*stepMask a).coeff j=(1:ℤ[X]).coeff j)
    (tags:Witnessed A B r (gridTags 1 0 0 1)) : 10≤(weightValues B).card :=by
  obtain ⟨D,H⟩:=side_exists (k:=0) G.S G.dg
  have tr:=quartic_trace_and_second G.S.ma G.S.mb G.S.ha G.S.hb G.S.bits G.S.sole
    ((rational_min_degree (factor_integral G.S.ma G.S.mb G.S.bits r)).trans G.dg)
  have low:=first_loss_cube G H (by omega) after early prev absent before
  let p:ℕ×ℤ:=(2,(G.I^2*G.G).coeff i)
  let v:ℕ×ℤ:=(3,-D.coeff (i+a))
  let T:=gridTags 1 0 0 1
  have outside:p∉T:=by intro hit;have u:=grid_square hit;omega
  have different:v≠p:=by intro same;have e:=congrArg Prod.fst same;change 3=2 at e;contradiction
  have outside':v∉insert p T:=by
    intro hit
    have old: v∈T:=(mem_insert.mp hit).resolve_left different
    have up:=grid_cubic_upper v old rfl
    dsimp only [v] at up;omega
  have yes:Witnessed A B r (insert v (insert p T)):=by
    intro l mem
    rcases mem_insert.mp mem with eq|more
    · subst l
      have rep:=quartic_cofactor G.S G.dg H.actual (3*r+(i+a))
      rw [shift_at] at rep
      exact ⟨by change 0<3;decide,by change 3<_;rw [G.dg];decide,by dsimp [v];omega,_,rep⟩
    rcases mem_insert.mp more with eq|old
    · subst l
      have rep:=G.put early (k:=2) (by decide)
      rw [show (-1:ℤ)^2=1 by decide,one_mul] at rep
      exact ⟨by change 0<2;decide,by change 2<_;rw [G.dg];decide,by dsimp [p];omega,_,rep⟩
    exact tags _ old
  have result:=tag_bound G.S yes
  rw [card_insert_of_not_mem outside',card_insert_of_not_mem outside,show T.card=8 from grid_count_exact] at result
  exact result

theorem quartic_short_ten {A B:Poly} {t:ℕ} (S:Single A B t) (short:t<A.natDegree-t)
    (deg:(minpoly ℤ (A.coeff t)).natDegree=4) : 10≤(weightValues B).card :=by
  by_contra! small
  obtain ⟨a,au,ap,least⟩:=least_positive_unit S
  obtain ⟨no,_,n⟩:=short_mask_facts S short au ap least deg
  obtain ⟨two,three,long⟩:=n (by omega)
  obtain ⟨_,_,pal⟩:=short_quartic_shape S short au ap least deg
  obtain ⟨G⟩:=grid_exists S deg pal au ap least (by omega)
  let P:=unitMask A
  have cut:¬InverseAt P (stepMask a) t:=by
    intro pre
    have at_t:P.coeff t=0:=by rw [unitMask_coeff,if_neg S.fraction.2]
    have old:=Green28R25.short_quartic_hole S short au ap least deg
    have end_eq:(P*stepMask a).coeff t=(1:ℤ[X]).coeff t:=by
      rw [step_coeff (by omega),at_t,old,coeff_one,if_neg (show t≠0 by omega)];rfl
    apply no
    obtain ⟨R,e⟩:=X_pow_dvd_iff.mpr (show ∀j<t+1,(P*stepMask a-1).coeff j=0 by
      intro j lo
      rw [coeff_sub,sub_eq_zero]
      rcases lt_or_eq_of_le (show j≤t by omega) with fit|rfl
      · simpa only [one_mul] using pre.prefix 1 fit
      exact end_eq)
    refine ⟨R,?_⟩;change P*stepMask a=_;rw [←e];ring
  obtain ⟨i,early,ai,prev,absent,hi,before⟩:=first_loss G le_rfl cut
  have pre:=first_four_prefix G (N:=4*a) (by omega) le_rfl two three
  have after:2*a<i:=by
    by_contra! near
    have rd:=pre.prefix 1 (i:=i) (by omega)
    rw [one_mul,step_coeff ai.le,prev,absent,coeff_one,if_neg (show i≠0 by omega)] at rd
    omega
  have lim:=least_loss_ten G after early prev absent hi before (occupied_tags G two three)
  omega

theorem normalized_ten {A B:Poly} {t:ℕ} (S:Single A B t) : 10≤(weightValues B).card :=by
  by_cases four:(minpoly ℤ (A.coeff t)).natDegree=4
  · by_cases short:t<A.natDegree-t
    · exact quartic_short_ten S short four
    have diff:=(opposite_zero S).2
    have ends:=S.ends
    have rd:=reverse_degree_eq S.a0
    rw [←Green28R18.reverse_values B]
    exact quartic_short_ten S.reflected (by rw [rd];omega) (by rwa [Green28R25.reversed_weight S])
  have deg:=normalized_degree_ge_four S
  have bound:=Green28R25.normalized_three_columns S
  omega

/-- A single strictly fractional position forces ten distinct opposite fractional values at every algebraic degree. -/
theorem single_fraction_ten {A B:Poly} {t:ℕ} (ma:A.Monic) (mb:B.Monic) (ha:Nonneg A) (hb:Nonneg B)
    (bits:Binary (A*B)) (sole:fracs A={t}) :
    max 10 (3*(minpoly ℚ (A.coeff t)).natDegree-5)≤(weightValues B).card :=by
  obtain ⟨U,V,j,S,c,w⟩:=normalize_single ma mb ha hb bits sole
  rw [rational_min_degree (factor_integral ma mb bits t),←c,←w]
  exact max_le (normalized_ten S) (Green28R25.normalized_three_columns S)

theorem single_fraction_ten_right {A B:Poly} {t:ℕ} (ma:A.Monic) (mb:B.Monic) (ha:Nonneg A) (hb:Nonneg B)
    (bits:Binary (A*B)) (sole:fracs B={t}) :
    max 10 (3*(minpoly ℚ (B.coeff t)).natDegree-5)≤(weightValues A).card :=
  single_fraction_ten mb ma hb ha (by rwa [mul_comm]) sole

end Green28R26
