import JSplit112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem bank_bit_zero (f : Side U V U W) (hs : First p V) (tp : t<p)
    (e : f.b.A.coeff t=0) : f.B.coeff t=0 := by
  rw [←(f.below hs tp).2,e,Int.cast_zero]

theorem direct_hit (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (jp : j<p) (ly : y=0 ∨ y=d)
    (z : b.f.B.coeff (j+y)=0) :
    b.f.B.coeff (p+(j+y))=1-b.f.a := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  have e := light_near b h lq ly (show l+y=l+y by rfl)
  rw [show c+(l+y)=j+y by omega] at e
  have hit := b.f.act_hit e.2.2
  have lt := hit.2.trans_lt (show 1-b.f.a<1 by linarith [b.f.raw.pos])
  have u := f_account b h (j+y)
  rw [real_clear b.f h.hc hs (by omega) (by omega) lt,
    real_at _ (show c≤p+(j+y) by omega),show p+(j+y)-c=p+(l+y) by omega,e.2.1,
    z,real_at _ (show c≤j+y by omega),show j+y-c=l+y by omega,
    bank_bit_zero b.f hs (by omega) e.1,hit.1,Int.cast_one] at u
  rcases ly with y0|yd
  · rw [real_at _ (show j≤j+y by omega),show j+y-j=0 by omega,b.f.raw.b,
      real_before _ (show j+y<S by omega)] at u
    linarith only [u]
  rw [real_at _ (show j≤j+y by omega),show j+y-j=d by omega,
    bank_bit_zero b.f hs (by omega) (low_four b h lq).1,
    real_at _ (show S≤j+y by omega),show j+y-S=0 by omega,b.f.raw.b] at u
  linarith only [u]

theorem overpay (f : Side U V U W) (s t : ℝ) (full : f.a≤f.money i)
    (amt : s+t ≤ (liftR V*f.B).coeff i) (x : s=1-f.a) (y : t=1-f.a) :
    False := by
  have a := light _ f.raw.pos f.cubic
  have u := mul_pos (show 0<2*f.a-1 by linarith only [a]) (sub_pos.mpr f.raw.lt)
  rw [x,y] at amt
  linarith only [full,(f.cost i).2.2,f.mass i,
    mul_le_mul_of_nonneg_left amt f.raw.pos.le,u]

theorem complete_hit (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (ly : y=0 ∨ y=d) (pay : b.f.B.coeff (2*p+(l+y))=b.f.a)
    (z : b.f.B.coeff (p+(j+y))=1-b.f.a) : False := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  have cap := b.f.part ((h.hc.2.2.2 c).mpr (by omega)) (show c≤p+(p+(j+y)) by omega)
  rw [show p+(p+(j+y))-c=2*p+(l+y) by omega,pay] at cap
  apply overpay b.f _ _ cap _ z (at_first b h).1
  rw [real_four b.f h.data.form (by omega) cj (by omega)]
  have v := real_nonneg b.f (p+(j+y)) c
  rcases ly with a|a
  · rw [real_at _ (show j≤p+(j+y) by omega),show p+(j+y)-j=p by omega]
    linarith only [v,real_nonneg b.f (p+(j+y)) S]
  rw [real_at _ (show S≤p+(j+y) by omega),show p+(j+y)-S=p by omega]
  linarith only [v,real_nonneg b.f (p+(j+y)) j]
end G112Audit
#check G112Audit.bank_bit_zero
#print axioms G112Audit.bank_bit_zero
#check G112Audit.direct_hit
#print axioms G112Audit.direct_hit
#check G112Audit.overpay
#print axioms G112Audit.overpay
#check G112Audit.complete_hit
#print axioms G112Audit.complete_hit
