import Last112
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110 G111
namespace G112
variable {U V W : ZP} {p q n d i j S c m t k : ℕ}
theorem edge (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hi : n=2*p+i) (a : (err p U V).coeff n=1) (gap : Low (p+1) (U-1)) :
    q≤p+d ∧ b.f.B.coeff (p+d-q)=1 := by
  have st := x.cut.st
  have nd := x.at_n
  have di := x.di
  have off := x.pos
  have lt := (strict b x a).1
  have sd := x.endpt
  have ij := x.ij
  obtain ⟨k,den,_⟩ := late b x hi a gap
  have no := noPlus b x gap (by omega)
  have f := latePair b x hi a gap den
  rw [read_at _ (show 2*q≤n+p by omega),show n+p-2*q=p+d by omega] at f
  by_contra fail
  have grd : 1≤b.f.K.coeff (p+d) := by
    by_cases m : n+p<3*q
    · rw [read_lt _ m] at f;omega
    rw [read_at _ (by omega),show n+p-3*q=p+d-q by omega] at f
    have y := (bitEntry b x gap (show p+d-q<p by omega)).resolve_right (fun u => fail ⟨by omega,u.2⟩)
    omega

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
end G112
#check G112.edge
#print axioms G112.edge
