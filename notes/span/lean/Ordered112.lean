import Contacts111
import Heavy110
import Small109R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110 G111
namespace G112
variable {U V W : ZP} {p q n d i j S c m : ℕ}

def Extra (b : Bridge U V U W) (p q n d i j S c : ℕ) : Prop :=
    ((err p U V).coeff n=0 ∧ n<5*p) ∨
    ((err p U V).coeff n=1 ∧ d<p ∧ (i≤p ∨ d+(j-i)≤p) ∧
       ((n=2*p+j ∧ i=c) ∨
        (n=2*p+i ∧ i<c ∧
         ((c<p ∧ 2*i≤c ∧ (mark b.f.B c (2*i) ∨ mark b.f.B c (2*j) ∨ mark b.f.B c (2*S))) ∨
          (p<c ∧ d+2*(j-i)≤p ∧
           ((mark b.f.B p d ∧ mark b.f.B p (d+2*(j-i))) ∨
            (mark b.f.B p d ∧ mark b.f.B p (d+2*j)) ∨
            (mark b.f.B p (d+2*(j-i)) ∧ mark b.f.B p (d+2*j))))))))

def Ordered (U V W : ZP) (p q : ℕ) : Prop :=
   ∃ (b : Bridge U V U W) (n d i j S c m : ℕ),
     Data U V W p q n d i j S ∧ Heavy U c m ∧ d<c ∧ n≤2*p+j ∧
     Four W q d (S-i) S ∧ Extra b p q n d i j S c

theorem ordered (b : Bridge U V U W) (hs : First p V) (ht : First q W)
    (st : p<q) (rel : 2*q≤3*p) (five : U.support.card=5) (four : V.support.card=4) :
    Ordered U V W p q := by
  obtain ⟨n,ct⟩ := cut (U:=U) (R:=U) hs ht st
  obtain ⟨d,i,j,S,x⟩ := normalize b ct rel four five.le
  obtain ⟨c,m,heavy'⟩ := heavy x.sym b.f.raw.hu b.f.raw.u five
  obtain ⟨pos,cm,deg,supp⟩ := heavy'
  have uc := (supp c).mpr (by omega)
  have dc : d<c := by
    by_contra! h
    exact zero_ne_one ((x.lead b pos h).symm.trans uc)
  refine ⟨b,n,d,i,j,S,c,m,x,⟨pos,cm,deg,supp⟩,dc,x.order b,x.back b,?_⟩
  rcases x.alpha with a|z
  · right
    have l := x.di
    have ij := x.ij
    have cp := (advance b hs).2.1 0 (.inl b.f.raw.u)
    rw [zero_add] at cp
    obtain ⟨lt,dj⟩ := strict b x a
    refine ⟨a,lt,dj,?_⟩
    obtain ⟨cl,off⟩ := x.classify b a
    rcases cl with hi|⟨hi,one⟩
    · have ic : i<c := by
        by_contra! cc
        rcases cc.eq_or_lt with h|h
        · rw [show n-2*p=c by omega] at off;omega
        exact zero_ne_one ((x.gap b pos h (by omega)).symm.trans uc)
      have gap : Low c (U-1) := by
        intro t tk
        have ht' := supp t
        have bit := b.f.raw.hu t
        rw [coeff_sub,coeff_one]
        split <;> omega
      refine .inr ⟨hi,ic,?_⟩
      rcases lt_trichotomy c p with h|h|h
      · have hit := contact b x hi h uc pos gap
        have le : 2*i≤c := by
          have eq := x.endpt
          rcases hit with z|z|z <;> have := z.1 <;> omega
        exact .inl ⟨h,le,hit⟩
      · subst c;omega
      · have g := gap.mono (show p+1≤c by omega)
        exact .inr ⟨h,(squeeze b x a hi g).1,marks b x hi a g⟩
    · refine .inl ⟨hi,?_⟩
      have := (supp i).mp one
      have := x.small
      omega
  exact .inl z
end G112
#check G112.ordered
#print axioms G112.ordered
