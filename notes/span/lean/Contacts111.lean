import Early111
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G111
variable {U V W : ZP} {p q n d i j S c : ℕ}

theorem contact (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hi : n=2*p+i) (cp : c<p) (uc : U.coeff c=1) (pos : 0<c) (g : Low c (U-1)) :
    mark b.f.B c (2*i) ∨ mark b.f.B c (2*j) ∨ mark b.f.B c (2*S) := by
  have pay := earlyCost b x cp uc pos g
  have h : V^2-W^2=X^(2*p)-X^(2*q)-X^n*six i j d := by
    linear_combination -cancel b x hi
  rw [h,sub_mul,sub_mul,coeff_sub,coeff_sub,mul_comm (X^(2*p)),Nat.add_comm (2*p) c,
    coeff_mul_X_pow] at pay
  have l : b.f.b.A.coeff c=0 := by
    rcases b.f.lowBit x.cut.hs cp with a|⟨_,a⟩
    · exact a
    have := b.f.free uc pos
    linarith
  rw [l] at pay
  have bit (t : ℕ) : (read (c+2*p) (2*p+t) b.f.b.A=0 ∨
      (read (c+2*p) (2*p+t) b.f.b.A=1 ∧ mark b.f.B c t)) := by
    by_cases le : t≤c
    · rw [read_at _ (by omega),show c+2*p-(2*p+t)=c-t by omega]
      rcases b.f.lowBit x.cut.hs (show c-t<p by omega) with z|⟨u,v⟩
      · exact .inl z
      · exact .inr ⟨u,le,v⟩
    exact .inl (read_lt _ (by omega))
  have nonneg (k : ℕ) (hk : 2*p≤k) : 0≤read (c+2*p) k b.f.b.A := by
    have := bit (k-2*p)
    rw [show 2*p+(k-2*p)=k by omega] at this
    omega
  have ij := x.ij
  have eq := x.endpt
  have st := x.cut.st
  simp only [six,mul_sub,mul_add,←pow_add] at pay
  simp only [sub_mul,add_mul,coeff_add,coeff_sub,
    show ∀ (k : ℕ) (P : ZP) (m : ℕ), (X^k*P).coeff m=read m k P from fun _ _ _ => rfl] at pay
  rw [show n+i=2*p+2*i by omega,show n+(i+2*(j-i))=2*p+2*j by omega,
    show n+(i+(2*(j-i)+2*d))=2*p+2*S by omega] at pay
  have r := nonneg (2*q) (by omega)
  have v := nonneg (n+d) (by omega)
  have w := nonneg (n+(d+2*(j-i))) (by omega)
  have u := nonneg (n+(d+2*j)) (by omega)
  by_contra! no
  rcases bit (2*i) with a|a
  · rcases bit (2*j) with h|h
    · rcases bit (2*S) with z|z
      · omega
      exact no.2.2 z.2
    exact no.2.1 h.2
  exact no.1 a.2
end G111
#check G111.contact
#print axioms G111.contact
