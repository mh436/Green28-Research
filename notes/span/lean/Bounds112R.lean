import Funds112R
import Heavy110
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem severe (b : Bridge U V U W) (h : Window b p q n d i j S e)
    (heavy : Heavy U k y) (sm : t<3*p) (mid : t<p+y) :
    -1≤b.f.b.A.coeff t := by
  obtain ⟨kp,ky,degree,occ⟩ := heavy
  have low : Low y (U-(1+X^k)) := by
    intro z lt
    have := occ z
    have := b.f.raw.hu z
    rw [coeff_sub,coeff_add,coeff_X_pow,coeff_one]
    split_ifs <;> omega
  have g : q<k := by
    by_contra! bad
    have co := h.gap k (by omega)
    rw [coeff_sub,coeff_one,if_neg (show k≠0 by omega),(occ k).mpr (by omega)] at co
    omega
  have l := in_balance b.f h.data.cut.hs (show U=(1+X^k)+(U-(1+X^k)) by ring)
    low (show t<y+p by omega)
  have ne := h.ne
  have pe := h.pe
  have st := h.data.cut.st
  have tv := b.f.k3 h.data.cut.hs h.data.cut.f (show t<n by omega) sm
  have z := (b.f.cost t).2
  rw [show liftR (1+X^k)=1+X^k by simp [liftR],add_mul,one_mul,coeff_add,
    add_mul,one_mul,coeff_add,mul_comm (X^k),mul_comm (X^k),coeff_mul_X_pow',
    coeff_mul_X_pow',Int.cast_add] at l
  have sol : (b.f.K.coeff t:ℝ)-(b.f.b.A.coeff t:ℝ)<2 := by
    by_cases v : k≤t
    · simp only [if_pos v] at l
      obtain ⟨l0,l1,l2⟩ := coin_low b h (show t-k<2*p by omega)
      by_cases pos : b.f.b.A.coeff (t-k)=1
      · rw [pos,Int.cast_one] at l
        linarith only [l,z.1,z.2,b.f.raw.hb t,l2 pos]
      rw [show b.f.b.A.coeff (t-k)=0 by omega,Int.cast_zero] at l
      linarith only [l,z.1,z.2,b.f.raw.hb t,b.f.raw.hb (t-k)]
    simp only [if_neg v,Int.cast_zero] at l
    linarith only [l,z.1,z.2,b.f.raw.hb t]
  have s : b.f.K.coeff t - b.f.b.A.coeff t<2 := by exact_mod_cast sol
  omega

theorem smallDiv (b : Bridge U V U W) (h : Window b p q n d i j S e)
    (sm : t<2*p) : -1≤((2-U)*b.f.b.A).coeff t := by
  have pe := h.pe
  have ne := h.ne
  have v := b.f.k3 h.data.cut.hs h.data.cut.f (show t<n by omega) (by omega)
  have low := (coin_low b h sm).1
  unfold Side.K at v
  rw [sub_mul,two_mul,coeff_sub,coeff_add]
  omega

theorem wide_shape (b : Bridge U V U W) (h : Window b p q n d i j S e) :
    2*j≤e+q ∧ S=j+d ∧ e=2*(q-p)+d ∧ p<e ∧ e<i ∧ i<j ∧ q-p<d ∧
      U.natDegree=p+q+S ∧ p<q ∧ 2*q≤3*p ∧ n=2*p+e ∧ n=2*q+d := by
  exact ⟨(last_only b h).1,h.data.endpt,h.eq,nonconstant b h,h.ei,h.data.ij,h.rd,
    h.data.span,h.data.cut.st,h.data.rel,h.ne,h.data.at_n⟩
end G112Audit
#check G112Audit.severe
#print axioms G112Audit.severe
#check G112Audit.smallDiv
#print axioms G112Audit.smallDiv
#check G112Audit.wide_shape
#print axioms G112Audit.wide_shape
