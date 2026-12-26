import ExactCost112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
theorem read_same (f : Side U V U W) (hs : First p V)
    (nv : n<p+i) (den : ¬flag f.b.A n i) :
    read n i f.b.A=0 := (read_flag f hs nv).resolve_right (fun y => den y.2)

theorem tail_form (b : Bridge U V U W) (h : Window b p q n d i j S e) :
    ((V-X^p)*(V-X^p)*b.h.b.A).coeff (n+q)=read (e+q) (j+j) b.h.b.A := by
  have ij := h.data.ij
  have rd := h.rd
  have pq := h.data.cut.st
  have pe := h.pe
  have p0 := h.data.cut.hs.pos
  have d0 := h.data.pos
  have ei := h.ei
  have iq := h.iq
  have sd := h.data.endpt
  have ne := h.ne
  let A := b.h.b.A
  have fac : (V-X^p)*(V-X^p) = X^(2*p)*(X^(i+i)+X^(i+j)+X^(i+S)+X^(i+j)+
      X^(j+j)+X^(j+S)+X^(i+S)+X^(j+S)+X^(S+S)) := by
    rw [emit h.data.form b.f.raw.hv (by omega) ij (by omega)]
    simp only [two_mul,pow_add]
    ring
  have pre := first_cannot b h (show i≤e+q-i by omega) (by omega)
  have no_i : ¬flag A (e+q) (i+i) := by
    rintro ⟨l,z⟩
    apply pre
    exact .inl ⟨by omega, by rw [show e+q-i-i=e+q-(i+i) by omega];exact z⟩
  have no_j : ¬flag A (e+q) (i+j) := by
    rintro ⟨l,z⟩
    apply pre
    exact .inr ⟨by omega, by rw [show e+q-i-j=e+q-(i+j) by omega];exact z⟩
  have n1 := read_same b.h h.data.cut.ht (by omega) no_i
  have n2 := read_same b.h h.data.cut.ht (by omega) no_j
  rw [fac,mul_assoc,mul_comm (X^(2*p)),show n+q=e+q+2*p by omega,coeff_mul_X_pow]
  simp only [add_mul,coeff_add,
    show ∀ (k : ℕ) (P : ZP) (m : ℕ), (X^k*P).coeff m=read m k P from fun _ _ _ => rfl]
  rw [n1,n2,read_lt _ (show e+q<i+S by omega),read_lt _ (show e+q<j+S by omega),
      read_lt _ (show e+q<S+S by omega)]
  ring

theorem last_only (b : Bridge U V U W) (h : Window b p q n d i j S e) :
    2*j≤e+q ∧ b.h.B.coeff (e+q-2*j)=1 := by
  have a := square_cost b h
  rw [tail_form b h] at a
  have ei := h.ei
  have ij := h.data.ij
  have le : j+j≤e+q := by
    by_contra! lt
    rw [read_lt _ lt] at a
    omega
  rw [read_at _ le,←two_mul j] at a
  have z := b.h.lowBit h.data.cut.ht (show e+q-2*j<q by omega)
  exact ⟨by omega, (z.resolve_left (by omega)).2⟩
end G112Audit
#check G112Audit.read_same
#print axioms G112Audit.read_same
#check G112Audit.tail_form
#print axioms G112Audit.tail_form
#check G112Audit.last_only
#print axioms G112Audit.last_only
