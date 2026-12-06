import ActualWord
import Occurrences

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R17 Green28R18 Green28R13.Examples
namespace Green28R19

def sites {ι} (S : Finset ι) (f : ι→ℝ) (x : ℝ) := S.filter (fun i=>f i=x)
def num {ι} (S : Finset ι) (f : ι→ℝ) (x : ℝ) := (sites S f x).card

theorem counted {ι S f x} {i : ι} (h : i∈S) (hit : f i=x) : 0<num S f x :=
  card_pos.mpr ⟨i,mem_filter.mpr ⟨h,hit⟩⟩

theorem find_counted {ι} {S : Finset ι} {f x} (h : 0<num S f x) : ∃ i∈S,f i=x := by
  obtain ⟨i,hi⟩:=card_pos.mp h
  exact ⟨i,(mem_filter.mp hi).1,(mem_filter.mp hi).2⟩

theorem count_only {ι} [DecidableEq ι] {S : Finset ι} {f x} {i : ι}
    (mem : i∈S) (hit : f i=x) (only : ∀ j∈S,f j=x → j=i) : num S f x=1 := by
  apply card_eq_one.mpr
  exact ⟨i,by ext j; rw [sites,mem_filter,mem_singleton];exact ⟨fun h=>only j h.1 h.2,fun e=>e ▸ ⟨mem,hit⟩⟩⟩

theorem count_mass {ι} [DecidableEq ι] (S : Finset ι) (f : ι→ℝ) {u w} (alpha : Alphabet u w)
    (all : ∀ i∈S,f i=0 ∨ f i=1 ∨ f i=u ∨ f i=1-u ∨ f i=w) :
    (∑ i∈S,f i)=(num S f 1:ℝ)+(num S f u:ℝ)*u+(num S f (1-u):ℝ)*(1-u)+(num S f w:ℝ)*w := by
  classical
  have uz:=alpha.up.ne';have uo:=alpha.ub.ne;have wz:=alpha.wp.ne';have wo:=alpha.wb.ne
  have vz : 1-u≠0:=(sub_pos.mpr alpha.ub).ne'
  have vo : 1-u≠1:=by have :=alpha.up;linarith
  have uv:=uv_distinct alpha
  have wu:=alpha.wu;have wv:=alpha.wv
  have split (i) (hi : i∈S) : f i=(if f i=1 then 1 else 0)+(if f i=u then u else 0)+
      (if f i=1-u then 1-u else 0)+(if f i=w then w else 0) := by
    rcases all i hi with e|e|e|e|e <;>
      simp [e,uz,uz.symm,uo,uo.symm,wz,wz.symm,wo,wo.symm,vz,vz.symm,vo,vo.symm,uv,uv.symm,wu,wu.symm,wv,wv.symm]
  rw [sum_congr rfl split]
  simp only [sum_add_distrib,←sum_filter,sum_const,nsmul_eq_mul,num,sites,mul_one]

structure Word (u w : ℝ) where
  alpha : Alphabet u w
  U : Finset ℕ
  t : ℕ
  a : ℕ
  a_pos : 0<a
  a_lt : a<t
  zero_mem : 0∈U
  a_mem : a∈U
  t_not : t∉U
  β : ℤ→ℝ
  values : ∀ z,β z=0 ∨ β z=1 ∨ β z=u ∨ β z=1-u ∨ β z=w
  at_t : β t=1-u
  contact : β ((t:ℤ)+a)=u
  early : ∀ z, z<(t:ℤ) → β z=0 ∨ β z=1
  band : ∀ z, z<(t:ℤ)+a → β z=0 ∨ β z=1 ∨ β z=1-u
  lift_unit : ∀ z, z<(t:ℤ)+a → β z=1-u → β (z-t)=1
  first : ∀ x, x=u ∨ x=1-u ∨ x=w → ∃ n : ℤ,β n=x ∧ ∀ j<n,β j≠x
  bits : ∀ z, IsBit (u*β z+∑ i∈U,β ((t:ℤ)+z-i))

private theorem sum_zcoeff (B : Poly) (U : Finset ℕ) (z : ℤ) :
    zcoeff (ofSet U*B) z=∑ i∈U,zcoeff B (z-i) := by
  classical
  induction U using Finset.induction_on with
  | empty => simp [ofSet,zcoeff]
  | @insert i S hi ih =>
    simp only [ofSet,sum_insert hi,add_mul,zcoeff_add,zcoeff_shift] at ih ⊢
    rw [ih]

