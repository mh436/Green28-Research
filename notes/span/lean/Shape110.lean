import Pass110
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit
namespace G110
variable {U V W : ZP} {p q n d i j S : ℕ}
def Four (P : ZP) (p i j S : ℕ) : Prop :=
  ∀ t, P.coeff t=1 ↔ t=p ∨ t=p+i ∨ t=p+j ∨ t=p+S

theorem ofFour (hs : First p V) (hv : Bits V) (four : V.support.card=4)
    (v : V.natDegree=p+S) :
    ∃ i j, 0<i ∧ i<j ∧ j<S ∧ Four V p i j S := by
  obtain ⟨x,y,hx,xy,hy,f⟩ := fourPos hs hv four
  refine ⟨x-p,y-p,by omega,by omega,by omega,?_⟩
  intro t
  rw [f,show p+(x-p)=x by omega,show p+(y-p)=y by omega,←v]
  simp only [coeff_add,coeff_X_pow]
  split_ifs <;> omega

theorem turn (h : Four V p i j S) (pi : 0<i) (l : i<j) (r : j<S)
    (w : W=reflect U.natDegree V) (v : U.natDegree=p+q+S)
    (d0 : 0<d) (ds : 2*d<S) (hit : W.coeff (q+d)=1)
    (off : V.coeff (p+d)=0)
    (eq : ∀ t, t<d → V.coeff (p+t)=W.coeff (q+t)) :
    j=S-d ∧ d<i := by
  have flip (t : ℕ) (k : t≤S) : W.coeff (q+t)=1 ↔ t=0 ∨ t=S-j ∨ t=S-i ∨ t=S := by
    rw [w,coeff_reflect,revAt_le (by omega),h];omega
  have e := (flip d (by omega)).mp hit
  have m : ¬V.coeff (p+d)=1 := by omega
  rw [h] at m
  by_cases b : S-j<d
  · have a := (flip (S-j) (by omega)).mpr (by omega)
    rw [←eq _ b,h] at a
    omega
  have jl : j=S-d := by omega
  by_cases b : i<d
  · have a := (h (p+i)).mpr (by omega)
    rw [eq _ b,flip _ (by omega)] at a
    omega
  omega
end G110
