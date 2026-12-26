import Mirror112
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110 G111
namespace G112
variable {U V W : ZP} {p q n d i j S c m f g y k : ℕ}

theorem avoid (b : Bridge U V U W) (vf : V.coeff f=1) (vg : V.coeff g=1)
    (dif : f≠g) (z : b.f.B.coeff y=1) (eq : f+y=g+k) : b.f.B.coeff k≠1 := by
  intro bad
  have bound := twoCells b.f.raw.am b.f.raw.hb b.f.raw.bin eq dif
  rw [realAct,realAct,vf,vg,z,bad] at bound
  have gt := G105.light _ b.f.raw.pos b.f.cubic
  rcases b.f.raw.hu f with l|l <;> rcases b.f.raw.hu g with r|r <;>
    rw [l,r] at bound <;> push_cast at bound <;> linarith

theorem reach (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hi : n=2*p+i) (a : (err p U V).coeff n=1) (l : p<i)
    (hc : Heavy U c m) :
    c≤p+d ∧ b.f.B.coeff (p+d-c)=1 := by
  have ij := x.ij
  have off := x.pos
  have le := (strict b x a).1
  have xn := x.at_n
  have st := x.cut.st
  have rel := x.rel
  have sd := x.endpt
  have span := x.span
  have di := x.di
  obtain ⟨pc,cm,deg,supp⟩ := hc
  have m0 : p+d<m := by omega
  have uc := (supp c).mpr (by omega)
  have ci : i≤c := by
    by_contra! h
    exact zero_ne_one ((x.gap b pc h (by omega)).symm.trans uc)
  have hit := deficit b x hi a l
  rw [b.f.k2 x.cut.hs x.cut.f (by omega) (by omega)] at hit
  have full : b.f.F.coeff (p+d)=1 := by have := b.f.bf (p+d);omega
  have z := avoid b ((x.form (p+S)).mpr (by omega)) ((x.form (p+j)).mpr (by omega))
    (by omega) b.f.raw.b (show p+S+0=p+j+d by omega)
  have left : b.f.money d=0 := by
    have t := ((low_lift (simple b x hi)).right b.f.B) d di
    rw [show liftR (U-1)=liftR U-1 by simp [liftR],sub_mul,one_mul,coeff_sub,sub_eq_zero] at t
    exact t.trans ((b.f.below x.cut.hs le).1.resolve_right z)
  have h := b.f.drift x.cut.f (show p≤p+d by omega) (by omega)
  rw [full,Int.cast_one,Nat.add_sub_cancel_left,left,mul_zero,add_zero] at h
  have no := avoid b ((x.form (p+i)).mpr (by omega)) x.cut.hs.at_s (by omega)
    (third b x hi l) (show p+i+(3*p-2*q)=p+(p+d) by omega)
  by_contra fail
  have y : Low c (U-1) := by
    intro k kl
    have u := supp k
    have := b.f.raw.hu k
    rw [coeff_sub,coeff_one]
    split <;> omega
  have eq : (liftR (U-1)*b.f.B).coeff (p+d)=0 := by
    apply (low_lift y).mul_zero
    intro k kl km ne
    rw [lift_coeff,coeff_sub,coeff_one,if_neg (show k≠0 by omega),sub_zero] at ne
    have uk := (b.f.raw.hu k).resolve_left (fun e => ne (by simp [e]))
    have eq := (supp k).mp uk
    have same : k=c := by omega
    subst k
    exact (b.f.below x.cut.hs (by omega)).1.resolve_right (fun h => fail ⟨km,h⟩)
  rw [show liftR (U-1)=liftR U-1 by simp [liftR],sub_mul,one_mul,coeff_sub,sub_eq_zero] at eq
  exact no (eq.symm.trans h.symm)
end G112
#check G112.reach
#print axioms G112.reach