theorem actual_word {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3)
    {w} (alpha : Alphabet (A.coeff t) w) (wt : w∈weightValues B)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w) :
    ∃ W : Word (A.coeff t) w,W.U=units A ∧ W.t=t ∧ W.β=zcoeff B := by
  classical
  let u:=A.coeff t
  obtain ⟨a,small⟩:=first_unit_exists P
  obtain ⟨i,ui,ip,it⟩:=first_inner_unit P three
  have le:=small.least i ui ip.ne'
  have at' : a<t:=by omega
  have early (z : ℤ) (e : z<t) : zcoeff B z=0 ∨ zcoeff B z=1 := by
    by_cases n : 0≤z
    · rw [show zcoeff B z=B.coeff z.toNat from if_pos n]
      by_contra! h
      have cast:=Int.toNat_of_nonneg n
      have ge:=P.first_weight.2.2 z.toNat (mem_fracs.mpr h)
      omega
    · exact Or.inl (if_neg n)
  have lift (z : ℤ) (before : z<(t:ℤ)+a) (nz : zcoeff B z≠0) (nu : zcoeff B z≠1) :
      zcoeff B z=1-u ∧ zcoeff B (z-t)=1 := by
    have n : 0≤z:=by by_contra! h;exact nz (zcoeff_neg _ h)
    have cast:=Int.toNat_of_nonneg n
    have frac:=mem_fracs.mpr (show B.coeff z.toNat≠0 ∧ B.coeff z.toNat≠1 by
      rw [show B.coeff z.toNat=zcoeff B z from (if_pos n).symm];exact ⟨nz,nu⟩)
    have low:=P.first_weight.2.2 _ frac
    let s:=z.toNat-t
    have ez : z=((t+s:ℕ):ℤ):=by dsimp [s];omega
    have es : z-(t:ℤ)=(s:ℤ):=by omega
    have fb : t+s∈fracs B:=by rwa [show t+s=z.toNat by omega]
    have band:=initial_band P small.least (s:=s) (by omega) (by omega)
    rw [ez,zcoeff_nat,←ez,es,zcoeff_nat]
    exact ⟨band.2 fb,band.1.mp fb⟩
  have values (z : ℤ) : zcoeff B z=0 ∨ zcoeff B z=1 ∨ zcoeff B z=u ∨ zcoeff B z=1-u ∨ zcoeff B z=w := by
    by_cases n : 0≤z
    · rw [show zcoeff B z=B.coeff z.toNat from if_pos n]
      by_cases zero : B.coeff z.toNat=0
      · exact Or.inl zero
      by_cases one : B.coeff z.toNat=1
      · exact Or.inr (Or.inl one)
      exact Or.inr (Or.inr (all _ (mem_image_of_mem _ (mem_fracs.mpr ⟨zero,one⟩))))
    · exact Or.inl (if_neg n)
  have near:=P.least_unit_contact small.member small.positive.ne' small.least
  refine ⟨⟨alpha,units A,t,a,small.positive,at',mem_units.mpr P.a0,small.member,
    fun h=>P.fraction.2 (mem_units.mp h),zcoeff B,values,by simpa using P.first_weight.2.1,
    by rw [←Nat.cast_add,zcoeff_nat,Nat.add_comm];exact near.2,early,?_,?_,?_,?_⟩,rfl,rfl,rfl⟩
  · intro z he
    by_cases nz : zcoeff B z=0
    · exact Or.inl nz
    by_cases no : zcoeff B z=1
    · exact Or.inr (Or.inl no)
    exact Or.inr (Or.inr (lift z he nz no).1)
  · intro z he eq
    exact (lift z he (by rw [eq];exact (sub_pos.mpr alpha.ub).ne') (by rw [eq];have :=alpha.up;linarith)).2
  · intro x hx
    have mem : x∈weightValues B := by
      rcases hx with h|h|h
      · obtain ⟨j,f,e⟩:=P.compensating;exact mem_image.mpr ⟨j,f,e.trans h.symm⟩
      · exact mem_image.mpr ⟨t,P.first_weight.1,P.first_weight.2.1.trans h.symm⟩
      · exact h ▸ wt
    obtain ⟨j,f,e⟩:=mem_image.mp mem
    let S:=sites (fracs B) B.coeff x
    have m : S.Nonempty:=⟨j,mem_filter.mpr ⟨f,e⟩⟩
    let y:=S.min' m
    have ym : y∈S:=min'_mem _ _
    refine ⟨y,(zcoeff_nat _ _).trans (mem_filter.mp ym).2,?_⟩
    intro v vy eq
    have nx : x≠0 ∧ x≠1:=e ▸ mem_fracs.mp f
    by_cases nn : 0≤v
    · rw [show zcoeff B v=B.coeff v.toNat from if_pos nn] at eq
      have vm : v.toNat∈S:=mem_filter.mpr ⟨mem_fracs.mpr (eq ▸ nx),eq⟩
      have cast:=Int.toNat_of_nonneg nn
      have yl : y≤v.toNat:=min'_le _ _ vm
      omega
    · exact nx.1 ((if_neg nn : zcoeff B v=0) ▸ eq.symm)
  · intro z
    let n:=(t:ℤ)+z
    have bit : IsBit (zcoeff (A*B) n):=by
      by_cases nn : 0≤n
      · rw [show zcoeff (A*B) n=(A*B).coeff n.toNat from if_pos nn];exact P.bits _
      · exact Or.inl (if_neg nn)
    have mul : A*B=ofSet (units A)*B+C u*(X^t*B) := by
      conv_lhs => rw [P.decomposition,←C_mul_X_pow_eq_monomial,add_mul,mul_assoc]
    rw [mul,zcoeff_add,sum_zcoeff,zcoeff_cmul,zcoeff_shift,show n-(t:ℤ)=z by dsimp [n];omega,add_comm] at bit
    exact bit
end Green28R19
