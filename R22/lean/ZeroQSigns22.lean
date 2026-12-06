import ZeroQGeometry22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21
namespace Green28R22

theorem Side.zero_q_agree {A B : Poly} {r v k} {m P D : ℤ[X]} (H : Side A B r v k m P D)
    (tr : m.coeff (k+3)= -1) (sec : m.coeff (k+2)=0) {j} (jr : j<4*r) (jv : j<4*v)
    (same : ∀i≤j,P.coeff i=P.reverse.coeff i) :
    (word m P.reverse D k v).coeff j-(word m P D k r).coeff j=
      shifted (firstPart P D k) v j-shifted (firstPart P D k) r j+
      (-m.coeff (k+1))*(shifted (thirdPart P D k) (3*v) j-shifted (thirdPart P D k) (3*r) j):=by
  have eq:=H.zero_q_delta tr sec jr jv (fun i hi=>same i hi.le)
  simpa only [same j le_rfl,sub_self,mul_zero,zero_add] using eq

theorem Side.zero_q_before {A B : Poly} {r v k} {m P D : ℤ[X]} (H : Side A B r v k m P D)
    (tr : m.coeff (k+3)= -1) (sec : m.coeff (k+2)=0) {j} (jr : j<3*r) (jv : j<3*v)
    (same : ∀i≤j,P.coeff i=P.reverse.coeff i) :
    (word m P.reverse D k v).coeff j-(word m P D k r).coeff j=
      shifted (firstPart P D k) v j-shifted (firstPart P D k) r j:=by
  have z:=H.zero_q_agree tr sec (by omega) (by omega) same
  simp only [shifted,if_neg (not_le_of_gt jr),if_neg (not_le_of_gt jv),sub_self,mul_zero,add_zero] at z ⊢
  exact z

theorem shift_at {U : ℤ[X]} (r i : ℕ) : shifted U r (r+i)=U.coeff i:=by simp [shifted]

theorem Side.live_entry {A B : Poly} {r v k} {m P D : ℤ[X]} (H : Side A B r v k m P D)
    (j : ℕ) (nz : B.coeff j≠0) : (word m P D k r).coeff (r+j)=1:=by
  have z:=H.real_coeff (r+j)
  rw [H.real_factor.live (mem_support_iff.mpr nz)] at z;exact_mod_cast z.symm

theorem Side.live_integer_shift {A B : Poly} {r v k} {m P D : ℤ[X]} (H : Side A B r v k m P D)
    (tr : m.coeff (k+3)= -1) {j} (lo : j<3*r) (nz : shifted (firstPart P D k) r j≠0) :
    (word m P D k r).coeff j=1 := by
  by_cases fit : r≤j
  · rw [shifted,if_pos fit] at nz
    have hit:=H.live_entry _ (H.read_nonzero tr _ (by omega) nz)
    rwa [show r+(j-r)=j by omega] at hit
  · simp [shifted,fit] at nz

theorem shifted_nonneg_if {U : ℤ[X]} {v j : ℕ} (h : v≤j → 0≤U.coeff (j-v)) :
    0≤shifted U v j := by
  by_cases fit : v≤j
  · simpa only [shifted,if_pos fit] using h fit
  · simp [shifted,fit]

theorem Side.upper_from_previous {A B : Poly} {t s k} {m P D : ℤ[X]} (H : Side A B t s k m P D)
    (tr : m.coeff (k+3)= -1) (sec : m.coeff (k+2)=0) {i} (lt : i<3*t)
    (pos : ∀j<i,0≤(firstPart P D k).coeff j) : (firstPart P D k).coeff i≤1 := by
  have gt:=H.real_factor.ends.1
  have others : 0≤∑p∈(units A).erase 0,shifted (firstPart P D k) p i:=by
    apply sum_nonneg;intro p hp
    have nz:=(mem_erase.mp hp).1
    exact shifted_nonneg_if (fun _=>pos _ (by omega))
  have mid : 0≤shifted (firstPart P D k) t i:=shifted_nonneg_if (fun _=>pos _ (by omega))
  have b:=bit_bounds (H.bits i)
  linarith only [b.2,others,mid,H.zero_q_ordinary tr sec lt]

theorem Side.front_bits {A B : Poly} {t s k} {m P D : ℤ[X]} (H : Side A B t s k m P D)
    (ts : t<s) (tr : m.coeff (k+3)= -1) (sec : m.coeff (k+2)=0)
    (same : ∀i≤3*t,P.coeff i=P.reverse.coeff i) :
    ∀i<2*t,IsBit ((firstPart P D k).coeff i) := by
  let M:=firstPart P D k
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro it
    have all (j) (ji : j<i) : 0≤M.coeff j:=(bit_bounds (ih _ ji (ji.trans it))).1
    have upper:=H.upper_from_previous tr sec (by omega) all
    have prev : 0≤shifted M s (t+i):=shifted_nonneg_if (fun _=>all _ (by omega))
    have delta:=H.zero_q_before tr sec (j:=t+i) (by omega) (by omega) (fun z l=>same z (by omega))
    rw [shift_at] at delta
    by_cases neg : M.coeff i<0
    · have filled:=H.live_entry i (H.read_nonzero tr i it (ne_of_lt neg))
      have flip:=bit_bounds (H.flip (t+i))
      change (word m P.reverse D k s).coeff (t+i)-(word m P D k t).coeff (t+i)=shifted M s (t+i)-M.coeff i at delta
      omega
    · change M.coeff i≤1 at upper
      change M.coeff i=0 ∨ M.coeff i=1
      omega

theorem Side.back_upper {A B : Poly} {s t k} {m R D : ℤ[X]} (H : Side A B s t k m R D)
    (ts : t<s) (tr : m.coeff (k+3)= -1) (sec : m.coeff (k+2)=0)
    (same : ∀i≤3*t,R.coeff i=R.reverse.coeff i) :
    ∀i<2*t,(firstPart R D k).coeff i≤1:=by
  let L:=firstPart R D k
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro it
    have prev : shifted L s (t+i)≤1:=by
      by_cases fit : s≤t+i
      · rw [shifted,if_pos fit];exact ih _ (by omega) (by omega)
      · simp [shifted,fit]
    have delta:=H.zero_q_before tr sec (j:=t+i) (by omega) (by omega) (fun z l=>same z (by omega))
    rw [shift_at] at delta
    change _-_=L.coeff i-shifted L s (t+i) at delta
    have gb:=bit_bounds (H.flip (t+i))
    have fb:=bit_bounds (H.bits (t+i))
    by_cases zero : shifted L s (t+i)=0
    · change L.coeff i≤1;omega
    · have f:=H.live_integer_shift tr (by omega : t+i<3*s) zero
      change L.coeff i≤1;omega

end Green28R22
