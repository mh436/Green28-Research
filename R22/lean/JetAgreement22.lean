import QuarticJet22

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R17 Green28R21
namespace Green28R22

theorem Side.shift_jet_live {A B : Poly} {t s} {m P D : ℤ[X]} (H : Side A B t s 0 m P D)
    (tr : m.coeff 3= -1) {j} (jt : j<3*t) (live : shifted (jet P D t) t j≠0) :
    (word m P D 0 t).coeff j=1 ∧ P.coeff j=0:=by
  by_cases fit : t≤j
  · rw [shifted,if_pos fit] at live
    have nz : B.coeff (j-t)≠0:=fun z=>live (H.jet_zero tr (by omega) z)
    have hit:=H.live_entry _ nz
    have hole:=occupied_unit_zero H.real_factor nz
    rw [show t+(j-t)=j by omega] at hit hole
    exact ⟨hit,H.mask ▸ hole⟩
  · simp [shifted,fit] at live

theorem Side.jet_agreement {A B : Poly} {t s} {m P D : ℤ[X]} (H : Side A B t s 0 m P D)
    (sep : 2*t≤s) (tr : m.coeff 3= -1) (sec : m.coeff 2=1) :
    ∀j<3*t,P.coeff j=P.reverse.coeff j ∧ 0≤(residual m P D t s).coeff j := by
  let I:=residual m P D t s
  let U:=jet P D t
  have masks : bitZ P:=H.mask ▸ unitMask_bits A
  have both (j : ℕ) : j<3*t → P.coeff j=P.reverse.coeff j ∧
        0≤shifted U t j ∧ 0≤I.coeff j := by
    induction j using Nat.strong_induction_on with
    | h j ih =>
      intro lt
      have prev (i) (ij : i<j) : P.coeff i=P.reverse.coeff i:=(ih i ij (ij.trans lt)).1
      have signed (l) (lq : t+l<j) : 0≤U.coeff l:=by simpa only [shift_at] using (ih _ lq (lq.trans lt)).2.1
      have row:=residual_row (P:=P) (t:=t) H.top tr sec (j:=j) (by omega) (by omega : j<2*s) H.p0 H.r0 H.d0
        (fun _ i le=>prev i (by omega))
      have gap:=power_gap P P.reverse D j 4 H.p0 H.r0 H.d0 prev
      rw [show shifted (P*D) (3*t) j=0 by simp [shifted,not_le_of_gt lt],mul_zero,add_zero] at row
      have delta : I.coeff j=shifted U t j-4*(P.reverse.coeff j-P.coeff j):=by
        change I.coeff j=shifted U t j-((P.reverse^4*D).coeff j-(P^4*D).coeff j) at row
        norm_num at gap
        linarith only [gap,row]
      have cap : shifted U t j≤1:=by
        by_cases fit : t≤j
        · rw [shifted,if_pos fit]
          let l:=j-t
          have pr:=jet_product (P:=P) (t:=t) (D:=D) H.top tr sec (j:=l) (by dsimp [l];omega)
          change (P*U).coeff l=(word m P D 0 t).coeff l at pr
          have mr:=mask_mul_row H.real_factor.a0 U l
          rw [←H.mask] at mr
          have others : 0≤∑p∈(units A).erase 0,shifted U p l:=by
            apply sum_nonneg;intro p hp
            have :=(mem_erase.mp hp).1
            exact shifted_nonneg_if (fun _=>signed _ (by dsimp [l] at *;omega))
          have f:=(bit_bounds (H.bits l)).2
          change U.coeff l≤1
          linarith only [pr,mr,others,f]
        · simp [shifted,fit]
      have bounds:=H.residual_range (j:=j) (by omega)
      change (-1≤I.coeff j ∧ I.coeff j≤2) ∧ ((word m P D 0 t).coeff j=1 → 0≤I.coeff j) at bounds
      have hole (p : P.coeff j=1) : shifted U t j=0:=by
        by_contra nz
        have :=(H.shift_jet_live tr lt nz).2
        omega
      have same : P.coeff j=P.reverse.coeff j:=by
        rcases masks j with p|p <;> rcases reverse_bitZ masks j with r|r <;> rw [p,r] at delta ⊢
        all_goals first | rfl | have x:=hole p;omega | omega
      rw [same,sub_self,mul_zero,sub_zero] at delta
      have non : 0≤I.coeff j:=by
        by_cases z : shifted U t j=0
        · rw [delta,z]
        · exact bounds.2 (H.shift_jet_live tr lt z).1
      exact ⟨same,delta ▸ non,non⟩
  exact fun j l=>⟨(both j l).1,(both j l).2.2⟩

end Green28R22
