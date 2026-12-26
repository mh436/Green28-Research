import Third112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem third_lower (b : Bridge U V U W) (h : Window b p q n d i j S e) :
    5 ≤ (W^3*((2-U)*b.f.b.A)).coeff (p+U.natDegree) := by
  obtain ⟨top,sd,dist,lt,ei,ij,rd,span,st,rel,ne,an⟩ := wide_shape b h
  let P : ZP := X^d+X^(d+(j-i))
  have order : Low d P := (lowX d).plus ((lowX _).mono (by omega))
  have w : W=X^q*(1+P+X^S) := by
    rw [G111.emit (h.data.back b) b.h.raw.hv (by omega) (by omega) (by omega),
      show S-i=d+(j-i) by omega]
    dsimp only [P]
    simp only [pow_add]
    ring
  have charge := cube_floor (A:=b.f.b.A) order h.gap (show 2*d+(j-e)<S by omega)
    (by omega) (by omega)
  have count := cube_eval (d:=d) (A:=b.f.b.A) ei ij
  have hit1 := array_due b h (t:=i) (.inl rfl)
  have hit2 := array_due b h (t:=j) (.inr rfl)
  rw [read_at _ (show j-i≤j-e by omega),show j-e-(j-i)=i-e by omega] at hit2
  have c := smallDiv b h (show 2*d+(j-e)<2*p by omega)
  rw [show W^3=(X^q*(1+P+X^S):ZP)^3 by rw [w],mul_pow,←pow_mul,mul_assoc,mul_comm (X^(q*3)),
    show p+U.natDegree=(2*d+(j-e))+q*3 by omega,coeff_mul_X_pow,charge]
  change ((P+P^2)*b.f.b.A).coeff (2*d+(j-e))=_ at count
  omega

theorem beyond_long (b : Bridge U V U W) (h : Window b p q n d i j S e)
    (heavy : Heavy U k y) : False := by
  obtain ⟨top,sd,dist,lt,ei,ij,rd,span,st,_,ne,an⟩ := wide_shape b h
  have le := count_reflected b.f h.data.sym
    (show 0<b.f.B.coeff p by rw [(b.f.b0 h.data.cut.hs).2.2];exact sub_pos.mpr b.f.raw.lt)
  have z := cube_ledger b.f h.data.cut.ht h.gap (show p+U.natDegree≤5*q+1 by omega)
  have v := paid_upper b h
  have cost := first_square b h heavy
  have gain := third_lower b h
  omega

theorem inside_long (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (alpha : (err p U V).coeff n=0) (small : U.natDegree<4*q+5) (heavy : Heavy U k y) :
    k<q := by
  obtain ⟨pos,ky,deg,occ⟩ := heavy
  have diff : k≠q := by
    intro bad
    exact zero_ne_one ((G109.heavyOnly b.h.raw ((occ q).mpr (by omega))).symm.trans h.cut.ht.at_s)
  by_contra! hi
  have gap : Low (q+1) (U-1) := by
    intro t tl
    have := occ t
    have := b.f.raw.hu t
    rw [coeff_sub,coeff_one]
    split <;> omega
  exact beyond_long b (window b h alpha small gap) (k:=k) (y:=y) ⟨pos,ky,deg,occ⟩
end G112Audit
#check G112Audit.third_lower
#print axioms G112Audit.third_lower
#check G112Audit.beyond_long
#print axioms G112Audit.beyond_long
#check G112Audit.inside_long
#print axioms G112Audit.inside_long
