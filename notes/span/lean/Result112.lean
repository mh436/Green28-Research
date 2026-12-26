import Chart112
noncomputable section
open Polynomial Finset G103.Poly G103.Label G104 G105 G106Audit G108 G109Audit G110
namespace G112
def Profile (U V W : ZP) (p q : ℕ) : Prop :=
   ∃ (b : Bridge U V U W) (n d i j S c m : ℕ),
     Data U V W p q n d i j S ∧ Heavy U c m ∧ d<c ∧ n≤2*p+j ∧
     Four W q d (S-i) S ∧ Chart b p q n d i j S c

theorem narrow {U V W : ZP} {p q : ℕ} (h : Ordered U V W p q) : Profile U V W p q := by
  obtain ⟨b,n,d,i,j,S,c,m,x,f,a,z,t,ex⟩ := h
  exact ⟨b,n,d,i,j,S,c,m,x,f,a,z,t,chart b x f ex⟩

def Unresolved (S H L : Finset ℤ) : Prop :=
  ∃ l r i j, Endpoints S l r ∧ Endpoints L i j ∧ Shape H L l r ∧
    let U := indic l H
    let V := indic l L
    let W := reflect U.natDegree V
    let s := off l i
    let t := off j r
    U.natDegree ≤ 4*max s t+4 ∧
      (Profile U V W s t ∨ Profile U W V t s)

variable {S T : Finset ℤ} {z c a : ℝ} {f g : ℤ → ℝ}
theorem dice_ten (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (size : S.card ≤ 10) :
    Conclusion S (weightSet S f z) (weightSet S f (z*a)) ∨
      (S.card = 9 ∧ (weightSet S f (z*a)).card=4 ∧
       (weightSet S f z).card=5 ∧
       Unresolved S (weightSet S f z) (weightSet S f (z*a))) := by
  have old := up_to_ten pa la hz two heavy light anyT pg uniform degree size
  rcases ten pa la hz two heavy light anyT pg uniform degree size with ok|⟨sz,four,five,l,r,i,j,ends,lite,e,b⟩
  · exact .inl ok
  rcases old with ok|⟨_,_,_,s,t,h,sh⟩
  · exact .inl ok
  have lo := (ends.2.2 _ h.1).1
  have hi := (ends.2.2 _ h.2.1).2
  have a1 := (h.2.2 _ ends.1).1
  have a2 := (h.2.2 _ ends.2.1).2
  rw [show s=l by omega,show t=r by omega] at sh
  exact .inr ⟨sz,four,five,l,r,i,j,ends,lite,sh,e,b.imp narrow narrow⟩
end G112
#print G112.Chart
#print G112.Profile
#print G112.Unresolved
#check G112.dice_ten
#print axioms G112.dice_ten
