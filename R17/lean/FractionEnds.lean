import SingleMass

noncomputable section
open Polynomial Finset Green28 Green28R02 Green28R03 Green28R04 Green28R06 Green28R16
namespace Green28R17

theorem fracs_reverse (P : Poly) : fracs P.reverse=(fracs P).map (revAt P.natDegree) := by
  ext i
  rw [mem_fracs,coeff_reverse,mem_map]
  constructor
  · intro h;exact ⟨_,mem_fracs.mpr h,revAt_invol⟩
  · rintro ⟨j,hj,rfl⟩;rw [revAt_invol];exact mem_fracs.mp hj

namespace Single
variable {A B : Poly} {t : Nat} (H : Single A B t)
include H

theorem reflected : Single A.reverse B.reverse (A.natDegree-t) := by
  have rv : Normalized A.reverse B.reverse :=
    ⟨monic_reflect_unit A _ le_rfl H.a0,monic_reflect_unit B _ le_rfl H.b0,
     (fun n=>(coeff_reverse A n).symm ▸ H.ha _),(fun n=>(coeff_reverse B n).symm ▸ H.hb _),
     by rw [←reverse_mul_of_domain];exact (bit_reflect _ _).2 H.bits,
     by simpa only [coeff_zero_reverse] using H.ma,by simpa only [coeff_zero_reverse] using H.mb⟩
  exact ⟨rv,by rw [fracs_reverse,H.sole,map_singleton,revAt_le H.ends.2.le]⟩

theorem first_weight :
    t∈fracs B ∧ B.coeff t=1-A.coeff t ∧ ∀ j∈fracs B,t≤j := by
  have z : 0∈B.support := mem_support_iff.mpr (H.b0 ▸ one_ne_zero)
  have e:=H.equation z
  rw [Nat.add_zero,H.b0,mul_one] at e
  have non : (fiber (units A) (fracs B) t).Nonempty := by
    by_contra h;rw [Finset.not_nonempty_iff_eq_empty.mp h,sum_empty,zero_add] at e;exact H.fraction.2 e
  obtain ⟨a,ha⟩:=non
  obtain ⟨hj,b,_,eb⟩:=mem_fiber.mp ha
  let y:=(fracs B).min' ⟨a,hj⟩
  have hy : y∈fracs B := min'_mem _ _
  have low (j) (jm : j∈fracs B) : y≤j := min'_le _ _ jm
  have yl : y≤t := by have :=low a hj;omega
  have yf:=mem_fracs.mp hy
  have positive : 0<y := Nat.pos_of_ne_zero (fun h=>yf.2 (h ▸ H.b0))
  have eq:=coeff_two_cells A B y 0 y y 0 (by omega) (by omega) (by omega) (by
    intro p q s ap bq
    by_contra! no
    have ua:=H.away (a:=p) (by omega) ap
    have ub : B.coeff q=1 := by
      by_contra nf;have :=low q (mem_fracs.mpr ⟨bq,nf⟩);omega
    have hit:=unit_pair_unique A B H.ha H.hb H.bits p q 0 y ua ub
      (H.a0 ▸ one_ne_zero) yf.1 (by omega)
    omega)
  have nz:=nonzero_sum A B H.ha H.hb (i:=0) (j:=y) (H.a0 ▸ one_ne_zero) yf.1
  rw [Nat.zero_add] at nz
  have bit:=(H.bits y).resolve_left nz
  rw [bit,H.a0,H.b0,one_mul,mul_one] at eq
  have wt0:=lt_of_le_of_ne (H.hb y) yf.1.symm
  have wt1:=lt_of_le_of_ne (H.toNormalized.ub y) yf.2
  have mem : y∈fracs A := mem_fracs.mpr ⟨by linarith,by linarith⟩
  have same : y=t := by simpa [H.sole] using mem
  exact ⟨same ▸ hy,by rw [←same];linarith,fun _ h=>same ▸ low _ h⟩

theorem last_weight : ∃ y∈fracs B, B.coeff y=1-A.coeff t ∧ ∀ j∈fracs B,j≤y := by
  obtain ⟨h,w,least⟩:=H.reflected.first_weight
  rw [fracs_reverse,mem_map] at h
  obtain ⟨y,hy,ey⟩:=h
  have lim (j) (hj : j∈fracs B) : j≤B.natDegree := le_natDegree_of_ne_zero (mem_fracs.mp hj).1
  have au : (revAt A.natDegree) (A.natDegree-t)=t := by rw [revAt_le (by omega)];have :=H.ends;omega
  rw [coeff_reverse,coeff_reverse,au,←ey,revAt_invol] at w
  refine ⟨y,hy,w,?_⟩
  intro j hj
  have hj' : (revAt B.natDegree) j∈fracs B.reverse := by rw [fracs_reverse];exact mem_map.mpr ⟨_,hj,rfl⟩
  have le:=least _ hj'
  rw [revAt_le (lim y hy)] at ey
  rw [revAt_le (lim j hj)] at le
  have :=lim j hj;have :=lim y hy;omega

/-- The first positive unit row forces a zero at its own position and a copy of the fractional weight. -/
theorem least_unit_contact {a : Nat} (ha : a∈units A) (ap : a≠0)
    (least : ∀ i∈units A,i≠0 → a≤i) :
    B.coeff a=0 ∧ B.coeff (a+t)=A.coeff t := by
  obtain ⟨ht,w,first⟩:=H.first_weight
  have wt:=mem_fracs.mp ht
  have ua:=mem_units.mp ha
  have za : B.coeff a=0 := by
    by_contra nz
    have hit:=unit_pair_unique A B H.ha H.hb H.bits a 0 0 a ua H.b0 (H.a0 ▸ one_ne_zero) nz (by omega)
    omega
  have eq:=coeff_two_cells A B (a+t) a t 0 (a+t) rfl (by omega) ap (by
    intro i j sum ai bj
    by_cases at' : i=t
    · have ej : j=a := by omega
      exact (bj (ej ▸ za)).elim
    have iu:=H.away at' ai
    have jf : j∈fracs B := by
      apply mem_fracs.mpr
      refine ⟨bj,?_⟩;intro ju
      have q:=unit_pair_unique A B H.ha H.hb H.bits i j a t iu ju (ua ▸ one_ne_zero) wt.1 sum.symm
      have jt : j=t := by omega
      exact wt.2 (jt ▸ ju)
    have :=first j jf
    by_cases z : i=0
    · exact Or.inr z
    · have m := least i (mem_units.mpr iu) z
      exact Or.inl (by omega))
  have bit:=(H.bits (a+t)).resolve_left (nonzero_sum _ _ H.ha H.hb (ua ▸ one_ne_zero) wt.1)
  rw [bit,ua,H.a0,one_mul,one_mul,w] at eq
  have val : B.coeff (a+t)=A.coeff t := by linarith
  exact ⟨za,val⟩

theorem compensating : ∃ j∈fracs B,B.coeff j=A.coeff t := by
  classical
  let Q:=(units A).erase 0
  have top : A.natDegree∈Q := mem_erase.mpr ⟨by have :=H.ends;omega,mem_units.mpr H.ma.coeff_natDegree⟩
  let a:=Q.min' ⟨_,top⟩
  have ⟨ap,ha⟩:=mem_erase.mp (show a∈Q from min'_mem _ _)
  have e:=(H.least_unit_contact ha ap (fun i hi iz=>min'_le Q i (mem_erase.mpr ⟨iz,hi⟩))).2
  exact ⟨_,mem_fracs.mpr ⟨e ▸ H.fraction.1,e ▸ H.fraction.2⟩,e⟩
end Single
end Green28R17
