import Excess109
noncomputable section
open Polynomial Finset G103.Poly G103.Label G104 G105 G108
namespace G109

/-- A condition that can be tested solely on the first die. -/
structure Compatible (U V W : ZP) (s t : ℕ) : Prop where
  bits : Bits W
  first : First t W
  last : W.natDegree+s=U.natDegree
  size : W.support.card=V.support.card
  avoid : Disjoint W.support (U.support ∪ V.support)
  corr : W*reflect U.natDegree W=V*reflect U.natDegree V
  link : U*reflect U.natDegree W=V*reflect U.natDegree U

variable {a : ℝ} {U V W G L T : ZP} {B : RP} {s t : ℕ}
theorem link (el : U=G*L) (et : V=G*T) (u : U.coeff 0=1)
    (dt : T.natDegree≤L.natDegree) (pal : reflect L.natDegree L=L) :
    U*reflect U.natDegree (G*reflect L.natDegree T)=V*reflect U.natDegree U := by
  have nz := mul_ne_zero_iff.mp (show G*L≠0 by rw [←el];exact nz0 u)
  rw [el,et,natDegree_mul nz.1 nz.2,reflect_mul _ _ le_rfl (reflected_le dt),
    reflect_mul _ _ le_rfl le_rfl,twice,pal]
  ring

theorem compatible_unique (u : U.coeff 0=1) {X Y : ZP}
    (x : Compatible U V X s t) (y : Compatible U V Y s t) : X=Y := by
  have h := mul_left_cancel₀ (nz0 u) (x.link.trans y.link.symm)
  simpa only [twice] using congrArg (reflect U.natDegree) h

theorem value (h : Compatible U V W s t) (n : ℤ) :
    U.eval n ∣ V.eval n * (reflect U.natDegree U).eval n := by
  refine ⟨(reflect U.natDegree W).eval n,?_⟩
  rw [←eval_mul,←eval_mul,h.link]

/-- Everything on the right is necessary for a failure of the two span bounds.
    W is unique and the coefficient test uses the original nonnegative B. -/
theorem residual (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3)
    (hs : First s V) (ht : First t (reflect U.natDegree V))
    (bad : ¬ Bounds U.natDegree (V.natDegree-s) (min s t) (max s t)) :
    Packed U V (min s t) ∧ ¬Size U.support.card V.support.card U.natDegree (min s t) (max s t) ∧
    ((U.support.card:ℤ) ∣ 2*V.support.card * moment U) ∧
    ∃ W, Compatible U V W s t ∧ (Band U.support.card V.support.card →
       ∃ i, 3*(1+a^2)<2*((liftR W*B).coeff i)) := by
  have ban := fun h => bad (G109.span c deg hs ht h)
  refine ⟨by by_contra n; exact ban (.inr n),fun h => ban (.inl h),?_⟩
  let F := mask (act a U V*B).support
  have eq : act a U V*B=liftR F := as_int c.bin
  have root := ratio c deg
  obtain ⟨L,T,E,dt,el,et,ef,⟨d⟩⟩ := G107.factorBridge c
    (indep c.integral (c.degree deg)) root (mask_bits _) eq
  obtain ⟨i,hw⟩ := G105.existsFirst d.h.raw.hv d.h.raw.v d.h.raw.nv
  have dd := d.width hw
  have de := gapTop c.hv c.nv c.dv.le ht
  have h : i=t := by omega
  subst i
  obtain ⟨ne,rel,_⟩ := G106Audit.marker c deg hs ht
  have s0 := hs.pos
  have t0 := ht.pos
  have small : U.natDegree < 4*max s t+5 := by
    by_contra! h
    exact bad ⟨by omega,by omega,rel,by omega,h,by omega⟩
  have pal : reflect L.natDegree L=L := by
    by_contra n
    obtain ⟨_,k,hk,_,low⟩ := align d hs hw
    have large := G108.gap el c.u low n
    omega
  have same : GCDMonoid.gcd U V * reflect L.natDegree L=U := by rw [pal,←el]
  rw [same] at d
  refine ⟨centre el et c.hu c.hv pal,_,⟨d.h.raw.hv,hw,d.rev.width hs,d.size,?_,
    d.corr,link el et c.u dt.le pal⟩,?_⟩
  · apply Finset.disjoint_left.mpr
    intro i w z
    rcases mem_union.mp z with u|v
    · exact mem_support_iff.mp w (heavyOnly d.h.raw
        ((d.f.raw.hu i).resolve_left (mem_support_iff.mp u)))
    have := zone d hs hw v w
    omega
  have nf : F≠0 := by
    intro z
    have y := congrArg (fun P : RP => P.coeff 0) eq
    simp only [z,liftR,Polynomial.map_zero,coeff_mul_zero,c.b,c.a0,coeff_zero] at y
    norm_num at y
  exact excess c ⟨c.pos,root⟩ (mask_bits _) nf eq el et dt.le
    (G106.four_or_more c deg) (G107.reduced ef dt.le pal)
end G109
#print G109.Compatible
#check G109.residual
#print axioms G109.residual
