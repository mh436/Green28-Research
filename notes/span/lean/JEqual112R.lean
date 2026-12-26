import JHigh112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem below_high (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (pj : p≤j+l) :
    (eqpay b.f).coeff (n+p-c)= b.f.K.coeff (p+l)+2*read (p-c) d b.f.b.A := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have z : b.f.K.coeff l=0 := by
    rw [Side.K,inner_k h.hc b.f.raw.hu _ (by omega),read_lt _ (show l<c by omega),
      (low_four b h lq).2.1,add_zero]
  have w := kshort b h (show p+l<2*j by omega) (by omega) (by omega)
  rw [show 2*p+(p+l)=n+p-c by omega,read_at _ (show p≤p+l by omega),
    Nat.add_sub_cancel_left,z,read_at _ (show j≤p+l by omega),
    show p+l-j=p-c by omega,(low_four b h lq).2.2.2,
    read_change _ (j:=p-c) (y:=d) (show p+l+d=p-c+S by omega)] at w
  omega

structure ExactJ (b : Bridge U V U W) (p q n d c l : ℕ) : Prop where
  neg : (gain b.f).coeff (n+p-c)= -1
  minus : read (p-c) d b.f.b.A=0
  plus : b.f.b.A.coeff (p-c+d)=0
  cost : b.f.K.coeff (p+d)+read (p+d) q b.f.b.A=1
  edge : b.f.K.coeff (p+l)=0

set_option maxHeartbeats 720000 in
theorem match_j (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (pj : p≤j+l) : ExactJ b p q n d c l := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  have x := high_floor b h lq pj
  have y := high_sum b h lq pj
  have z := below_high b h lq pj
  have a := (enough_pay (t:=n+p) b.f).2.2
  have g := (enough_pay (t:=n+p-c) b.f).2.2
  have k := split_cost b h (show p+d<2*p by omega) (by omega)
  have h1 := small_mark b.f hs (show p<d+p by omega)
  have h2 := small_mark b.f hs (show p<d+2*l+p by omega)
  have h3 := small_mark b.f hs (show p<S+d+p by omega)
  have h4 := small_mark b.f hs (show p-c<d+p by omega)
  have h5 := low_bit b.f hs (show p-c+d<p by omega)
  have h6 := b.f.k3 hs lo (show p+l<n by omega) (by omega)
  have gn : (gain b.f).coeff (n+p-c)= -1 := by omega
  refine ⟨gn,?_,?_,?_,?_⟩ <;> omega
end G112Audit
#check G112Audit.below_high
#print axioms G112Audit.below_high
#check G112Audit.match_j
#print axioms G112Audit.match_j
