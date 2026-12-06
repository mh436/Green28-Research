import UnitShift23

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R16 Green28R17 Green28R21 Green28R22
namespace Green28R23

/-- Any unit in the first doubled unit band copies the actual fractional value. -/
theorem first_band_contact {A B : Poly} {t a p : ℕ} (S : Single A B t)
    (least : ∀i∈units A,i≠0 → a≤i)
    (pu : p∈units A) (pp : 0<p) (band : p<2*a) : B.coeff (p+t)=A.coeff t := by
  have pa:=mem_units.mp pu
  have bp:=opposite_unit_hole S pp pa
  have bt:=(mem_fracs.mp S.first_weight.1).1
  have row:=coeff_two_cells A B (p+t) p t 0 (p+t) rfl (by omega) (by omega) (by
    intro i j ij ai bj
    by_cases it : i=t
    · have z : j=p:=by omega
      exact (bj (z ▸ bp)).elim
    have unit:=S.away it ai
    by_cases iz : i=0
    · exact Or.inr iz
    by_cases ip : i=p
    · exact Or.inl ip
    have jbit : B.coeff j=0 ∨ B.coeff j=1:=by
      by_cases greater : p<i
      · exact low_bit S (by omega)
      · have la:=least i (mem_units.mpr unit) iz
        have zero : B.coeff (p-i)=0:=by
          by_contra nz
          have e:=unit_pair_unique A B S.ha S.hb S.bits p 0 i (p-i) pa S.b0 ai nz (by omega)
          exact ip e
        rw [show j=t+(p-i) by omega]
        exact before_next_unit S least (by omega) zero
    have one:=jbit.resolve_left bj
    have e:=unit_pair_unique A B S.ha S.hb S.bits i j p t unit one (pa ▸ one_ne_zero) bt (by omega)
    exact (ip e.symm).elim)
  have fill:=(S.bits (p+t)).resolve_left (nonzero_sum A B S.ha S.hb (pa ▸ one_ne_zero) bt)
  rw [fill,pa,S.a0,one_mul,one_mul,S.first_weight.2.1] at row
  linarith only [row]

theorem reciprocal_contact_hole {A B : Poly} {t a p : ℕ} (S : Single A B t)
    (pal : unitMask A=(unitMask A).reverse) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (pu : p∈units A) (pp : p≠0) (diff : p≠a) :
    B.coeff (p+t)=0 := by
  classical
  by_contra nz
  let d:=A.natDegree
  let I:=fiber (units A) B.support (d+t)
  have belongs (q) (uq : q∈units A) (live : B.coeff (q+t)≠0) : q+t∈I:=by
    have fit : q≤d:=le_natDegree_of_ne_zero (mem_units.mp uq ▸ one_ne_zero)
    exact mem_fiber.mpr ⟨mem_support_iff.mpr live,d-q,mem_units.mpr (mirror_unit S pal uq),by omega⟩
  have it : t∈I:=by simpa using belongs 0 (mem_units.mpr S.a0) (by simpa using (mem_fracs.mp S.first_weight.1).1)
  have ba:=(S.least_unit_contact au ap least).2
  have ia:=belongs a au (ba ▸ S.fraction.1)
  have ip:=belongs p pu nz
  have sub : ({t,a+t,p+t}:Finset ℕ)⊆I:=by
    intro i hi
    simp only [mem_insert,mem_singleton] at hi
    rcases hi with e|e|e <;> subst i <;> assumption
  have bound:=sum_le_sum_of_subset_of_nonneg sub (fun i _ _=>S.hb i)
  rw [sum_insert (by simp;omega : t∉({a+t,p+t}:Finset ℕ)),
    sum_insert (by simp;omega : a+t∉({p+t}:Finset ℕ)),sum_singleton,S.first_weight.2.1,ba] at bound
  have row:=S.read_class (d+t)
  rw [if_pos (by omega)] at row
  change (A*B).coeff (d+t)= (∑i∈I,B.coeff i)+_ at row
  have cap : (A*B).coeff (d+t)≤1:=by
    rcases S.bits (d+t) with z|o
    · rw [z];norm_num
    · exact o.le
  have non:=mul_nonneg (S.ha t) (S.hb (d+t-t))
  have pos:=lt_of_le_of_ne (S.hb (p+t)) (Ne.symm nz)
  linarith only [bound,row,cap,non,pos]

theorem no_unit_between {A B : Poly} {t a p : ℕ} (S : Single A B t)
    (pal : unitMask A=(unitMask A).reverse) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (low : a<p) (upper : p<2*a) :
    p∉units A := by
  intro pu
  have hit:=first_band_contact S least pu (by omega) upper
  have z:=reciprocal_contact_hole S pal au ap least pu (by omega) (by omega)
  exact S.fraction.1 (hit.symm.trans z)

end Green28R23
