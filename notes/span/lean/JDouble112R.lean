import JResidue112R
import JMass112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem at_first (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) :
    b.f.B.coeff p=1-b.f.a ∧ b.f.b.A.coeff p=1 := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  have k := b.f.k2 hs lo (show p<n by omega) (by omega)
  rw [(b.f.act_hit hs.at_s).1,Side.K,inner_k h.hc b.f.raw.hu _ (by omega),
    read_at _ cp.le,(low_four b h (directional b h)).2.2.2,add_zero] at k
  have u := (value_p b.f hs (show p+0<2*p by omega)).2
  rw [p_level b h (by omega) (by omega),b.f.a0,read_lt _ (show 0<j by omega),
    read_lt _ (show 0<S by omega),add_zero,add_zero,Nat.add_zero] at u
  exact ⟨u rfl,k⟩

theorem no_cash (f : Side U V U W)
    (hit : U.coeff i=1) (lim : f.money (i+t)<1)
    (bn : f.B.coeff t=0 ∨ f.B.coeff t=1) : f.B.coeff t=0 := by
  apply bn.resolve_right
  have w := f.part hit (show i≤i+t by omega)
  rw [Nat.add_sub_cancel_left] at w
  exact (lt_of_le_of_lt w lim).ne

theorem value_double (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (pj : p≤j+l) :
    b.f.B.coeff (2*p)+b.f.a*(1-b.f.a+(read p S b.f.b.A:ℝ))=1 := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  have hq := (b.f.pre hs lo (show 2*p<n by omega)).1
  rw [read_at _ le_rfl,Nat.sub_self,b.f.k0] at hq
  obtain ⟨one,_,lt⟩ := b.f.hit (n:=2*p) (by omega)
  have quiet := no_cash b.f ((h.hc.2.2.2 c).mpr (by omega))
    (t:=p+(p-c)) (by rwa [show c+(p+(p-c))=2*p by omega])
    (low_natural b h (by omega) (by omega) (low_four b h lq).2.2.2)
  have y := f_account b h p
  rw [←two_mul,one,Int.cast_one,real_clear b.f h.hc hs (by omega) (by omega) lt,
    real_at _ (show c≤2*p by omega),show 2*p-c=p+(p-c) by omega,quiet,add_zero,
    (at_first b h).1,real_cast b.f hs (show p<c+p by omega),read_at _ cp.le,
    (low_four b h lq).2.2.2,Int.cast_zero,add_zero,real_cast b.f hs (show p<j+p by omega),
    (zero_before_j b h lq pj).1,Int.cast_zero,add_zero,real_cast b.f hs (show p<S+p by omega)] at y
  exact y
end G112Audit
#check G112Audit.at_first
#print axioms G112Audit.at_first
#check G112Audit.no_cash
#print axioms G112Audit.no_cash
#check G112Audit.value_double
#print axioms G112Audit.value_double
