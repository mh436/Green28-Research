import PairGain112R
import Exact111
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem long_cost (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (dq : d<q) (gap : Low (q+1) (U-1)) : b.h.K.coeff (n+q)≤ -5 := by
  have eq := h.at_n
  have dp := h.pos
  have z := G111.exactSquare b.h.b.aa.symm b.h.raw.u h.cut.g h.cut.ht.low gap
    (gap.mono (by omega)) le_rfl (by omega)
  have w : W.coeff (q+d)=1 := (h.back b _).mpr (by omega)
  have clear := light_clear b.h h.cut.ht w (gap.mono (by omega))
  have a := (b.h.b0 h.cut.ht).2.1
  have two := doubles b h (A:=b.h.b.A) (t:=q) (fun k l => by
    rcases lt_or_eq_of_le l with l|l
    · have := b.h.lowBit h.cut.ht l; omega
    rw [l,a];omega) a
  have atq : b.h.K.coeff (q+d)=1 := (b.h.k2 h.cut.ht h.cut.g (by omega)
    (by omega)).trans (b.h.act_hit w).1
  have td := b.h.k3 h.cut.ht h.cut.g (show d<n by omega) (by omega)
  rw [read_at _ (show q≤n+q by omega),Nat.add_sub_cancel,h.cut.g.head,
    b.h.a0,mul_one,h.beta,read_at _ (show 2*q≤n+q by omega),
    read_at _ (show 3*q≤n+q by omega),G111.delta,coeff_sub,coeff_C_mul,
    mul_comm (X^(2*q)),coeff_mul_X_pow',if_pos (by omega),
    show n+q-2*q=q+d by omega,show n+q-3*q=d by omega,clear] at z
  have v := b.h.bf (n+q)
  unfold Side.K at td atq ⊢
  omega

theorem restrict_delay (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (alpha : (err p U V).coeff n=0) (small : U.natDegree<4*q+5)
    (delay : Low (n+(q-p)+1) (err p U V)) : ¬Low (q+1) (U-1) := by
  intro gap
  have := long_cost b h (below_q b h alpha small) gap
  have := early_limit b h alpha small delay
  omega
end G112Audit
#check G112Audit.long_cost
#print axioms G112Audit.long_cost
#check G112Audit.restrict_delay
#print axioms G112Audit.restrict_delay
