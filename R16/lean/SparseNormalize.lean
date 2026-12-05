import Normalize
import Mathlib.Data.Finset.Sort

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06
namespace Green28R16

theorem support_shift (P : Poly) (t : Nat) :
    ((X:Poly)^t*P).support=P.support.image (fun i => t+i) := by
  classical
  ext n
  simp only [mem_support_iff,Finset.mem_image,coeff_X_pow_mul']
  by_cases h : t≤n
  · rw [if_pos h]
    constructor
    · exact fun hn => ⟨n-t,hn,by omega⟩
    · rintro ⟨i,hi,eq⟩
      rwa [show n-t=i by omega]
  · rw [if_neg h]
    simp only [ne_eq,not_true_eq_false,false_iff]
    rintro ⟨i,_,e⟩
    omega

theorem card_support_shift (P : Poly) (t : Nat) : ((X:Poly)^t*P).support.card=P.support.card := by
  rw [support_shift,Finset.card_image_of_injective]
  exact fun _ _ h => Nat.add_left_cancel h

/-- Stripping both lowest powers preserves the exact output item count. -/
theorem reduce_normalized (K : Nat)
    (closed : ∀ (U V : Poly), Normalized U V → (U*V).support.card≤K →
      ¬Binary U → ¬Binary V → False) (F : Poly) (bits : Binary F) (cap : F.support.card≤K) : Fair F := by
  intro A B ma mb ha hb eq
  subst F
  let a := A.natTrailingDegree
  let b := B.natTrailingDegree
  let U := down A a
  let V := down B b
  have su : X^a*U=A := strip_trailing A
  have sv : X^b*V=B := strip_trailing B
  have prod : X^(a+b)*(U*V)=A*B := by
    calc
      _ = (X^a*U)*(X^b*V) := by rw [pow_add]; ac_rfl
      _ = _ := by rw [su,sv]
  have size : (U*V).support.card≤K := by rwa [←prod,card_support_shift] at cap
  have buv : Binary (U*V) := by
    intro i
    have h := bits (a+b+i)
    rwa [←prod,coeff_X_pow_mul',if_pos (by omega),show a+b+i-(a+b)=i by omega] at h
  have mu : U.Monic := (suffix_degree_monic A ma a A.natTrailingDegree_le_natDegree).2
  have mv : V.Monic := (suffix_degree_monic B mb b B.natTrailingDegree_le_natDegree).2
  have hu : Nonneg U := fun i => (coeff_down A a i).symm ▸ ha _
  have hv : Nonneg V := fun i => (coeff_down B b i).symm ▸ hb _
  have u0 : U.coeff 0≠0 := by
    simpa only [U,a,coeff_down,Nat.zero_add] using coeff_natTrailingDegree_ne_zero.mpr ma.ne_zero
  have v0 : V.coeff 0≠0 := by
    simpa only [V,b,coeff_down,Nat.zero_add] using coeff_natTrailingDegree_ne_zero.mpr mb.ne_zero
  have bit := buv 0
  rw [mul_coeff_zero] at bit
  have swap : Binary (V*U) := by rwa [mul_comm]
  have units := one_pair (hu 0) (hv 0) (coeff_bound U V mv hu hv buv 0)
    (coeff_bound V U mu hv hu swap 0) (bit.resolve_left (mul_ne_zero u0 v0))
  have bu : Binary U := by
    by_contra bad
    by_cases bv : Binary V
    · exact bad (binary_cofactor U V mv bv hu hv buv)
    exact closed U V ⟨mu,mv,hu,hv,buv,units.1,units.2⟩ size bad bv
  exact ⟨shifted_binary su bu,shifted_binary sv (binary_cofactor V U mu bu hv hu swap)⟩

end Green28R16
