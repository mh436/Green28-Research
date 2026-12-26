import JShort112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem small_mark (f : Side U V U W) (hs : First p V)
    (l : t<k+p) : 0≤read t k f.b.A ∧ read t k f.b.A≤1 := by
  rcases every_read f hs l with z|⟨z,_⟩ <;> rw [z] <;> norm_num

theorem mark_is (f : Side U V U W) (hs : First p V)
    (l : t<k+p) (u : read t k f.b.A=1) : ∃ y, t=k+y ∧ f.B.coeff y=1 :=
  ((every_read f hs l).resolve_left (u.trans_ne one_ne_zero)).2

theorem high_fill (b : Bridge U V U W) (hs : First p V) (v : V.coeff k=1)
    (t1 : V.coeff (k+t)=1) (tp : t<p) (pos : 0<t) : b.f.b.A.coeff t=0 :=
  low_bank_zero b.f hs tp (G112.avoid b t1 v (by omega) b.f.raw.b (by omega))

theorem low_four (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) :
    b.f.b.A.coeff d=0 ∧ b.f.b.A.coeff l=0 ∧ b.f.b.A.coeff (d+l)=0 ∧
    b.f.b.A.coeff (p-c)=0 := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  obtain ⟨_,vc,vj,vs,_⟩ := light_zeros b h
  refine ⟨high_fill b hs vj (by rwa [show p+j+d=p+S by omega]) (by omega) dp,
    high_fill b hs vc (by rwa [show p+c+l=p+j by omega]) (by omega) (by omega),
    high_fill b hs vc (by rwa [show p+c+(d+l)=p+S by omega]) (by omega) (by omega),
    low_bank_zero b.f hs (by omega) (fun z => ?_)⟩
  have x := b.f.noFull ((b.f.act_hit hs.at_s).2.trans_lt (by linarith [b.f.raw.pos])) z cp.le
  have := (h.hc.2.2.2 c).mpr (by omega)
  omega

theorem split_cost (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (tp : t<2*p) (tq : t<p+q) :
    b.f.K.coeff t+read t q b.f.b.A≤1 := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have z := b.f.k2 h.data.cut.hs h.data.cut.f (show t<n by omega) tp
  rcases every_read b.f h.data.cut.hs (show t<q+p by omega) with a|⟨a,y,w,u⟩
  · have := b.f.bf t;omega
  rw [a,w,kernel_zero b h.data.cut.ht.at_s u,zero_add]
end G112Audit
#check G112Audit.small_mark
#print axioms G112Audit.small_mark
#check G112Audit.mark_is
#print axioms G112Audit.mark_is
#check G112Audit.high_fill
#print axioms G112Audit.high_fill
#check G112Audit.low_four
#print axioms G112Audit.low_four
#check G112Audit.split_cost
#print axioms G112Audit.split_cost
