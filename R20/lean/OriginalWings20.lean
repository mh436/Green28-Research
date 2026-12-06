import GoldWings20
import RealGoldSide20
import RowSets20
noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18 Green28R19
namespace Green28R20

def WingLaw (B : Poly) (u : ℝ) (l h : ℤ) :=
    (zcoeff B (l-(h-l))=0 ∧ zcoeff B (h+(h-l))=0) ∨
    (zcoeff B (l-(h-l))=u ∧ zcoeff B (h+(h-l))=u)

theorem normalized_pair_wings {A B : Poly} {t l h : ℕ} {w}
    (P : Single A B t) (three : (weightValues B).card=3)
    (al : Alphabet (A.coeff t) w) (wt : w∈weightValues B)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w)
    (ord : l<h) (bl : B.coeff l=w) (bh : B.coeff h=w)
    (only : ∀ z,B.coeff z=w → z=l ∨ z=h) : WingLaw B (A.coeff t) l h := by
  obtain ⟨Q,G,_,_,word,el,eh⟩:=exists_gold_pair P three al wt all ord bl bh only
  have mem (j : ℤ) : j∈mark B (A.coeff t) ↔ Q.β j=A.coeff t:=by rw [word];exact mem_mark al.up.ne'
  have both:=G.wings_synchronized _ mem
  simpa only [word,el,eh,WingLaw] using both

theorem original_pair_wings {A B : Poly} {t l h : ℕ} {w}
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (sole : fracs A={t}) (three : (weightValues B).card=3) (wt : w∈weightValues B)
    (nu : w≠A.coeff t) (nv : w≠1-A.coeff t) (ord : l<h) (bl : B.coeff l=w) (bh : B.coeff h=w)
    (only : ∀ z,B.coeff z=w → z=l ∨ z=h) : WingLaw B (A.coeff t) l h := by
  obtain ⟨a,b,X',Y',su,sv,N⟩:=split_lowest ma mb ha hb bits
  have inj : Function.Injective (a+·):=fun _ _ e=>Nat.add_left_cancel e
  have one : (fracs A).card=1:=by rw [sole,card_singleton]
  rw [←su,fracs_shift,card_image_of_injective _ inj] at one
  obtain ⟨k,ok⟩:=card_eq_one.mp one
  have P : Single X' Y' k:=⟨N,ok⟩
  have et : a+k=t:=by simpa [←su,fracs_shift,ok] using sole
  have ct : A.coeff t=X'.coeff k:=by rw [←su,←et,coeff_X_pow_mul',if_pos (by omega),show a+k-a=k by omega]
  rw [ct] at nu nv
  rw [←sv,weightValues_shift] at three wt
  obtain ⟨v,al,_,all⟩:=alphabet_of_three P three
  have ev : w=v:=((all _ wt).resolve_left nu).resolve_left nv
  subst v
  have lb : b≤l:=by
    by_contra! small
    rw [←sv,coeff_X_pow_mul',if_neg (by omega)] at bl
    exact al.wp.ne bl
  have cf (n : ℕ) : Y'.coeff n=B.coeff (b+n) := by
    rw [←sv,coeff_X_pow_mul',if_pos (by omega),show b+n-b=n by omega]
  have bl' : Y'.coeff (l-b)=w := by rw [cf,show b+(l-b)=l by omega,bl]
  have bh' : Y'.coeff (h-b)=w := by rw [cf,show b+(h-b)=h by omega,bh]
  have ol (j) (hit : Y'.coeff j=w) : j=l-b ∨ j=h-b := by
    rw [cf] at hit
    rcases only _ hit with e|e <;> omega
  have law:=normalized_pair_wings P three al wt all (show l-b<h-b by omega) bl' bh' ol
  have el : ((l-b:ℕ):ℤ)=(l:ℤ)-b:=by omega
  have eh : ((h-b:ℕ):ℤ)=(h:ℤ)-b:=by omega
  unfold WingLaw at law ⊢
  rw [el,eh] at law
  rw [ct,←sv]
  simp only [zcoeff_shift]
  convert law using 1 <;> ring_nf

end Green28R20
