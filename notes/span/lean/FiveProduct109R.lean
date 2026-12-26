import FiveGaps109R
noncomputable section
open Polynomial Finset G103.Poly G104 G105
namespace G109Audit
variable {D s t i j l : ℕ}

def fiveBody (D s t i j l : ℕ) : ZP :=
  outer D (i+t) (s+(D-l)) (l-i) +
  middle D (j+t) (s+(D-j)) (i+(D-j)) (j+(D-l))

theorem five_prod (a : s<i) (b : i<j) (c : j<l) (d : l<D-t) :
  (X^s+X^i+X^j+X^l+X^(D-t) : ZP) * reflect D (X^s+X^i+X^j+X^l+X^(D-t)) =
    (5*X^D + paired D (s+t) + paired D (D-(l-i))) + fiveBody D s t i j l := by
  rw [reflect_add,reflect_add,reflect_add,reflect_add,monoRef (by omega),monoRef (by omega),
      monoRef (by omega),monoRef (by omega),monoRef (by omega),Nat.sub_sub_self (by omega)]
  simp only [fiveBody,outer,middle,two,paired,add_mul,mul_add,←pow_add]
  simp only [show s+(D-s)=D by omega,show i+(D-i)=D by omega,show j+(D-j)=D by omega,
    show l+(D-l)=D by omega,show D-t+t=D by omega,
    show D-(l-i)=i+(D-l) by omega,show i+t+(l-i)=l+t by omega,
    show s+(D-l)+(l-i)=s+(D-i) by omega]
  simp only [show 2*D-(s+t)=D-t+(D-s) by omega,show 2*D-(i+(D-l))=l+(D-i) by omega,
    show 2*D-(i+t)=D-t+(D-i) by omega,show 2*D-(s+(D-l))=l+(D-s) by omega,
    show 2*D-(l+t)=D-t+(D-l) by omega,show 2*D-(s+(D-i))=i+(D-s) by omega,
    show 2*D-(j+t)=D-t+(D-j) by omega,show 2*D-(s+(D-j))=j+(D-s) by omega,
    show 2*D-(i+(D-j))=j+(D-i) by omega,show 2*D-(j+(D-l))=l+(D-j) by omega]
  ring

theorem five_moment (a : s<i) (b : i<j) (c : j<l) (d : l<D-t) :
    lowMoment D (paired D (D-(l-i)) + fiveBody D s t i j l) =
      6*(D:ℤ)+3*((s:ℤ)+t)-2*((l:ℤ)-i) := by
  simp only [fiveBody,outer,middle,two,low_add]
  rw [pairedMoment _ (by omega),pairedMoment _ (by omega),pairedMoment _ (by omega),
      pairedMoment _ (by omega),pairedMoment _ (by omega),pairedMoment _ (by omega),
      pairedMoment _ (by omega),pairedMoment _ (by omega),pairedMoment _ (by omega)]
  omega

theorem mid_start (a : s<i) (b : i<j) (c : j<l) (d : l<D-t) :
    Starts (middle D (j+t) (s+(D-j)) (i+(D-j)) (j+(D-l))) (min (j+t) (s+(D-j))) := by
  have u := two_start (D:=D) (show j+t<D by omega) (show s+(D-j)<D by omega)
  have v := two_start (D:=D) (show i+(D-j)<D by omega) (show j+(D-l)<D by omega)
  have z := u.sum v
  rw [min_eq_left (show min (j+t) (s+(D-j))≤min (i+(D-j)) (j+(D-l)) by omega)] at z
  exact z

theorem five_start (a : s<i) (b : i<j) (c : j<l) (d : l<D-t) :
    Starts (fiveBody D s t i j l) (min (i+t) (s+(D-l))) := by
  have u := two_start (D:=D) (show i+t<D by omega) (show s+(D-l)<D by omega)
  have v := two_start (D:=D) (show i+t+(l-i)<D by omega) (show s+(D-l)+(l-i)<D by omega)
  have y := u.sum v
  rw [min_eq_left (show min (i+t) (s+(D-l))≤min (i+t+(l-i)) (s+(D-l)+(l-i)) by omega)] at y
  have z := y.sum (mid_start a b c d)
  rw [min_eq_left (show min (i+t) (s+(D-l))≤min (j+t) (s+(D-j)) by omega)] at z
  exact z

end G109Audit
