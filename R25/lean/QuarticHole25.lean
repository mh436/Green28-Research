import QuarticBand24
import GapResult23

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R25

/-- A reflected unit at s+a contradicts the actual and norm-reflected rows at t+s+a. -/
theorem quartic_hole_row {A B:Poly} {t s a:ℕ} {m P D:ℤ[X]} (H:Side A B t s 0 m P D)
    (ts:t<s) (at':a<t) (ap:a≠0) (au:a∈units A) (least:∀i∈units A,i≠0 → a≤i)
    (narrow:s+a<2*t) (pal:P=P.reverse) (tr:m.coeff 3= -1) (sec:m.coeff 2=1) :
    A.coeff (s+a)≠1 :=by
  intro occupied
  let S:=H.real_factor
  have gone:B.coeff (s+a)=0:=by
    by_contra nz
    have collision:=unit_pair_unique A B S.ha S.hb S.bits (s+a) 0 0 (s+a)
      occupied S.b0 (S.a0 ▸ one_ne_zero) nz (by omega)
    omega
  have vanish:=H.jet_zero tr narrow gone
  have once:=H.first_two tr (t+a) (by omega)
  have copy:= (S.least_unit_contact au ap least).2
  change B.coeff (t+a)=((P^3*D).coeff (t+a):ℝ)+(1-A.coeff t)*(shifted (P^2*D) t (t+a):ℝ) at once
  rw [shift_at,H.first_square at' au ap least tr sec,show t+a=a+t by omega,copy,Int.cast_neg,Int.cast_one] at once
  have mass:(P^3*D).coeff (t+a)=1:=by
    exact_mod_cast (show ((P^3*D).coeff (t+a):ℝ)=1 by rw [Nat.add_comm t a];linarith only [once])
  let N:=t+s+a
  have live:=nonzero_sum A B S.ha S.hb (occupied ▸ one_ne_zero) (mem_fracs.mp S.first_weight.1).1
  have filled:(word m P D 0 t).coeff N=1:=by
    have f:=(S.bits N).resolve_left (by simpa only [N,show s+a+t=t+s+a by omega] using live)
    exact_mod_cast (H.real_coeff N).symm.trans f
  have row:=corrected_row (D:=D) H.top tr sec pal (show N<4*t by dsimp [N];omega) (show N<3*s by dsimp [N];omega)
  have sh (U:ℤ[X]) (v:ℕ) (fit:v≤N):shifted U v N=U.coeff (N-v):=by simp [shifted,fit]
  have remain:0≤shifted (P^2*D) (2*s) N:=by
    apply shifted_nonneg_if
    intro fit
    have lt:N-2*s<a:=by dsimp [N];omega
    have pref:=equal_prefix_powers H.p0 H.d0 (P:=P) (t:=N-2*s)
      (by rw [H.mask];exact mask_prefix_one S.a0 least lt)
    have nn:=S.hb (N-2*s)
    rw [(H.low _ (lt.trans at')).1] at nn
    have p3:0≤(P^3*D).coeff (N-2*s):=by exact_mod_cast nn
    rw [pref _ 3 le_rfl] at p3
    rwa [pref _ 2 le_rfl]
  simp only [corrected,coeff_add,coeff_sub,shift_coeff,filled,sh _ s (by dsimp [N];omega),
    sh _ t (by dsimp [N];omega),show N-s=t+a by dsimp [N];omega,
    show N-t=s+a by dsimp [N];omega,vanish,mass,
    show shifted (P*D) (3*t) N=0 by simp [shifted,show ¬3*t≤N by dsimp [N];omega],mul_zero,add_zero] at row
  have flip:=(bit_bounds (H.flip N)).2
  omega

/-- The short side of any normalized degree-four algebraic case has a hole at t-a. -/
theorem short_quartic_hole {A B:Poly} {t a:ℕ} (S:Single A B t)
    (orient:t<A.natDegree-t) (au:a∈units A) (ap:a≠0) (least:∀i∈units A,i≠0 → a≤i)
    (deg:(minpoly ℤ (A.coeff t)).natDegree=4) : (unitMask A).coeff (t-a)=0 :=by
  obtain ⟨_,_,pal⟩:=short_quartic_shape S orient au ap least deg
  have small:=short_quartic_gap S orient au ap least deg
  have ends:=S.ends
  obtain ⟨tr,sec⟩:=quartic_trace_and_second S.ma S.mb S.ha S.hb S.bits S.sole
    ((rational_min_degree (factor_integral S.ma S.mb S.bits t)).trans deg)
  obtain ⟨D,H⟩:=side_exists (k:=0) S deg
  have impossible:=quartic_hole_row H orient (by omega : a<t) ap au least small pal (by omega) sec
  rw [unitMask_coeff,if_neg]
  intro occupied
  have back:=mirror_unit S pal (mem_units.mpr occupied)
  rw [show A.natDegree-(t-a)=A.natDegree-t+a by omega] at back
  exact impossible back

end Green28R25
