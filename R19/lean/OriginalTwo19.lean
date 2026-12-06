import TwoSites19
import Sides19
noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18
namespace Green28R19

/-- A third value at exactly two specified exponents, allowing initial zeros in either factor. -/
theorem two_third_positions {A B : Poly} {t l h : ℕ} {w : ℝ}
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (sole : fracs A={t}) (three : (weightValues B).card=3) (wt : w∈weightValues B)
    (nu : w≠A.coeff t) (nv : w≠1-A.coeff t) (lt : l<h) (bl : B.coeff l=w) (bh : B.coeff h=w)
    (only : ∀ j,B.coeff j=w → j=l ∨ j=h) :
    (A.coeff t)^2+A.coeff t=1 ∧ w=A.coeff t*(1-A.coeff t) ∧
      ∀ p∈units A,∀ r∈units A,l+p≠h+r := by
  obtain ⟨a,b,U,V,su,sv,N⟩:=split_lowest ma mb ha hb bits
  have inj : Function.Injective (a+·):=fun _ _ e=>Nat.add_left_cancel e
  have one : (fracs A).card=1:=by rw [sole,card_singleton]
  rw [←su,fracs_shift,card_image_of_injective _ inj] at one
  obtain ⟨k,ok⟩:=card_eq_one.mp one
  have P : Single U V k:=⟨N,ok⟩
  have et : a+k=t:=by simpa [←su,fracs_shift,ok] using sole
  have ct : A.coeff t=U.coeff k:=by rw [←su,←et,coeff_X_pow_mul',if_pos (by omega),show a+k-a=k by omega]
  rw [ct] at nu nv ⊢
  rw [←sv,weightValues_shift] at three wt
  obtain ⟨v,av,_,all⟩:=alphabet_of_three P three
  have ev : w=v:=((all _ wt).resolve_left nu).resolve_left nv
  subst v
  obtain ⟨f,hf⟩:=actual_families P three av wt all
  obtain ⟨W,eu,_,word⟩:=actual_word P three av wt all
  have cf (n : ℕ) : V.coeff n=B.coeff (b+n) := by
    rw [←sv,coeff_X_pow_mul',if_pos (by omega),show b+n-b=n by omega]
  have at_site {n : ℕ} (hit : B.coeff n=w) : W.β ((n:ℤ)-b)=w := by
    have bn : b≤n:=by
      by_contra! small
      rw [←sv,coeff_X_pow_mul',if_neg (by omega)] at hit
      exact av.wp.ne hit
    rw [word,←show ((n-b:ℕ):ℤ)=(n:ℤ)-b by omega,zcoeff_nat,cf,show b+(n-b)=n by omega,hit]
  have at_l:=at_site bl
  have at_h:=at_site bh
  have allsites (z : ℤ) (e : W.β z=w) : z=(l:ℤ)-b ∨ z=(h:ℤ)-b := by
    rw [word] at e
    by_cases nn : 0≤z
    · rw [show zcoeff V z=V.coeff z.toNat from if_pos nn,cf] at e
      have :=Int.toNat_of_nonneg nn
      rcases only _ e with e|e <;> omega
    · rw [show zcoeff V z=0 from if_neg nn] at e
      exact (av.wp.ne e).elim
  have ord : (l:ℤ)-b<(h:ℤ)-b:=by omega
  obtain ⟨q,co⟩:=W.two_third_spectrum ord at_l at_h allsites hf
  refine ⟨q,co,?_⟩
  have dis:=W.two_translates ord at_l at_h allsites q co
  rw [eu] at dis
  rw [←su,units_shift]
  intro p mp r mr eq
  obtain ⟨p',m',ep⟩:=mem_image.mp mp
  obtain ⟨r',m'',er⟩:=mem_image.mp mr
  exact dis _ m' _ m'' (by omega)
end Green28R19
