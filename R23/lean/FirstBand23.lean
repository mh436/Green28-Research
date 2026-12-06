import UnitShift23
import DeepCoefficient22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R23

theorem low_norm_word {m P D : ℤ[X]} {t k : ℕ} (top : m.coeff 4=1)
    (tr : m.coeff 3= -1) (sec : m.coeff 2=1) (before : k<t) :
    (word m P D 0 t).coeff k=(P^4*D).coeff k := by
  have e:=jet_base (P:=P) (D:=D) top tr sec (show k<4*t by omega)
  simpa [shifted,not_le_of_gt before,show ¬3*t≤k by omega] using e

theorem square_band_identity {P D K : ℤ[X]} {a : ℕ} (mask : P=1+X^a*K) (i : ℕ) :
    (P^2*D).coeff i=2*(P^3*D).coeff i-(P^4*D).coeff i+
      shifted (K^2*(P^2*D)) (2*a) i := by
  have e : P^2*D=C 2*(P^3*D)-P^4*D+X^(2*a)*(K^2*(P^2*D)):=by
    rw [mask,show 2*a=a*2 by omega,pow_mul];norm_num;ring
  simpa only [coeff_add,coeff_sub,coeff_C_mul,shift_coeff] using congrArg (fun R:ℤ[X]=>R.coeff i) e

theorem first_band {A B : Poly} {t s a} {m P D : ℤ[X]} (H : Side A B t s 0 m P D)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (tr : m.coeff 3= -1) (sec : m.coeff 2=1) {k : ℕ} (low : k<t)
    (range : k<2*a ∨ (k=2*a ∧ B.coeff k=0)) :
    -1≤(P^2*D).coeff k ∧ (P^2*D).coeff k≤1 := by
  obtain ⟨K,form,k0⟩:=first_mask_factor H.real_factor.a0 au ap least
  rw [←H.mask] at form
  have e:=square_band_identity (D:=D) form k
  have f:=low_norm_word (P:=P) (D:=D) H.top tr sec low
  rw [←f] at e
  obtain ⟨bm,bits⟩:=H.low k low
  change B.coeff k=((P^3*D).coeff k:ℝ) at bm
  have mb : IsBit ((P^3*D).coeff k):=by
    rw [bm] at bits
    change _=0 ∨ _=1
    exact_mod_cast bits
  have F:=H.bits k
  have sat (one : (P^3*D).coeff k=1) : (word m P D 0 t).coeff k=1:=by
    have b1 : B.coeff k=1:=by simpa [one] using bm
    have S:=H.real_factor
    have live:=nonzero_sum A B S.ha S.hb (S.a0 ▸ one_ne_zero) (b1 ▸ one_ne_zero)
    have filled:=(S.bits k).resolve_left (by simpa using live)
    have eq:=H.real_coeff k
    rw [filled] at eq
    exact_mod_cast eq.symm
  rcases range with lt|⟨eq,zero⟩
  · rw [show shifted (K^2*(P^2*D)) (2*a) k=0 by simp [shifted,not_le_of_gt lt],add_zero] at e
    rcases mb with z|o
    · rcases F with f0|f1 <;> omega
    · have :=sat o;omega
  · subst k
    rw [show shifted (K^2*(P^2*D)) (2*a) (2*a)=1 by
      simp [shifted,mul_coeff_zero,zero_pow_coeff K k0,zero_pow_coeff P H.p0,H.d0]] at e
    rw [zero] at bm
    have mz : (P^3*D).coeff (2*a)=0:=by exact_mod_cast bm.symm
    rcases F with f0|f1 <;> omega

theorem mass_nonnegative {A B : Poly} {t s a} {m P D : ℤ[X]} (H : Side A B t s 0 m P D)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (tr : m.coeff 3= -1) (sec : m.coeff 2=1) {i : ℕ} (early : i<2*t)
    (range : i<t+2*a ∨ (i=t+2*a ∧ B.coeff (2*a)=0)) :
    0≤(P^3*D).coeff i := by
  have S:=H.real_factor
  by_cases before : i<t
  · obtain ⟨e,_⟩:=H.low i before
    have z:=S.hb i;rw [e] at z;exact_mod_cast z
  · have fit : t≤i:=by omega
    have cut : i-t<2*a ∨ i-t=2*a ∧ B.coeff (i-t)=0:=by
      rcases range with lt|⟨eq,zero⟩
      · exact Or.inl (by omega)
      · right
        have e : i-t=2*a:=by omega
        exact ⟨e,e.symm ▸ zero⟩
    have bounds:=first_band H au ap least tr sec (by omega : i-t<t) cut
    have read:=H.first_two tr i early
    rw [shifted,if_pos fit] at read
    have bits:=(signed_round (S.hb i) (S.toNormalized.ub i) S.positive S.below bounds read).1
    exact (bit_bounds bits).1

end Green28R23
