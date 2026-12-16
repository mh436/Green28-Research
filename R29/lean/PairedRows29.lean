import Doubles29

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17 Green28R21 Green28R22 Green28R27
namespace Green28R29

variable {A B : Poly} {p : ℕ} (S : Single A B p)
include S

theorem paired_row (two : (units A).card=2) (k : ℕ)
    (fw : (k-1)*p<2*A.natDegree) (bw : (k-1)*(A.natDegree-p)<2*A.natDegree)
    (bot : 0<beta (A.coeff p) k) (mid : beta (A.coeff p) k<alpha (A.coeff p) k)
    (top : alpha (A.coeff p) k<1) :
    B.natDegree≠(k+1)*A.natDegree ∧
    (B.natDegree≠k*A.natDegree → Twice B (alpha (A.coeff p) k)) ∧
    (B.natDegree≠(k+2)*A.natDegree → Twice B (beta (A.coeff p) k)) := by
  have en:=S.ends
  have eq : k*p+k*(A.natDegree-p)=k*A.natDegree:=by
    rw [←Nat.mul_add,show p+(A.natDegree-p)=A.natDegree by omega]
  obtain ⟨_,_,a,b,_⟩:=two_columns S two k fw
  have down:=two_columns S.reflected (by rwa [unit_reverse,card_map]) k
  rw [reverse_degree_eq S.a0,Green28R25.reversed_weight S] at down
  obtain ⟨_,_,c,d,_⟩:=down bw
  refine ⟨?_,fun neq=>paired a c (bot.trans mid) top (by omega),
    fun neq=>paired b d bot (mid.trans top) (by rw [Nat.add_mul] at neq;omega)⟩
  intro hit
  rw [Nat.add_mul,one_mul] at hit
  rw [coeff_reverse,revAt_le (by omega),
    show B.natDegree-k*(A.natDegree-p)=A.natDegree+k*p by omega,b] at c
  exact mid.ne c

theorem low_repeats (two : (units A).card=2) :
    (weightValues B).card+5 ≤ (fracs B).card := by
  have len:=(length_bounds S).2 (by omega)
  have en:=S.ends
  obtain ⟨o,l,m,r,i,j,k,v,t⟩:=label_order S.positive (ternary_small S two)
  have P1:=paired_row S two 1 (by omega) (by omega) (((o.trans l).trans m).trans r)
    i (((j.trans k).trans v).trans t)
  have P2:=paired_row S two 2 (by omega) (by omega) o
    ((((((l.trans m).trans r).trans i).trans j).trans k).trans v) t
  have P3:=paired_row S two 3 (by omega) (by omega) ((o.trans l).trans m)
    ((r.trans i).trans j) ((k.trans v).trans t)
  have h4 : B.natDegree≠4*A.natDegree:=P3.1
  have b2:=P2.2.2 h4
  have b1:=P1.2.2 (show B.natDegree≠3*A.natDegree by omega)
  have a1:=P1.2.1 (by omega)
  have a3:=P3.2.1 (by omega)
  have a2:=P2.2.1 (by omega)
  have h:=(Credit.zero B).next o b2
  have h':=(h.next ((l.trans m).trans r) b1).next i a1
  exact ((h'.next j a3).next (k.trans v) a2).count

theorem high_repeats (two : (units A).card=2) (short : 2*p<A.natDegree)
    (far : A.natDegree<3*p) : (weightValues B).card+7 ≤ (fracs B).card := by
  have len:=(length_bounds S).2 (by omega)
  have en:=S.ends
  obtain ⟨o,l,m,r,i,j,k,v,t⟩:=label_order S.positive (ternary_small S two)
  have P1:=paired_row S two 1 (by omega) (by omega) (((o.trans l).trans m).trans r)
    i (((j.trans k).trans v).trans t)
  have P2:=paired_row S two 2 (by omega) (by omega) o
    ((((((l.trans m).trans r).trans i).trans j).trans k).trans v) t
  have P3:=paired_row S two 3 (by omega) (by omega) ((o.trans l).trans m)
    ((r.trans i).trans j) ((k.trans v).trans t)
  have P4:=paired_row S two 4 (by omega) (by omega) (o.trans l)
    ((((m.trans r).trans i).trans j).trans k) (v.trans t)
  have h4 : B.natDegree≠4*A.natDegree:=P3.1
  have h5 : B.natDegree≠5*A.natDegree:=P4.1
  have b2:=P2.2.2 h4
  have b3:=P3.2.2 h5
  have b1:=P1.2.2 (show B.natDegree≠3*A.natDegree by omega)
  have a1:=P1.2.1 (by omega)
  have a3:=P3.2.1 (by omega)
  have a4:=P4.2.1 h4
  have a2:=P2.2.1 (by omega)
  have h:=((Credit.zero B).next o b2).next (l.trans m) b3
  have h':=((h.next r b1).next i a1).next j a3
  exact ((h'.next k a4).next v a2).count

end Green28R29
