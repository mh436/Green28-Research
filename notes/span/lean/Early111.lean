import Three111
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G111
variable {U V W : ZP} {p q n d i j S c : ℕ}
theorem early (b : Bridge U V U W) (x : Data U V W p q n d i j S) :
    Low (3*p) (U*(b.f.F-b.f.H) - (V^2-W^2)*b.f.b.A) := by
  have st := x.cut.st
  have l : Low (3*p) (V^3-W^3) := by
    rw [show V^3=V*V*V by ring,show W^3=W*W*W by ring]
    exact (((x.cut.hs.low.prod x.cut.hs.low).prod x.cut.hs.low).mono (by omega)).minus
      (((x.cut.ht.low.prod x.cut.ht.low).prod x.cut.ht.low).mono (by omega))
  apply Low.strip _ b.f.raw.u
  rw [show (U*(b.f.F-b.f.H)-(V^2-W^2)*b.f.b.A)*U=(V^3-W^3)*b.f.b.A by
    have a := b.f.b.aa
    have v := b.f.swap'
    simp only [norm,nm] at a v
    norm_num at a v
    linear_combination -a-v]
  exact l.right _

theorem drop (b : Bridge U V U W) (x : Data U V W p q n d i j S) :
    Low (2*p) (b.f.F-b.f.H) ∧ (b.f.F-b.f.H).coeff (2*p)=1 := by
  have e := early b x
  have p0 := x.cut.hs.pos
  have st := x.cut.st
  have l : Low (2*p) (V^2) := by rw [sq,two_mul];exact x.cut.hs.low.prod x.cut.hs.low
  have r : Low (2*q) (W^2) := by rw [sq,two_mul];exact x.cut.ht.low.prod x.cut.ht.low
  have f : Low (2*p) (b.f.F-b.f.H) := by
    apply Low.strip _ b.f.raw.u
    rw [mul_comm _ U]
    have tot := (e.mono (show 2*p≤3*p by omega)).plus ((l.minus (r.mono (by omega))).right b.f.b.A)
    rwa [sub_add_cancel] at tot
  have z := e (2*p) (by omega)
  rw [coeff_sub,sub_eq_zero,mul_comm U,f.head,b.f.raw.u,mul_one,
    (l.minus (r.mono (show 2*p≤2*q by omega))).head,b.f.a0,mul_one,coeff_sub (V^2),r _ (by omega),
    sub_zero,sq,two_mul,x.cut.hs.low.leading x.cut.hs.low,x.cut.hs.at_s,one_mul,←two_mul] at z
  exact ⟨f,z⟩

theorem earlyCost (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (cp : c<p) (uc : U.coeff c=1) (pos : 0<c) (g : Low c (U-1)) :
    1≤((V^2-W^2)*b.f.b.A).coeff (2*p+c) := by
  obtain ⟨lo,at2⟩ := drop b x
  have act := pair_le b.f.raw.am b.f.raw.hb c (p+p)
  have pay := two_pos b.f.b b.f.raw b.f.ind b.f.head x.cut.hs.at_s x.cut.hs.low
  have ff : b.f.F.coeff (2*p+c)=1 := by
    apply (b.f.bf _).resolve_left
    intro z
    rw [show c+(p+p)=2*p+c by omega,b.f.eq,lift_coeff,z,Int.cast_zero] at act
    exact (mul_pos (actPos b.f.raw.pos b.f.raw.hu b.f.raw.hv
      (i:=c) (.inl (uc.trans_ne one_ne_zero))) pay).not_le act
  have lead := g.leading lo
  rw [sub_mul,one_mul,coeff_sub,coeff_sub U,coeff_one,if_neg (show c≠0 by omega),uc,at2,
    show c+2*p=2*p+c by omega] at lead
  have y := early b x (2*p+c) (by omega)
  rw [coeff_sub,sub_eq_zero] at y
  have h := b.f.bh (2*p+c)
  rw [coeff_sub,ff] at lead
  omega
end G111
