import GoldSide20
import OriginalTwo19
noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18 Green28R19
namespace Green28R20

def AtTwoSites (B : Poly) (w : ℝ) := ∃ l h : ℕ,l<h ∧ B.coeff l=w ∧ B.coeff h=w ∧
  ∀ z,B.coeff z=w → z=l ∨ z=h

theorem atTwo_reverse {B : Poly} {w} (nw : w≠0) (pair : AtTwoSites B w) : AtTwoSites B.reverse w := by
  obtain ⟨l,h,lt,bl,bh,only⟩:=pair
  have hd:=le_natDegree_of_ne_zero (show B.coeff h≠0 by rwa [bh])
  refine ⟨revAt B.natDegree h,revAt B.natDegree l,?_,?_,?_,?_⟩
  · rw [revAt_le hd,revAt_le (by omega : l≤B.natDegree)];omega
  · rwa [coeff_reverse,revAt_invol]
  · rwa [coeff_reverse,revAt_invol]
  · intro j e
    rw [coeff_reverse] at e
    rcases only _ e with q|q
    · exact Or.inr (by rw [←q,revAt_invol])
    · exact Or.inl (by rw [←q,revAt_invol])

theorem exists_gold_pair {A B : Poly} {t : ℕ} {w}
    (P : Single A B t) (three : (weightValues B).card=3)
    (al : Alphabet (A.coeff t) w) (wt : w∈weightValues B)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w)
    {l h : ℕ} (ord : l<h) (bl : B.coeff l=w) (bh : B.coeff h=w)
    (only : ∀ z,B.coeff z=w → z=l ∨ z=h) :
    ∃ (W : Word (A.coeff t) w) (G : GoldPair W), W.U=units A ∧ W.t=t ∧ W.β=zcoeff B ∧ G.l=l ∧ G.h=h := by
  obtain ⟨q,co,_⟩:=two_third_positions P.ma P.mb P.ha P.hb P.bits P.sole three wt al.wu al.wv ord bl bh only
  have frac : l∈fracs B:=mem_fracs.mpr ⟨bl ▸ al.wp.ne',bl ▸ al.wb.ne⟩
  obtain ⟨p,mp,b,mb,pt,tb,el,eh⟩:=two_sites_force_midpoint P three ord frac (by rw [bl];exact al.wu) (by rw [bl];exact al.wv)
    (bh.trans bl.symm) (fun j e=>only j (e.trans bl))
  obtain ⟨W,U,T,word⟩:=actual_word P three al wt all
  have minA : ∀ i∈W.U,i≠0 → W.a≤i:=by
    obtain ⟨j,least⟩:=first_unit_exists P
    have ju:=(P.least_unit_contact least.member least.positive.ne' least.least).2
    have ja : W.a≤j:=by
      by_contra! bad
      have val : W.β ((j+t:ℕ):ℤ)=A.coeff t :=by rw [word,zcoeff_nat,ju]
      rcases W.band ((j+t:ℕ):ℤ) (by omega) with e|e|e
      · exact al.up.ne' (val.symm.trans e)
      · exact al.ub.ne (val.symm.trans e)
      · exact uv_distinct al (val.symm.trans e)
    intro i mi inz
    exact ja.trans (least.least i (U ▸ mi) inz)
  let G : GoldPair W := {
    l:=l,h:=h,lt:=by exact_mod_cast ord
    bl:=by rw [word,zcoeff_nat,bl]
    bh:=by rw [word,zcoeff_nat,bh]
    only:=by
      intro j e
      rw [word] at e
      by_cases nn : 0≤j
      · rw [show zcoeff B j=B.coeff j.toNat from if_pos nn] at e
        have cast:=Int.toNat_of_nonneg nn
        rcases only _ e with e|e <;> omega
      · exact (al.wp.ne ((zcoeff_neg B (by omega)).symm.trans e)).elim
    F:=⟨by decide,by norm_num;linarith only [q],co⟩
    beta0:=by rw [word,show (0:ℤ)=((0:ℕ):ℤ) by rfl,zcoeff_nat,P.b0]
    least:=minA
    p:=p,q:=b,pm:=U.symm ▸ mp,qm:=U.symm ▸ mb,ep:=by omega,eq:=by omega }
  exact ⟨W,G,U,T,word,rfl,rfl⟩

theorem normalized_pair_low {A B : Poly} {t : ℕ} {w}
    (P : Single A B t) (three : (weightValues B).card=3)
    (al : Alphabet (A.coeff t) w) (wt : w∈weightValues B)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w)
    (pair : AtTwoSites B w) : 4≤(leftUnits A t).card := by
  obtain ⟨l,h,ord,bl,bh,only⟩:=pair
  obtain ⟨W,G,U,T,_,_,_⟩:=exists_gold_pair P three al wt all ord bl bh only
  simpa only [Word.low,leftUnits,U,T] using G.low_four

theorem normalized_pair_sides {A B : Poly} {t : ℕ} {w}
    (P : Single A B t) (three : (weightValues B).card=3) (al : Alphabet (A.coeff t) w)
    (wt : w∈weightValues B) (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w)
    (pair : AtTwoSites B w) : 4≤(leftUnits A t).card ∧ 4≤(rightUnits A t).card := by
  refine ⟨normalized_pair_low P three al wt all pair,?_⟩
  have ends:=P.ends
  have u : A.reverse.coeff (A.natDegree-t)=A.coeff t:=by
    rw [coeff_reverse,revAt_le (by omega),show A.natDegree-(A.natDegree-t)=t by omega]
  have vr:=reverse_values B
  have r:=normalized_pair_low P.reflected (by rwa [vr]) (w:=w) (by rwa [u]) (by rwa [vr])
    (by rwa [vr,u]) (atTwo_reverse al.wp.ne' pair)
  rwa [left_reflect ends.2.le,card_map] at r

theorem original_pair_sides {A B : Poly} {t : ℕ} {w}
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (sole : fracs A={t}) (three : (weightValues B).card=3) (wt : w∈weightValues B)
    (nu : w≠A.coeff t) (nv : w≠1-A.coeff t) (pair : AtTwoSites B w) :
    4≤(leftUnits A t).card ∧ 4≤(rightUnits A t).card := by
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
  obtain ⟨l,h,ord,bl,bh,only⟩:=pair
  have lb : b≤l:=by
    by_contra! small
    rw [←sv,coeff_X_pow_mul',if_neg (by omega)] at bl
    exact al.wp.ne bl
  have cf (n : ℕ) : Y'.coeff n=B.coeff (b+n) := by
    rw [←sv,coeff_X_pow_mul',if_pos (by omega),show b+n-b=n by omega]
  have pair' : AtTwoSites Y' w := by
    refine ⟨l-b,h-b,by omega,?_,?_,?_⟩
    · rw [cf,show b+(l-b)=l by omega,bl]
    · rw [cf,show b+(h-b)=h by omega,bh]
    · intro n e;rw [cf] at e;rcases only _ e with a|a <;> omega
  rw [←su,←et,(shift_sides X' k a).1,(shift_sides X' k a).2]
  exact normalized_pair_sides P three al wt all pair'

end Green28R20
