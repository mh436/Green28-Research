import GoldSiteCount20
import GoldCount20
import GoldPrefix20

noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18 Green28R19
namespace Green28R20

theorem normalized_r_four {A B : Poly} {t : ℕ} {w}
    (P : Single A B t) (three : (weightValues B).card=3) (al : Alphabet (A.coeff t) w)
    (wt : w∈weightValues B) (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w)
    (pair : AtTwoSites B w) : 4≤num (fracs B) B.coeff (A.coeff t) := by
  obtain ⟨l,h,ord,bl,bh,only⟩:=pair
  obtain ⟨W,G,_,_,word,el,eh⟩:=exists_gold_pair P three al wt all ord bl bh only
  let T:=signedUSites B (A.coeff t)
  have memT (z : ℤ) : z∈T ↔ W.β z=A.coeff t:=by rw [word];exact signedU_mem al.up al.ub z
  by_contra! small
  have few : T.card≤3:=by dsimp [T];rw [signedU_card];omega
  have hm (j : ℤ) (ju : W.β j=A.coeff t) : j∈T := (memT _).2 ju
  have a:=G.first_before
  obtain ⟨b,large,bu⟩:=u_beyond P three al wt all bh
  have wings:=G.few_wings T memT few ⟨_,hm _ W.contact,a⟩
    ⟨b,hm _ (by rw [word,zcoeff_nat,bu]),by omega⟩
  have wing : W.β (G.l-(G.h-G.l))=A.coeff t:=(memT _).1 (by rw [wings];simp)
  obtain ⟨i,smalli,iu,ne⟩:=G.u_before_left wing
  have first':=hm _ W.contact
  have second':=hm _ iu
  rw [wings] at first' second'
  simp only [mem_insert,mem_singleton] at first' second'
  have :=G.lt
  omega

end Green28R20
