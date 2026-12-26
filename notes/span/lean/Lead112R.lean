import Shape110
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem mul_nn_early {P Q : ZP} (a : ∀ i, 0≤P.coeff i) (low : Low k P)
    (b : ∀ j, k+j≤n → 0≤Q.coeff j) : 0≤(P*Q).coeff n := by
  rw [coeff_mul]
  refine sum_nonneg ?_
  rintro ⟨i,j⟩ h
  have eq : i+j=n := mem_antidiagonal.mp h
  by_cases t : i<k
  · simp [low i t]
  exact mul_nonneg (a i) (b j (by omega))

theorem lead_compare (b : Bridge U V U W) (hs : First p V) (ht : First q W)
    (st : p<q) (low : Low n (err p U V)) (five : n≤5*p)
    (gap : ∀ j, 0<j → 2*q+j≤n → U.coeff j=0) :
    b.f.K.coeff n ≤ b.f.H.coeff n := by
  have u := b.f.raw.u
  have eq : (b.f.H-b.f.K)*U^3=W^2*(U+W)*b.f.K := by
    have h := b.f.swap'
    simp only [Side.K,norm,nm] at h ⊢
    norm_num at h
    linear_combination U*h
  have l : Low (n+1-2*q) (1-U) := by
    intro j lt
    by_cases z : j=0
    · simp [z,u]
    rw [coeff_sub,coeff_one,if_neg z,gap j (by omega) (by omega),sub_self]
  have l3 : Low (n+1-2*q) (1-U^3) := by
    rw [show (1-U^3)=(1-U)*(1+U+U^2) by ring]
    exact l.right _
  have e2 : Low (2*q) (W^2) := by rw [sq,two_mul];exact ht.low.prod ht.low
  have trunc : Low (n+1) (b.f.H-b.f.K-W^2*(U+W)*b.f.K) := by
    apply Low.strip _ (show (U^3).coeff 0=1 by rw [coeff_zero_eq_eval_zero,eval_pow,
        ←coeff_zero_eq_eval_zero,u,one_pow])
    rw [sub_mul,eq]
    rw [show W^2*(U+W)*b.f.K-W^2*(U+W)*b.f.K*U^3 =
        W^2*(U+W)*b.f.K*(1-U^3) by ring]
    exact ((((e2.right _).right _).prod l3).mono (by omega))
  have w (i : ℕ) : 0≤W.coeff i := by have := b.h.raw.hv i;omega
  have nn (i : ℕ) : 0≤(W^2*(U+W)).coeff i := by
    apply mul_nn_early (k:=0) _ (fun j l => by omega)
    · intro j _
      rw [coeff_add]
      have := b.f.raw.hu j
      have := w j
      omega
    intro j
    rw [sq]
    exact mul_nn_early w (k:=0) (fun j l => by omega) (fun x _ => w x)
  have ok := mul_nn_early (n:=n) nn (e2.right (U+W)) (Q:=b.f.K) (fun j hj => by
    have := b.f.k3 hs low (show j<n by omega) (by omega)
    omega)
  have a := trunc n (by omega)
  rw [coeff_sub,coeff_sub] at a
  omega

theorem out_before (b : Bridge U V U W) (hs : First p V) (ht : First q W)
    (st : p<q) (low : Low n (err p U V)) (five : n≤5*p)
    (gap : ∀ j, 0<j → 2*q+j≤n → U.coeff j=0)
    (stop : n=5*p ∨ (err p U V).coeff n≠0) : (err p U V).coeff n=1 := by
  have high := lead_compare b hs ht st low five gap
  have h := b.f.bh n
  have pos : 0<(err p U V).coeff n := by
    by_contra! bad
    have := b.f.crest hs low five stop bad
    omega
  have := errSign hs b.f.raw.hu b.f.raw.hv b.f.raw.u pos.ne'
  omega
end G112Audit
#check G112Audit.mul_nn_early
#print axioms G112Audit.mul_nn_early
#check G112Audit.lead_compare
#print axioms G112Audit.lead_compare
#check G112Audit.out_before
#print axioms G112Audit.out_before
