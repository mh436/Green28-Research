import Echo112
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110 G111
namespace G112
variable {U V W : ZP} {p q n d i j S c m t k : ℕ}

theorem pushed (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hi : n=2*p+i) (mt : mark b.f.B p t) :
    read (3*p) (n+t) b.f.b.A=0 := by
  have di := x.di
  by_cases e : n+t≤3*p
  · rw [read_at _ e]
    have no := avoid b x.cut.hs.at_s ((x.form (p+i)).mpr (by omega)) (by omega)
      mt.2 (show p+(p-t)=p+i+(3*p-(n+t)) by omega)
    rcases b.f.lowBit x.cut.hs (show 3*p-(n+t)<p by omega) with h|h
    · exact h
    exact False.elim (no h.2)
  exact read_lt _ (by omega)

theorem tight (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hi : n=2*p+i) (a : (err p U V).coeff n=1)
    (gap : Low (p+1) (U-1)) : d+2*j≤p := by
  by_contra! big
  have st := x.cut.st
  have rel := x.rel
  have nd := x.at_n
  have off := x.pos
  have di := x.di
  obtain ⟨u,v⟩ := ((squeeze b x a hi gap).2.resolve_left (not_le.mpr big))
  have y := cubicCost b x hi gap
  have zero := (bitEntry b x gap (show 3*p-2*q<p by omega)).resolve_right
     (fun t => noEcho b x hi a gap big t.2)
  rw [read_at _ rel,zero] at y
  simp only [six,mul_sub,mul_add,←pow_add] at y
  simp only [sub_mul,add_mul,coeff_add,coeff_sub,
    show ∀ (s : ℕ) (P : ZP) (m : ℕ), (X^s*P).coeff m=read m s P from fun _ _ _ => rfl] at y
  rw [pushed b x hi u,pushed b x hi v,read_lt _ (show 3*p<n+(d+2*j) by omega)] at y
  have nn (s : ℕ) : 0≤read (3*p) (n+s) b.f.b.A := by
    by_cases l : 3*p<n+s
    · rw [read_lt _ l]
    rw [read_at _ (by omega)]
    have := b.f.lowBit x.cut.hs (show 3*p-(n+s)<p by omega)
    omega
  have r1 := nn i
  have r2 := nn (i+2*(j-i))
  have r3 := nn (i+(2*(j-i)+2*d))
  omega
end G112
#check G112.tight
#print axioms G112.tight
