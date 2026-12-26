import High112
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110 G111
namespace G112
variable {U V W : ZP} {p q n d i j S k : ℕ}

theorem lowEntry (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hi : n=2*p+i) (l : p<i) (lt : k<p) :
    b.f.K.coeff k=0 ∨ (b.f.K.coeff k=1 ∧ b.f.B.coeff k=1) := by
  have y := ((simple b x hi).right b.f.b.A) k (by omega)
  rw [sub_mul,one_mul,coeff_sub,sub_eq_zero] at y
  unfold Side.K
  rw [y]
  exact b.f.lowBit x.cut.hs lt

theorem third (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hi : n=2*p+i) (l : p<i) :
    b.f.B.coeff (3*p-2*q)=1 := by
  have rel := x.rel
  have p0 := x.cut.hs.pos
  have st := x.cut.st
  have f := (b.f.pre x.cut.hs x.cut.f (show 3*p<n by omega)).2
  have h := b.f.changeRow b.h x.cut.ht (x.cut.g.mono (show 3*p≤n by omega))
    (G110.same U (3*p)) (by omega)
  rw [read_at _ (show 2*p≤3*p by omega),read_at _ le_rfl,Nat.sub_self,b.f.k0,
    show 3*p-2*p=p by omega,b.f.k2 (n:=p) x.cut.hs x.cut.f (by omega) (by omega),
    (b.f.act_hit x.cut.hs.at_s).1] at f
  rw [x.cut.g _ (by omega),sub_self,read_at _ rel,read_lt _ (show 3*p<3*q by omega)] at h
  have fv := b.f.bf (3*p)
  have hv := b.f.bh (3*p)
  rcases lowEntry b x hi l (show 3*p-2*q<p by omega) with z|z
  · omega
  exact z.2

theorem deficit (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hi : n=2*p+i) (a : (err p U V).coeff n=1) (l : p<i) :
    1≤b.f.K.coeff (p+d) := by
  have st := x.cut.st
  have rel := x.rel
  have nd := x.at_n
  have off := x.pos
  have lt := (strict b x a).1
  have f := highPair b x hi a l
  rw [read_at _ (show 2*q≤n+p by omega),show n+p-2*q=p+d by omega] at f
  by_cases m : n+p<3*q
  · rw [read_lt _ m] at f;omega
  rw [read_at _ (by omega)] at f
  let k := n+p-3*q
  change 1≤b.f.K.coeff (p+d)+b.f.K.coeff k at f
  have e : k+q=p+d := by dsimp [k];omega
  rcases lowEntry b x hi l (show k<p by omega) with z|⟨z,_⟩
  · omega
  have w := (x.back b (q+d)).mpr (by omega)
  have bad := shiftedVoid b.f.raw b.h.raw.hv b.h.raw.dv.le b.f.flip w (third b x hi l)
  rw [show q+d+(3*p-2*q)=2*p+k by omega] at bad
  have eq := (b.f.pre x.cut.hs x.cut.f (show 2*p+k<n by omega)).1
  rw [read_at _ (by omega),Nat.add_sub_cancel_left,z] at eq
  have hit := b.f.hit (eq.trans_ne one_ne_zero)
  exact False.elim (hit.2.1.ne bad.symm)
end G112
#check G112.third
#print axioms G112.third
#check G112.deficit
#print axioms G112.deficit
