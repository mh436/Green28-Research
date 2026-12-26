import Normalize110
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit
namespace G110
variable {U V W : ZP} {p q n d i j S : ℕ}
namespace Data
variable (x : Data U V W p q n d i j S)
include x

theorem order (b : Bridge U V U W) : n≤2*p+j := by
  by_contra! l
  have hi : U.coeff i=1 := (before x.cut.f (i:=i) (by have := x.ij;omega)).symm.trans
    ((x.form (p+i)).mpr (by omega))
  have hj : U.coeff j=1 := (before x.cut.f l).symm.trans ((x.form (p+j)).mpr (by omega))
  exact sole x.sym x.five b.f.raw.u (by have := x.di;omega) x.ij (by have := x.small;omega) hi hj

theorem classify (b : Bridge U V U W) (a : (err p U V).coeff n=1) :
    (n=2*p+i ∨ (n=2*p+j ∧ U.coeff i=1)) ∧ U.coeff (n-2*p)=0 := by
  obtain ⟨r,m⟩ := errSign x.cut.hs b.f.raw.hu b.f.raw.hv b.f.raw.u
    (n:=n) (by omega)
  have e := x.order b
  have l := x.form (n-p)
  have s := x.endpt
  have k := x.pos
  have w := x.ij
  refine ⟨?_,by omega⟩
  by_cases h : n=2*p+i
  · exact .inl h
  have y : n=2*p+j := by omega
  exact .inr ⟨y,(before x.cut.f (i:=i) (by omega)).symm.trans ((x.form (p+i)).mpr (by omega))⟩

theorem lead (b : Bridge U V U W) {k : ℕ} (lo : 0<k) (small : k≤d) : U.coeff k=0 :=
  x.gap b lo (lt_of_le_of_lt small x.di) (by have := x.at_n; have := x.cut.st;omega)
end Data
end G110
#check G110.Data.classify
#print axioms G110.Data.classify
#check G110.Data.lead
#print axioms G110.Data.lead
