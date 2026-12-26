import JDonor112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem pair_value (f : Side U V U W) (hs : First p V)
    (hc : Heavy U c m) (lt : t<m+p) (hi : t<2*m-c)
    (zero : (liftR V*f.B).coeff t=0)
    (cost : real_read t c f.B=1-f.a) : f.B.coeff t=f.a := by
  have ca := f.mass t
  rw [zero,mul_zero,add_zero,real_heavy f hc hi,cost] at ca
  have nn := f.raw.hb t
  have nn' := real_nonneg f t m
  have lt1 := f.raw.lt
  have z := (f.bf t).resolve_left (by
    intro e
    rw [e,Int.cast_zero] at ca
    linarith only [ca,nn,nn',lt1])
  rw [z,Int.cast_one,real_cast f hs lt] at ca
  have q : (read t m f.b.A:ℝ)<1 := by linarith only [ca,nn,lt1]
  have q0 : read t m f.b.A<1 := by exact_mod_cast q
  have non := (small_mark f hs lt).1
  rw [show read t m f.b.A=0 by omega,Int.cast_zero] at ca
  linarith only [ca]

theorem light_off (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (ex : ExactJ b p q n d c l)
    (ly : y=0 ∨ y=d) (ty : t=l+y) (uz : b.f.b.A.coeff (p-c+t)=0) :
    (liftR V*b.f.B).coeff (2*p+t)=0 := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  have z := (light_near b h lq ly ty).2.1
  have u1 : read (p+t) j b.f.b.A=0 := by
    rw [read_at _ (by omega),show p+t-j=p-c+y by omega]
    rcases ly with a|a
    · rw [a,add_zero,(low_four b h lq).2.2.2]
    rw [a,ex.plus]
  have u2 : read (p+t) S b.f.b.A=0 := by
    rcases ly with a|a
    · rw [read_change _ (j:=p-c) (y:=d) (show p+t+d=p-c+S by omega),ex.minus]
    rw [read_at _ (by omega),show p+t-S=p-c by omega,(low_four b h lq).2.2.2]
  rw [show 2*p+t=p+(p+t) by omega,real_four b.f h.data.form (by omega) cj (by omega),
    z,real_cast b.f hs (show p+t<c+p by omega),read_at _ (by omega),show p+t-c=p-c+t by omega,
    uz,real_cast b.f hs (show p+t<j+p by omega),u1,real_cast b.f hs (show p+t<S+p by omega),u2]
  norm_num

theorem complement (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (pj : p≤j+l) (ex : ExactJ b p q n d c l)
    (ly : y=0 ∨ y=d) (ty : t=l+y)
    (don : read (p-c+t) j b.f.b.A=1 ∨ read (p-c+t) S b.f.b.A=1) :
    b.f.B.coeff (2*p+t)=b.f.a := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  obtain ⟨z,x⟩ := forced_unit b h (by omega) (by omega) don
  apply pair_value b.f h.data.cut.hs h.hc (by omega) (by omega) (light_off b h lq ex ly ty z)
  rw [real_at _ (by omega),show 2*p+t-c=p+(p-c+t) by omega,x]
end G112Audit
#check G112Audit.pair_value
#print axioms G112Audit.pair_value
#check G112Audit.light_off
#print axioms G112Audit.light_off
#check G112Audit.complement
#print axioms G112Audit.complement
