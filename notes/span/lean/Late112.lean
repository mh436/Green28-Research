import Pairing112
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110 G111
namespace G112
variable {U V W : ZP} {p q n d i j S c m t k : ℕ}
theorem latePair (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hi : n=2*p+i) (a : (err p U V).coeff n=1) (gap : Low (p+1) (U-1)) (big : ¬mark b.f.B p d) :
    1≤read (n+p) (2*q) b.f.K+read (n+p) (3*q) b.f.K := by
  have off := x.pos
  have h := costHigh b x hi a gap
  rw [cancel b x hi,mul_assoc,mul_comm (X^n),Nat.add_comm n p,coeff_mul_X_pow] at h
  unfold six at h
  simp only [sub_mul,add_mul,coeff_add,coeff_sub,
    show ∀ (k : ℕ) (P : ZP) (m : ℕ), (X^k*P).coeff m=read m k P from fun _ _ _ => rfl] at h
  have dd := (strict b x a).1
  have z0 : read p d b.f.b.A=0 := by
    rw [read_at _ dd.le]
    exact (b.f.lowBit x.cut.hs (show p-d<p by omega)).resolve_right (fun v => big ⟨dd.le,v.2⟩)
  rw [z0,Nat.add_comm p n] at h
  have bit (t : ℕ) (pos : 0<t) : 0≤read p t b.f.b.A ∧ read p t b.f.b.A≤1 := by
    by_cases le : t≤p
    · rw [read_at _ le]
      have := b.f.lowBit x.cut.hs (show p-t<p by omega)
      omega
    rw [read_lt _ (by omega)];omega
  have l1 := bit (d+2*j) (by omega)
  have l2 := bit (d+2*(j-i)) (by omega)
  have di := x.di
  have l3 := bit i (by omega)
  have l4 := bit (i+2*(j-i)) (by omega)
  have l5 := bit (i+2*(j-i+d)) (by omega)
  omega

theorem noEchoLate (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hi : n=2*p+i) (a : (err p U V).coeff n=1)
    (gap : Low (p+1) (U-1)) (big : ¬mark b.f.B p d) :
    b.f.B.coeff (3*p-2*q)≠1 := by
  intro z
  have st := x.cut.st
  have rel := x.rel
  have nd := x.at_n
  have off := x.pos
  have lt := (strict b x a).1
  have d0 := x.di
  have f := latePair b x hi a gap big
  rw [read_at _ (show 2*q≤n+p by omega),show n+p-2*q=p+d by omega] at f
  have grd : 1≤b.f.K.coeff (p+d) := by
    by_cases m : n+p<3*q
    · rw [read_lt _ m] at f;omega
    rw [read_at _ (by omega)] at f
    let k := n+p-3*q
    change 1≤b.f.K.coeff (p+d)+b.f.K.coeff k at f
    have e : k+q=p+d := by dsimp [k];omega
    rcases bitEntry b x gap (show k<p by omega) with zz|⟨zz,_⟩
    · omega
    have w := (x.back b (q+d)).mpr (by omega)
    have bad := shiftedVoid b.f.raw b.h.raw.hv b.h.raw.dv.le b.f.flip w z
    rw [show q+d+(3*p-2*q)=2*p+k by omega] at bad
    have eq := (b.f.pre x.cut.hs x.cut.f (show 2*p+k<n by omega)).1
    rw [read_at _ (by omega),Nat.add_sub_cancel_left,zz] at eq
    exact False.elim ((b.f.hit (eq.trans_ne one_ne_zero)).2.1.ne bad.symm)
  have no := avoid b ((x.form (p+i)).mpr (by omega)) x.cut.hs.at_s (by omega)
    z (show p+i+(3*p-2*q)=p+(p+d) by omega)
  have sd := x.endpt
  have dz := avoid b ((x.form (p+S)).mpr (by omega)) ((x.form (p+j)).mpr (by omega))
    (by omega) b.f.raw.b (show p+S+0=p+j+d by omega)
  have y := zeroCost b x hi a gap
  rw [sub_mul,one_mul,coeff_sub] at y
  unfold Side.K at grd
  have zero : b.f.B.coeff d=0 := (b.f.below x.cut.hs lt).1.resolve_right dz
  have dig := b.f.digits ((lows x.cut.f).mono (show p+d≤n-p by omega)) (show p≤p+d by omega)
  obtain ⟨v,ev⟩ := dig
  rw [Nat.add_sub_cancel_left,zero,(lows x.cut.f) _ (by omega)] at ev
  simp only [Int.cast_zero,zero_add,mul_zero,add_zero] at ev
  have one : b.f.B.coeff (p+d)=1 ∨ b.f.B.coeff (p+d)=0 := by
    have u := b.f.raw.hb (p+d)
    have w := b.f.raw.bound (p+d)
    rw [ev] at u w ⊢
    norm_cast at *
    omega
  have bz := one.resolve_left no
  have res := b.f.b.entry (p+d)
  have ind := b.f.ind (b.f.b.A.coeff (p+d)+b.f.b.Q.coeff (p+d)) (-b.f.b.P.coeff (p+d))
     (b.f.b.Q.coeff (p+d)) (by rw [bz] at res;norm_num at res;push_cast;linarith only [res])
  omega
theorem late (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hi : n=2*p+i) (a : (err p U V).coeff n=1)
    (gap : Low (p+1) (U-1)) :
    d+2*j≤p ∧ ¬mark b.f.B p d ∧ mark b.f.B p (d+2*(j-i)) ∧
    mark b.f.B p (d+2*j) ∧ mark b.f.B p (i+d) := by
  have len := tight b x hi a gap
  have big := noFront b x gap (by have := x.pos;omega)
  have st := x.cut.st
  have rel := x.rel
  have nd := x.at_n
  have off := x.pos
  have di := x.di
  obtain ⟨u,v⟩ := ((marks b x hi a gap).resolve_left (fun h => big h.1)).resolve_left
     (fun h => big h.1)
  refine ⟨len,big,u,v,?_⟩
  have y := cubicCost b x hi gap
  have zero := (bitEntry b x gap (show 3*p-2*q<p by omega)).resolve_right
     (fun t => noEchoLate b x hi a gap big t.2)
  rw [read_at _ rel,zero] at y
  simp only [six,mul_sub,mul_add,←pow_add] at y
  simp only [sub_mul,add_mul,coeff_add,coeff_sub,
    show ∀ (s : ℕ) (P : ZP) (m : ℕ), (X^s*P).coeff m=read m s P from fun _ _ _ => rfl] at y
  rw [pushed b x hi u,pushed b x hi v] at y
  have nn (s : ℕ) : 0≤read (3*p) (n+s) b.f.b.A := by
    by_cases l : 3*p<n+s
    · rw [read_lt _ l]
    rw [read_at _ (by omega)]
    have := b.f.lowBit x.cut.hs (show 3*p-(n+s)<p by omega)
    omega
  have r1 := nn i
  have r2 := nn (i+2*(j-i))
  have r3 := nn (i+(2*(j-i)+2*d))
  have pos : 1≤read (3*p) (n+d) b.f.b.A := by omega
  have le : n+d≤3*p := by by_contra! z; rw [read_lt _ z] at pos;omega
  rw [read_at _ le,show 3*p-(n+d)=p-(i+d) by omega] at pos
  exact ⟨by omega, ((b.f.lowBit x.cut.hs (show p-(i+d)<p by omega)).resolve_left
    (by omega)).2⟩
end G112
#check G112.late
#print axioms G112.late
