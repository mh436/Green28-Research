import FPlace112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem f_three_mass (f : Side U V U W) (hs : First p V) (lo : Low (3*p+1) (err p U V))
    (inc : 0≤(err p U V*f.b.A).coeff (3*p+p))
    (hc : Heavy U c m) (mm : 2*p<m) :
    f.B.coeff (3*p)+real_read (3*p) c f.B=f.a^2 := by
  have hp := hs.pos
  have a := f.drift lo (show p≤2*p by omega) (by omega)
  have a1 := f.drift lo (show p≤p by omega) (by omega)
  have h0 : f.money 0=1 := by
    rw [Side.money,coeff_mul_zero,lift_coeff,f.raw.u,f.raw.b,Int.cast_one,one_mul]
  have f2 := f.push lo (show p≤2*p by omega) (by omega)
    (by rw [show 2*p-p=p by omega,(f.act_hit hs.at_s).1]) hs
  rw [Nat.sub_self,h0,(f.act_hit hs.at_s).1,Int.cast_one] at a1
  rw [show 2*p-p=p by omega,f2.1,Int.cast_one] at a
  have u : f.money (2*p)=1-f.a+f.a^2 := by
    rw [show f.money p=1-f.a by linarith only [a1]] at a
    linarith only [a]
  have z := (row_cap f hs lo (by omega)).2
  rw [show 3*p-p=2*p by omega,u] at z
  have off : (err p U V*f.b.A).coeff (3*p+p) = 0 := le_antisymm
    (z (by linarith only [f.raw.lt])) inc
  have e := f.mass (3*p)
  rw [row_int f hs lo (by omega),off,Int.cast_zero,show 3*p-p=2*p by omega,u] at e
  have h : f.F.coeff (3*p)=1 := by
    apply (f.bf _).resolve_left
    intro v
    rw [v,Int.cast_zero] at e
    linarith only [f.cubic,e,(f.cost (3*p)).1,
      mul_pos f.raw.pos (show 0<1-f.a+f.a^2 by linarith [f.raw.lt,sq_nonneg f.a])]
  rw [h,Int.cast_one] at e
  have val : f.money (3*p)=f.a^2 := by linarith only [e,f.cubic]
  rw [pair_total f hs hc (by omega) (by rw [val];nlinarith [f.raw.pos,f.raw.lt])] at val
  exact val

theorem f_ban (f : Side U V U W) (uk : U.coeff k=1) (vi : V.coeff i=1)
    (one : f.B.coeff t=1) (eq : k+t=i+y) : f.B.coeff y=0 := by
  have z := G109.heavyOnly f.raw uk
  have a : (act f.a U V).coeff k=1 := by rw [realAct,uk,z];push_cast;ring
  have sp := actPos f.raw.pos f.raw.hu f.raw.hv (Or.inr (vi.trans_ne one_ne_zero))
  exact le_antisymm (le_of_not_gt fun v => saturated f.raw.am f.raw.hb f.raw.bin eq
    (by rintro rfl;omega) a one sp v) (f.raw.hb _)
end G112Audit
#check G112Audit.f_three_mass
#print axioms G112Audit.f_three_mass
#check G112Audit.f_ban
#print axioms G112Audit.f_ban
