import EndpointUnits

noncomputable section
open Finset Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
namespace Green28R18

/-- Each initial unit cofactor column before the first positive unit row has a single partner. -/
theorem early_unit_column {A B : Poly} {t a s : ℕ} (P : Single A B t)
    (least : ∀ i∈units A, i≠0 → a≤i) (small : s<a) (unit : B.coeff s=1) :
    B.coeff (t+s)=1-A.coeff t := by
  classical
  let S:=fiber (units A) (fracs B) (t+s)
  have eq:=P.equation (mem_support_iff.mpr (show B.coeff s≠0 by rw [unit];exact one_ne_zero))
  rw [unit,mul_one] at eq
  change (∑ j∈S,B.coeff j)+A.coeff t=1 at eq
  have only (j) (hj : j∈S) : j=t+s := by
    obtain ⟨fj,p,hp,e⟩:=mem_fiber.mp hj
    have lo:=P.first_weight.2.2 _ fj
    by_cases pz : p=0
    · omega
    · have ge:=least _ hp pz;omega
  have ne : S.Nonempty := by
    by_contra empty;rw [not_nonempty_iff_eq_empty.mp empty,sum_empty,zero_add] at eq
    exact P.fraction.2 eq
  obtain ⟨x,hx⟩:=ne
  have one : S={t+s} := by
    ext j;rw [mem_singleton]
    exact ⟨only j,fun e=>by rwa [e,←only x hx]⟩
  rw [one,sum_singleton] at eq
  linarith only [eq]

/-- In the initial band an occupied fractional coefficient is exactly a translated unit. -/
theorem initial_band {A B : Poly} {t a s : ℕ} (P : Single A B t)
    (least : ∀ i∈units A, i≠0 → a≤i) (sa : s<a) (st : s<t) :
    (t+s∈fracs B ↔ B.coeff s=1) ∧ (t+s∈fracs B → B.coeff (t+s)=1-A.coeff t) := by
  have backward := early_unit_column P least sa
  have forward (fj : t+s∈fracs B) : B.coeff s=1 := by
    have nz:=(mem_fracs.mp fj).1
    have eq:=coeff_two_cells A B (t+s) 0 (t+s) t s (by omega) rfl (by have :=P.ends;omega) (by
      intro i j sum ai bj
      by_cases i0 : i=0
      · exact Or.inl i0
      by_cases it : i=t
      · exact Or.inr it
      have ui:=P.away it ai
      have il:=least i (mem_units.mpr ui) i0
      have ju : B.coeff j=1 := by
        by_contra nope
        have lo:=P.first_weight.2.2 j (mem_fracs.mpr ⟨bj,nope⟩)
        omega
      have same:=unit_pair_unique A B P.ha P.hb P.bits i j 0 (t+s) ui ju (P.a0 ▸ one_ne_zero) nz (by omega)
      omega)
    have live:=nonzero_sum A B P.ha P.hb (i:=0) (j:=t+s) (P.a0 ▸ one_ne_zero) nz
    rw [Nat.zero_add] at live
    rw [(P.bits _).resolve_left live,P.a0,one_mul] at eq
    by_contra nu
    have z : B.coeff s=0 := by
      by_contra ns
      have lo:=P.first_weight.2.2 s (mem_fracs.mpr ⟨ns,nu⟩)
      omega
    rw [z,mul_zero,add_zero] at eq
    exact (mem_fracs.mp fj).2 eq.symm
  refine ⟨⟨forward,?_⟩,fun fj=>backward (forward fj)⟩
  intro unit
  apply mem_fracs.mpr
  rw [backward unit]
  exact ⟨(sub_pos.mpr P.below).ne',by have :=P.positive;linarith⟩

theorem nonfirst_after {A B : Poly} {t a j : ℕ} (P : Single A B t)
    (least : ∀ i∈units A, i≠0 → a≤i) (at' : a≤t) (fj : j∈fracs B)
    (other : B.coeff j≠1-A.coeff t) : t+a≤j := by
  have jt:=P.first_weight.2.2 j fj
  by_contra! early
  let s:=j-t
  have sum : t+s=j:=by dsimp [s];omega
  have sa : s<a:=by dsimp [s];omega
  have st : s<t:=by omega
  exact other (sum ▸ (initial_band P least sa st).2 (sum.symm ▸ fj))

/-- All non-endpoint fractional values, including any third value, lie in the shorter band. -/
theorem two_sided_band {A B : Poly} {t a b j : ℕ} (P : Single A B t)
    (low : ∀ i∈units A, i≠0 → a≤i)
    (high : ∀ i∈units A.reverse, i≠0 → b≤i)
    (at' : a≤t) (bd : b≤A.natDegree-t) (fj : j∈fracs B)
    (other : B.coeff j≠1-A.coeff t) :
    t+a≤j ∧ j+(A.natDegree-t)+b≤B.natDegree := by
  have jr : j≤B.natDegree:=le_natDegree_of_ne_zero (mem_fracs.mp fj).1
  have tj:=P.ends.2.le
  have rev : (revAt B.natDegree) j∈fracs B.reverse := by rw [fracs_reverse];exact mem_map.mpr ⟨j,fj,rfl⟩
  have coeff : A.reverse.coeff (A.natDegree-t)=A.coeff t := by
    rw [coeff_reverse,revAt_le (by omega),show A.natDegree-(A.natDegree-t)=t by omega]
  have diff : B.reverse.coeff ((revAt B.natDegree) j)≠1-A.reverse.coeff (A.natDegree-t) := by
    rwa [coeff,coeff_reverse,revAt_invol]
  have up:=nonfirst_after P.reflected high bd rev diff
  rw [revAt_le jr] at up
  exact ⟨nonfirst_after P low at' fj other,by omega⟩

theorem degree_span {A B : Poly} {t a b : ℕ} (P : Single A B t)
    (low : ∀ i∈units A, i≠0 → a≤i) (high : ∀ i∈units A.reverse, i≠0 → b≤i)
    (at' : a≤t) (bd : b≤A.natDegree-t) :
    A.natDegree+a+b≤B.natDegree := by
  obtain ⟨j,hj,e⟩:=P.compensating
  have ne : B.coeff j≠1-A.coeff t := by
    rw [e];intro half;apply fractional_irrational P (1/2);norm_num;linarith only [half]
  have both:=two_sided_band P low high at' bd hj ne
  have :=P.ends
  omega
end Green28R18
