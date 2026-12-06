import RealGoldSide20

noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18 Green28R19
namespace Green28R20

def signedUSites (B : Poly) (u : ℝ) : Finset ℤ :=
  (sites (fracs B) B.coeff u).image (fun n : ℕ=>(n:ℤ))

theorem signedU_card (B : Poly) (u : ℝ) : (signedUSites B u).card=num (fracs B) B.coeff u := by
  apply card_image_of_injective
  intro x y e
  exact Int.ofNat_inj.mp e

theorem signedU_mem {B : Poly} {u : ℝ} (pos : 0<u) (ub : u<1) (z : ℤ) :
    z∈signedUSites B u ↔ zcoeff B z=u := by
  constructor
  · intro m
    obtain ⟨k,mk,rfl⟩:=mem_image.mp m
    rw [zcoeff_nat]
    exact (mem_filter.mp mk).2
  · intro hit
    by_cases lo : 0≤z
    · rw [show zcoeff B z=B.coeff z.toNat from if_pos lo] at hit
      exact mem_image.mpr ⟨z.toNat,mem_filter.mpr ⟨mem_fracs.mpr ⟨by rw [hit];exact pos.ne',
        by rw [hit];exact ub.ne⟩,hit⟩,Int.toNat_of_nonneg lo⟩
    · exact (pos.ne ((zcoeff_neg B (by omega)).symm.trans hit)).elim

theorem u_beyond {A B : Poly} {t h : ℕ} {w : ℝ}
    (P : Single A B t) (three : (weightValues B).card=3) (al : Alphabet (A.coeff t) w)
    (wt : w∈weightValues B) (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w)
    (bh : B.coeff h=w) : ∃ j : ℕ,h<j ∧ B.coeff j=A.coeff t := by
  have ends:=P.ends
  have hd:=le_natDegree_of_ne_zero (show B.coeff h≠0 by rw [bh];exact al.wp.ne')
  have cu : A.reverse.coeff (A.natDegree-t)=A.coeff t:=by
    rw [coeff_reverse,revAt_le (by omega),show A.natDegree-(A.natDegree-t)=t by omega]
  have vr:=reverse_values B
  obtain ⟨W,_,_,word⟩:=actual_word P.reflected (by rwa [vr]) (w:=w) (by rwa [cu]) (by rwa [vr]) (by rwa [vr,cu])
  have hrev : W.β ((B.natDegree-h:ℕ):ℤ)=w:=by
    rw [word,zcoeff_nat,coeff_reverse,revAt_le (by omega),show B.natDegree-(B.natDegree-h)=h by omega,bh]
  have lo : W.t+W.a<B.natDegree-h := by
    by_contra! small
    rcases eq_or_lt_of_le small with e|e
    · have eq := W.contact
      rw [←Nat.cast_add,←e,hrev] at eq
      exact W.alpha.wu eq
    · rcases W.band ((B.natDegree-h:ℕ):ℤ) (by omega) with v|v|v
      · exact W.alpha.wp.ne' (hrev.symm.trans v)
      · exact W.alpha.wb.ne (hrev.symm.trans v)
      · exact W.alpha.wv (hrev.symm.trans v)
  have c:=W.contact
  rw [←Nat.cast_add,word,zcoeff_nat,coeff_reverse,revAt_le (by omega)] at c
  exact ⟨B.natDegree-(W.t+W.a),by omega,c.trans cu⟩

end Green28R20
