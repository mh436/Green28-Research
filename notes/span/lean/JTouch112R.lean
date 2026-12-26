import JClose112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem reach_d (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (ex : ExactJ b p q n d c l)
    (pay : b.f.B.coeff (2*p+(l+d))=b.f.a) :
    read (p+d) q b.f.b.A=1 := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  obtain ⟨_,_,vj,vs,_⟩ := light_zeros b h
  have nb : b.f.B.coeff (p+d)=0 := by
    apply (low_natural b h (by omega) (by omega) (low_four b h lq).1).resolve_right
    intro bad
    have z := light_cost b.f vj bad
    have a := b.f.part ((h.hc.2.2.2 c).mpr (by omega)) (show c≤p+j+(p+d) by omega)
    rw [show p+j+(p+d)-c=2*p+(l+d) by omega,pay] at a
    linarith only [a,z,light _ b.f.raw.pos b.f.cubic]
  have y := f_account b h d
  rw [real_heavy b.f h.hc (by omega),nb,real_before _ (show p+d<m by omega),
    real_at _ (show c≤p+d by omega),show p+d-c=p-c+d by omega,
    bank_bit_zero b.f hs (by omega) ex.plus,bank_bit_zero b.f hs (by omega) (low_four b h lq).1,
    real_before _ dc,real_before _ (show d<j by omega),real_before _ (show d<S by omega)] at y
  have off : b.f.F.coeff (p+d)=0 := by
    have yy : (b.f.F.coeff (p+d):ℝ)=0 := by linarith only [y]
    exact_mod_cast yy
  have co := ex.cost
  rw [b.f.k2 hs lo (by omega) (by omega),off,zero_add] at co
  exact co

theorem miss_d (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (jp : j<p) (one : read (p+d) q b.f.b.A=1) :
    read d l b.f.b.A=0 := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  have w := small_mark b.f hs (show d<l+p by omega)
  by_contra bad
  obtain ⟨u,ue,un⟩ := mark_is b.f hs (by omega) one
  obtain ⟨v,ve,vn⟩ := mark_is b.f hs (show d<l+p by omega)
    (show read d l b.f.b.A=1 by omega)
  obtain ⟨_,vc,_,_,_,wd,_⟩ := light_zeros b h
  have zero := void_under b hs wd vn (by omega)
  rw [show q+d+v=p+c+u by omega] at zero
  have cap := b.f.mass (p+c+u)
  have a := pair_le (bitNN b.f.raw.hv) b.f.raw.hb (p+c) u
  rw [lift_coeff,vc,Int.cast_one,un,one_mul] at a
  rw [zero,Int.cast_zero] at cap
  linarith only [cap,(b.f.cost (p+c+u)).1,b.f.raw.pos,
    mul_le_mul_of_nonneg_left a b.f.raw.pos.le]
end G112Audit
#check G112Audit.reach_d
#print axioms G112Audit.reach_d
#check G112Audit.miss_d
#print axioms G112Audit.miss_d
