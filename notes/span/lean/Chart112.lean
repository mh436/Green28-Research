import Edge112
import Dice112
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110 G111
namespace G112
variable {U V W : ZP} {p q n d i j S c m : ℕ}

def Chart (b : Bridge U V U W) (p q n d i j S c : ℕ) : Prop :=
  ((err p U V).coeff n=0 ∧ n<5*p ∧ n<2*p+j ∧
      (i=c ∨ (n<2*p+i ∧ n<2*p+c))) ∨
  ((err p U V).coeff n=1 ∧ i<p ∧
    ((n=2*p+j ∧ i=c) ∨
     (n=2*p+i ∧ i<c ∧ 2*i<p ∧ 4*q<5*p ∧
      ((c<p ∧ 2*i≤c ∧
        (mark b.f.B c (2*i) ∨ mark b.f.B c (2*j) ∨ mark b.f.B c (2*S))) ∨
       (p<c ∧ d+2*j≤p ∧ U.natDegree<3*p ∧ q≤p+d ∧
        b.f.B.coeff (p+d-q)=1 ∧ ¬mark b.f.B p d ∧
        mark b.f.B p (d+2*(j-i)) ∧ mark b.f.B p (d+2*j) ∧
        mark b.f.B p (i+d))))))

theorem shifted (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hc : Heavy U c m) (z : (err p U V).coeff n=0) :
    n<2*p+j ∧ (i=c ∨ (n<2*p+i ∧ n<2*p+c)) := by
  have dl := x.di
  have ij := x.ij
  have low := x.small
  have nj := x.order b
  have z0 := x.pos
  have nd := x.at_n
  have es := x.endpt
  have st := x.cut.st
  obtain ⟨pc,cm,deg,supp⟩ := hc
  have before' (k : ℕ) (h : 2*p+k≤n) :
      V.coeff (p+k)=U.coeff k := by
    rcases h.eq_or_lt with r|r
    · rw [←r,errat (by omega),show 2*p+k-p=p+k by omega,
        Nat.add_sub_cancel_left,sub_eq_zero] at z
      exact z
    exact before x.cut.f r
  have ic (h : 2*p+i≤n) : i=c := by
    have k := (supp i).mp ((before' i h).symm.trans ((x.form _).mpr (by omega)))
    omega
  by_cases h : 2*p+j≤n
  · have k := (supp j).mp ((before' j h).symm.trans ((x.form _).mpr (by omega)))
    have := ic (by omega)
    omega
  refine ⟨by omega,?_⟩
  by_cases h' : 2*p+i≤n
  · exact .inl (ic h')
  right
  constructor
  · omega
  by_contra! le
  have := (x.form _).mp ((before' c le).trans ((supp c).mpr (by omega)))
  omega

theorem chart (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hc : Heavy U c m) (ex : Extra b p q n d i j S c) :
    Chart b p q n d i j S c := by
  rcases ex with ⟨z,lt⟩|⟨a,_,_,h⟩
  · exact .inl ⟨z,lt,shifted b x hc z⟩
  have lt := x.pos
  have di := x.di
  have ij := x.ij
  have nd := x.at_n
  right
  refine ⟨a,?_,?_⟩
  · rcases h with ⟨e,_⟩|⟨e,ic,h|h⟩
    · exact second b x e a
    · have := h.1;omega
    have y := tight b x e a (by
      intro k kl
      have kp := h.1
      have := hc.2.2.2 k
      have := hc.2.1
      have := b.f.raw.hu k
      rw [coeff_sub,coeff_one];split <;> omega)
    omega
  rcases h with h|⟨e,ic,h⟩
  · exact .inl h
  right
  rcases h with h|h
  · have lt := h.1
    have cp := h.2.1
    exact ⟨e,ic,by omega,by omega,.inl h⟩
  have kp := h.1
  have gap : Low (p+1) (U-1) := by
    intro k kl
    have := hc.2.2.2 k
    have := hc.2.1
    have := b.f.raw.hu k
    rw [coeff_sub,coeff_one];split <;> omega
  obtain ⟨len,no,one,two,three⟩ := late b x e a gap
  obtain ⟨r,hit⟩ := edge b x e a gap
  have span := x.span
  have last := x.endpt
  exact ⟨e,ic,by omega,by omega,.inr ⟨kp,len,by omega,r,hit,no,one,two,three⟩⟩
end G112
#check G112.chart
#print axioms G112.chart
