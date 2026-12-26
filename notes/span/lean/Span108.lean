import Gap108
noncomputable section
open Polynomial Finset G103.Poly G104 G105
namespace G108
variable {U V G L R W : ZP} {a : ℝ} {B : RP} {s t : ℕ}

def Wide (D S p q g : ℕ) : Prop :=
  0<p ∧ p<q ∧ 2*q≤3*p ∧ D=p+q+S ∧
  (∃ k, 0<k ∧ 2*q+k≤5*p ∧ g+4*q+2*k+3≤D) ∧
  g+4*q+5≤D ∧ D+g+7≤2*S

theorem alternative (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3)
    (hs : First s V) (ht : First t (reflect U.natDegree V)) :
    Wide U.natDegree (V.natDegree-s) (min s t) (max s t) (GCDMonoid.gcd U V).natDegree ∨
    Nonempty (G103.Algebra.ArrayProof a U.support.card V.support.card ℕ) := by
  let F := mask (act a U V*B).support
  have eq : act a U V*B=liftR F := as_int c.bin
  have root := ratio c deg
  obtain ⟨L,T,E,dt,el,et,ef,⟨d⟩⟩ := G107.factorBridge c
    (indep c.integral (c.degree deg)) root (mask_bits _) eq
  by_cases pal : reflect L.natDegree L=L
  · right
    have nf : F≠0 := by
      intro z
      have y := congrArg (fun P : RP => P.coeff 0) eq
      simp only [z,liftR,Polynomial.map_zero,coeff_mul_zero,c.b,c.a0,coeff_zero] at y
      norm_num at y
    exact G107.reduced_rows c ⟨c.pos,root⟩ (mask_bits _) nf eq el et dt.le
      (G106.four_or_more c deg) (G107.reduced ef dt.le pal)
  left
  obtain ⟨i,hw⟩ := G105.existsFirst d.h.raw.hv d.h.raw.v d.h.raw.nv
  have dd := d.width hw
  have de := gapTop c.hv c.nv c.dv.le ht
  have h : i=t := by omega
  subst i
  obtain ⟨neq,k,hk,lim,low⟩ := align d hs hw
  have large := gap el c.u low pal
  have prop := (G106Audit.marker c deg hs ht).2.1
  have s0 := hs.pos
  have t0 := ht.pos
  exact ⟨by omega,by omega,prop,by omega,⟨k,hk,lim,by omega⟩,by omega,by omega⟩

theorem span (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3)
    (hs : First s V) (ht : First t (reflect U.natDegree V))
    (slope : 4*V.support.card≤3*U.support.card) :
    Wide U.natDegree (V.natDegree-s) (min s t) (max s t) (GCDMonoid.gcd U V).natDegree := by
  rcases alternative c deg hs ht with z|h
  · exact z
  obtain ⟨arr⟩ := h
  exact False.elim (G103.Algebra.high_slope ⟨c.pos,ratio c deg⟩ arr (positive_card c.nv) slope)
end G108
#print G108.Wide
#check G108.span
#print axioms G108.span
