import Overlap109
import Slope109
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108
namespace G109
variable {a : ℝ} {U V : ZP} {B : RP} {s t : ℕ}

def Size (m k D p q : ℕ) : Prop :=
  289*k≤217*m ∨ D+1<2*k+max m (2*p) ∨ 4*q+5<2*k+max m (2*p)

/-- Trichotomy prior to any count restriction. The first case retains
    the degree of the gcd. The third supplies an actual second mask. -/
theorem fork (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3)
    (hs : First s V) (ht : First t (reflect U.natDegree V)) :
    Wide U.natDegree (V.natDegree-s) (min s t) (max s t) (GCDMonoid.gcd U V).natDegree ∨
    6*max s t≤U.natDegree ∨
    (Packed U V (min s t) ∧ 217*U.support.card<289*V.support.card ∧
     ∃ W, Nonempty (Bridge U V U W) ∧ First t W ∧ Disjoint V.support W.support) := by
  by_cases big : 6*max s t≤U.natDegree
  · exact Or.inr (Or.inl big)
  let F := mask (act a U V*B).support
  have eq : act a U V * B=liftR F := as_int c.bin
  have root := ratio c deg
  obtain ⟨L,T,E,dt,el,et,ef,⟨d⟩⟩ := G107.factorBridge c
    (indep c.integral (c.degree deg)) root (mask_bits _) eq
  obtain ⟨i,hw⟩ := G105.existsFirst d.h.raw.hv d.h.raw.v d.h.raw.nv
  have dd := d.width hw
  have de := gapTop c.hv c.nv c.dv.le ht
  have h : i=t := by omega
  subst i
  by_cases pal : reflect L.natDegree L=L
  · have low : 217*U.support.card<289*V.support.card := by
      by_contra! large
      have nf : F≠0 := by
        intro z
        have y := congrArg (fun P : RP => P.coeff 0) eq
        simp only [z,liftR,Polynomial.map_zero,coeff_mul_zero,c.b,c.a0,coeff_zero] at y
        norm_num at y
      exact more ⟨c.pos,root⟩ (positive_card c.nv) large
        (G107.reduced_rows c ⟨c.pos,root⟩ (mask_bits _) nf eq el et dt.le
          (G106.four_or_more c deg) (G107.reduced ef dt.le pal))
    have same : GCDMonoid.gcd U V * reflect L.natDegree L=U := by rw [pal,←el]
    rw [same] at d
    refine Or.inr (Or.inr ⟨packing d hs hw (lt_of_not_ge big),low,_,⟨d⟩,hw,?_⟩)
    apply Finset.disjoint_left.mpr
    intro n v w
    have := zone d hs hw v w
    omega
  left
  obtain ⟨neq,k,hk,lim,low⟩ := align d hs hw
  have large := G108.gap el c.u low pal
  have prop := (G106Audit.marker c deg hs ht).2.1
  have s0 := hs.pos
  have t0 := ht.pos
  exact ⟨by omega,by omega,prop,by omega,⟨k,hk,lim,by omega⟩,by omega,by omega⟩

theorem span (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3)
    (hs : First s V) (ht : First t (reflect U.natDegree V))
    (sufficient : Size U.support.card V.support.card U.natDegree (min s t) (max s t)
      ∨ ¬ Packed U V (min s t)) :
    Bounds U.natDegree (V.natDegree-s) (min s t) (max s t) := by
  obtain ⟨ne,rel,_⟩ := G106Audit.marker c deg hs ht
  have e := gapTop c.hv c.nv c.dv.le ht
  have s0 := hs.pos
  have t0 := ht.pos
  have goal : 4*max s t+5≤U.natDegree := by
    rcases fork c deg hs ht with w|h|⟨h,l,_⟩
    · have := w.2.2.2.2.2.1
      omega
    · omega
    · have z := sufficient.resolve_right (not_not.mpr h)
      unfold Packed at h
      unfold Size at z
      omega
  exact ⟨by omega,by omega,rel,by omega,goal,by omega⟩
end G109
#print G109.Size
#check G109.fork
#print axioms G109.fork
#check G109.span
#print axioms G109.span
