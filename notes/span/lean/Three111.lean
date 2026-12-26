import Cost111
import Cancel111
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G111
variable {U V W : ZP} {p q n d i j S : ℕ}

def mark (B : RP) (p t : ℕ) : Prop := t≤p ∧ B.coeff (p-t)=1

theorem marks (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hi : n=2*p+i) (a : (err p U V).coeff n=1) (gap : Low (p+1) (U-1)) :
    let M := mark b.f.B p
    (M d ∧ M (d+2*(j-i))) ∨ (M d ∧ M (d+2*j)) ∨
        (M (d+2*(j-i)) ∧ M (d+2*j)) := by
  have h := orderCost b x hi a gap
  have h1 := x.pos
  have h2 := x.di
  have h3 := x.ij
  rw [cancel b x hi,mul_assoc,mul_comm (X^n),Nat.add_comm n p,coeff_mul_X_pow] at h
  unfold six at h
  simp only [sub_mul,add_mul,coeff_add,coeff_sub,
    show ∀ (k : ℕ) (P : ZP) (m : ℕ), (X^k*P).coeff m=read m k P from fun _ _ _ => rfl] at h
  have bit (t : ℕ) (pos : 0<t) : (read p t b.f.b.A=0 ∨
      (read p t b.f.b.A=1 ∧ mark b.f.B p t)) := by
    by_cases le : t≤p
    · rw [read_at _ le]
      rcases b.f.lowBit x.cut.hs (show p-t<p by omega) with z|⟨u,v⟩
      · exact .inl z
      · exact .inr ⟨u,le,v⟩
    exact .inl (read_lt _ (by omega))
  have q (t : ℕ) (pos : 0<t) : 0≤read p t b.f.b.A := by
    have := bit t pos;omega
  have p1 := q i (by omega)
  have p2 := q (i+2*(j-i)) (by omega)
  have p3 := q (i+2*(j-i+d)) (by omega)
  have v1 := bit d h1
  have v2 := bit (d+2*(j-i)) (by omega)
  have v3 := bit (d+2*j) (by omega)
  rcases v1 with z1|⟨z1,m1⟩ <;> rcases v2 with z2|⟨z2,m2⟩ <;>
    rcases v3 with z3|⟨z3,m3⟩ <;> first | omega | exact .inl ⟨m1,m2⟩ | exact .inr (.inl ⟨m1,m3⟩) | exact .inr (.inr ⟨m2,m3⟩)

theorem squeeze (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (a : (err p U V).coeff n=1) (hi : n=2*p+i) (gap : Low (p+1) (U-1)) :
    d+2*(j-i)≤p ∧ (d+2*j≤p ∨
      (mark b.f.B p d ∧ mark b.f.B p (d+2*(j-i)))) := by
  have h := marks b x hi a gap
  have l : j-i≤j := Nat.sub_le _ _
  rcases h with h|h|h
  · exact ⟨h.2.1,.inr h⟩
  · have w := h.2.1
    exact ⟨by omega,.inl w⟩
  exact ⟨h.1.1,.inl h.2.1⟩
end G111
#check G111.marks
#print axioms G111.marks
#check G111.squeeze
#print axioms G111.squeeze
