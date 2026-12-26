import JUpper112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem zero_s (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (jp : j<p) (one : read (p+d) q b.f.b.A=1) :
    b.f.B.coeff S=0 := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  obtain ⟨vp,_,_,vs,_⟩ := light_zeros b h
  have nb := G112.avoid b vs vp (by omega) b.f.raw.b (k:=S) (by omega)
  by_cases low : S<p
  · exact (b.f.below hs low).1.resolve_right nb
  by_contra bad
  have pos := lt_of_le_of_ne (b.f.raw.hb S) (Ne.symm bad)
  have fs := positiveB b.f b.f.raw.u pos
  rw [Nat.add_zero] at fs
  have h1 := tight_s b h lq jp one
  rw [read_at _ (show p≤S by omega),b.f.k2 hs lo (by omega) (by omega),fs,
    b.f.k2 hs lo (by omega) (by omega)] at h1
  have h2 := b.f.cost (S-p)
  have e : b.f.F.coeff (S-p)=0 := by have := b.f.bf (S-p);omega
  rw [e,Int.cast_zero] at h2
  have off : b.f.money (S-p)=0 := by linarith only [h2.1,h2.2.1]
  have w := b.f.drift lo (show p≤S by omega) (by omega)
  rw [fs,Int.cast_one,real_heavy b.f h.hc (by omega),
    real_before _ (show S<m by omega),real_at _ (show c≤S by omega),
    show S-c=d+l by omega,bank_bit_zero b.f hs (by omega) (low_four b h lq).2.2.1,off] at w
  exact nb (by linarith only [w])

theorem no_second (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) : False := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  have lq := directional b h
  have pj := margin_j b h lq
  have ex := match_j b h lq pj
  obtain ⟨jp,y,ly,don⟩ := first_donor b h lq pj ex
  rw [Nat.add_assoc (p-c) l y] at don
  have pay := complement b h lq pj ex ly rfl don
  apply complete_hit b h ly pay
  apply direct_hit b h lq jp ly
  rcases ly with y0|yd
  · obtain ⟨vp,_,vj,_⟩ := light_zeros b h
    rw [y0,add_zero]
    exact bank_bit_zero b.f hs jp (high_fill b hs vp vj jp (by omega))
  rw [yd] at pay
  rw [yd,←sd]
  exact zero_s b h lq jp (reach_d b h lq ex pay)
end G112Audit
#check G112Audit.zero_s
#print axioms G112Audit.zero_s
#check G112Audit.no_second
#print axioms G112Audit.no_second
