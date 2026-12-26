import Interior112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem trunc_gain (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (tr : Low (p+d+1) (U-(1+X^k))) (k2 : p+d<2*k) (le : k≤p+d) :
    (U^2*gain b.f).coeff (n+p) =
      (gain b.f).coeff (n+p) + 2*(gain b.f).coeff (n+p-k) := by
  have nl := h.at_n
  have a := tr.right (U+(1+X^k))
  rw [show (U-(1+X^k))*(U+(1+X^k))=U^2-(1+C (2:ℤ)*X^k)-X^(2*k) by
    rw [show 2*k=k+k by omega,pow_add];norm_num;ring] at a
  have z := (a.plus ((lowX (2*k)).mono (show p+d+1≤2*k by omega))).prod
    (gain_low b.f h.cut.ht)
  have zz := z (n+p) (by omega)
  rw [sub_add_cancel,sub_mul,add_mul,one_mul,mul_assoc (C _),mul_comm (X^k),
    coeff_sub,sub_eq_zero,coeff_add,coeff_C_mul,coeff_mul_X_pow',if_pos (by omega)] at zz
  exact zz

theorem coin (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (alpha : (err p U V).coeff n=0) (small : U.natDegree<4*q+5)
    (tr : Low (p+d+1) (U-(1+X^k))) (pk : p<k) (dk : d<k) (le : k≤p+d) :
    b.f.B.coeff (p+d-k)=1 := by
  have a := gain_pair b h alpha small
  have ln := h.at_n
  rw [trunc_gain b h tr (by omega) le,show n+p-k=2*q+(p+d-k) by omega,
    gain_direct b h (by omega) (by omega),gain,coeff_sub] at a
  have bk := balance b h.cut h.beta alpha
  have hb := b.f.bh (n+p)
  rcases b.f.lowBit h.cut.hs (show p+d-k<p by omega) with z|z
  · omega
  exact z.2
end G112Audit
#check G112Audit.trunc_gain
#print axioms G112Audit.trunc_gain
#check G112Audit.coin
#print axioms G112Audit.coin
