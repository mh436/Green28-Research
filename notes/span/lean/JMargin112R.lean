import JBank112R
import JDirection112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem gamma_middle (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) :
    (gain b.f).coeff (n+l)=2+read l d b.f.b.A := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  obtain ⟨_,z,l0,_⟩ := low_four b h lq
  have x := long_pair b h (gain_id b.f) (show d+l<m by omega) (by omega) (by omega)
  rw [read_low (k:=c) (gain_low b.f h.data.cut.ht) (show 2*q+(d+l)<2*q+c by omega),
    l0,read_at _ (show d≤d+l by omega), Nat.add_sub_cancel_left,z,
    read_at _ (le_refl (d+l)),Nat.sub_self,b.f.a0,read_lt _ (show d+l<S by omega),
    read_change _ (y:=d) (j:=l) (show d+l+d=l+2*d by omega),
    read_lt _ (show d+l<2*d+l by omega),read_lt _ (show d+l<d+S by omega),
    read_lt _ (show d+l<2*d+2*l by omega),read_lt _ (show d+l<q by omega),
    show 2*q+(d+l)=n+l by omega] at x
  omega

theorem margin_j (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) : p≤j+l := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  by_contra! bad
  have hs := h.data.cut.hs
  have y := gamma_middle b h lq
  have z := kshort b h (show j+l<2*j by omega) (by omega) (by omega)
  rw [read_lt _ bad,read_at _ (show j≤j+l by omega),Nat.add_sub_cancel_left,
    (low_four b h lq).2.1,
    read_change _ (y:=d) (j:=l) (show j+l+d=l+S by omega),
    show 2*p+(j+l)=n+l by omega] at z
  have m := enough_pay (t:=n+l) b.f
  have x := small_mark b.f hs (show l<d+p by omega)
  have k := b.f.k3 hs h.data.cut.f (show j+l<n by omega) (by omega)
  have one : read l d b.f.b.A=1 := by omega
  obtain ⟨t,tl,one⟩ := mark_is b.f hs (by omega) one
  obtain ⟨vp,vc,vj,vs,_⟩ := light_zeros b h
  have no := low_bank_zero b.f hs bad (G112.avoid b vs vp (by omega) one (by omega))
  have no2 := low_bank_zero b.f hs (show j+l-c<p by omega)
    (G112.avoid b vs vc (by omega) one (by omega))
  have k0 : b.f.K.coeff (j+l)=0 := by
    rw [Side.K,inner_k h.hc b.f.raw.hu _ (by omega),no,read_at _ (by omega),no2,zero_add]
  omega
end G112Audit
#check G112Audit.gamma_middle
#print axioms G112Audit.gamma_middle
#check G112Audit.margin_j
#print axioms G112Audit.margin_j
