import GapResult23
import DoubleRead23

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R23

theorem product_at_pair {P V : ℤ[X]} (p v : ℕ) (p0 : ∀i≤p+v,0≤P.coeff i)
    (v0 : ∀i≤p+v,0≤V.coeff i) : P.coeff p * V.coeff v≤(P*V).coeff (p+v) := by
  rw [coeff_mul]
  let f (q:ℕ×ℕ):=P.coeff q.1*V.coeff q.2
  have mem : (p,v)∈Finset.antidiagonal (p+v):=mem_antidiagonal.mpr rfl
  change f (p,v)≤∑q∈Finset.antidiagonal (p+v),f q
  apply single_le_sum (f:=f) _ mem
  rintro ⟨i,j⟩ h
  have e:=mem_antidiagonal.mp h
  exact mul_nonneg (p0 _ (by omega)) (v0 _ (by omega))

theorem sum_gap {A B : Poly} {t a p₀ p₁ p₂ : ℕ} (S : Single A B t) (ts : t<A.natDegree-t)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=4)
    (u₀ : p₀∈units A) (u₁ : p₁∈units A) (u₂ : p₂∈units A) (pos₁ : 0<p₁) (pos₂ : 0<p₂)
    (low : p₁+p₂<3*a) : A.natDegree-t-t≠p₀+p₁+p₂ := by
  intro contact
  let P:=unitMask A
  let Z:=P-1
  let w:=p₁+p₂
  have gap:=short_quartic_gap S ts au ap least deg
  have ends:=S.ends
  have small : w<t:=by dsimp [w];omega
  have early : w<3*a:=low
  obtain ⟨_,_,pal⟩:=short_quartic_shape S ts au ap least deg
  have reflected:=mirror_unit S pal u₀
  rw [show A.natDegree-p₀=2*t+w by dsimp [w];omega] at reflected
  have zero:=opposite_unit_hole S (by omega : 0<2*t+w) reflected
  have hi:=factor_integral S.ma S.mb S.bits t
  obtain ⟨tr,sec⟩:=quartic_trace_and_second S.ma S.mb S.ha S.hb S.bits S.sole ((rational_min_degree hi).trans deg)
  obtain ⟨D,H⟩:=side_exists (k:=0) S deg
  let M:=P^3*D
  have m0 : M.coeff 0=1:=part_zero H.p0 H.d0 3
  have mn (i) (ip : i≤w) : 0≤M.coeff i:=by
    have h:=S.hb i
    rw [(H.low _ (by omega)).1] at h
    exact_mod_cast h
  have zn (p) : 0≤Z.coeff p:=mask_tail_nonnegative S p
  have zn' (p) (pu : p∈units A) (pp : 0<p) : Z.coeff p=1:=by
    simp [Z,P,unitMask_coeff,mem_units.mp pu,coeff_sub,coeff_one,show p≠0 by omega,show 0≠p by omega]
  have sq (i) : 0≤(Z^2).coeff i:=by rw [pow_two];exact convolution_nonnegative (fun j _=>zn j) (fun j _=>zn j)
  have p12:=product_at_pair (P:=Z) (V:=Z) p₁ p₂ (fun i _=>zn i) (fun i _=>zn i)
  rw [zn' p₁ u₁ pos₁,zn' p₂ u₂ pos₂,one_mul,←pow_two] at p12
  change 1≤(Z^2).coeff w at p12
  have plus:=product_at_pair (P:=Z^2) (V:=M) w 0 (fun i _=>sq i) (fun i l=>mn i (by omega))
  rw [add_zero,m0,mul_one] at plus
  have f:=low_norm_word (P:=P) (D:=D) H.top (by omega) sec small
  have pol : P^4*D=M+Z*M:=by dsimp [M,Z];ring
  rw [pol,coeff_add] at f
  have cap:=(bit_bounds (H.bits w)).2
  change (word _ P D 0 t).coeff w≤1 at cap
  have zmax : (Z*M).coeff w≤1:=by have :=mn w le_rfl;omega
  obtain ⟨K,form,k0⟩:=first_mask_factor S.a0 au ap least
  have shape : Z=X^a*K:=by dsimp [Z,P];rw [form];ring
  have cube:=(tail_powers shape k0 m0 3).2 w early
  have inv:=(inverse_band (D:=D) form (by omega : w<4*a)).2
  change (P*D).coeff w=M.coeff w-2*(Z*M).coeff w+3*(Z^2*M).coeff w-4*(Z^3*M).coeff w at inv
  have positive : 0<(P*D).coeff w:=by linarith only [mn w le_rfl,zmax,inv,cube,p12,plus]
  have rep:=quartic_square_read S deg H.actual (2*t+w)
    (by simp [shifted,show ¬3*t≤2*t+w by omega])
  rw [shift_at,zero] at rep
  have eq:=rep_unique hi (by omega : 2<(minpoly ℤ (A.coeff t)).natDegree) rep (rep_zero _ _)
  exact (ne_of_gt positive) eq

end Green28R23
