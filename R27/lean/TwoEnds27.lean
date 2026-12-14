import SingleSupport27

noncomputable section
open Polynomial Finset Green28 Green28R02 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
namespace Green28R27

/-- The least fractional exponent consumes exactly one unit of combined deficit. -/
theorem first_deficit {A B : Poly} (H : Normalized A B) (ne : (fracs A).Nonempty) :
    ∃ t, t∈fracs A ∧ t∈fracs B ∧ A.coeff t+B.coeff t=1 ∧
      (∀ i∈fracs A,t≤i) ∧ (∀ i∈fracs B,t≤i) := by
  classical
  let S:=fracs A∪fracs B
  have non : S.Nonempty:=ne.mono subset_union_left
  let t:=S.min' non
  have atT : t∈fracs A ∨ t∈fracs B:=mem_union.mp (min'_mem S non)
  have lo (i) (hi : i∈fracs A) : t≤i:=min'_le _ _ (mem_union_left _ hi)
  have low (i) (hi : i∈fracs B) : t≤i:=min'_le _ _ (mem_union_right _ hi)
  have live : (A*B).coeff t=1:=by
    apply (H.bits t).resolve_left
    rcases atT with u|u
    · simpa only [Nat.add_zero] using nonzero_sum A B H.ha H.hb (mem_fracs.mp u).1 (H.b0 ▸ one_ne_zero)
    have nn : A.coeff 0≠0:=H.a0 ▸ one_ne_zero
    have z:=nonzero_sum A B H.ha H.hb nn (mem_fracs.mp u).1
    rw [Nat.zero_add] at z
    exact z
  have tp : t≠0:=by
    intro z
    rcases atT with u|u
    · exact (mem_fracs.mp u).2 (z ▸ H.a0)
    exact (mem_fracs.mp u).2 (z ▸ H.b0)
  have cover : ∀ i j, i+j=t → A.coeff i≠0 → B.coeff j≠0 → i=t ∨ i=0:=by
    intro i j eq ai bj
    by_contra! mid
    have ia : A.coeff i=1:=by
      by_contra f
      have :=lo i (mem_fracs.mpr ⟨ai,f⟩)
      omega
    have jb : B.coeff j=1:=by
      by_contra f
      have :=low j (mem_fracs.mpr ⟨bj,f⟩)
      omega
    rcases atT with u|u
    · have :=unit_pair_unique A B H.ha H.hb H.bits i j t 0 ia jb (mem_fracs.mp u).1
        (H.b0 ▸ one_ne_zero) (by omega)
      omega
    have :=unit_pair_unique A B H.ha H.hb H.bits i j 0 t ia jb (H.a0 ▸ one_ne_zero)
      (mem_fracs.mp u).1 (by omega)
    omega
  have e:=coeff_two_cells A B t t 0 0 t (by omega) (by omega) tp cover
  rw [live,H.b0,H.a0,mul_one,one_mul] at e
  refine ⟨t,?_,?_,e.symm,lo,low⟩
  · rcases atT with h|h
    · exact h
    obtain ⟨n,o⟩:=mem_fracs.mp h
    exact mem_fracs.mpr ⟨by intro a;apply o;linarith,by intro a;apply n;linarith⟩
  rcases atT with h|h
  · obtain ⟨n,o⟩:=mem_fracs.mp h
    exact mem_fracs.mpr ⟨by intro b;apply o;linarith,by intro b;apply n;linarith⟩
  exact h

private theorem flip_high {A : Poly} {t : Nat} (atT : t∈fracs A.reverse)
    (first : ∀ i∈fracs A.reverse,t≤i) :
    ∃ i∈fracs A, A.reverse.coeff t=A.coeff i ∧ ∀ j∈fracs A,j≤i := by
  rw [fracs_reverse,mem_map] at atT
  obtain ⟨i,hi,eq⟩:=atT
  refine ⟨i,hi,by rw [coeff_reverse,←eq,revAt_invol],?_⟩
  intro j hj
  have lim (k) (hk : k∈fracs A) :=le_natDegree_of_ne_zero (mem_fracs.mp hk).1
  have e:=first (revAt A.natDegree j) (by rw [fracs_reverse];exact mem_map.mpr ⟨j,hj,rfl⟩)
  rw [revAt_le (lim _ hi)] at eq
  rw [revAt_le (lim _ hj)] at e
  have :=lim _ hi
  have :=lim _ hj
  omega

theorem last_deficit {A B : Poly} (H : Normalized A B) (ne : (fracs A).Nonempty) :
    ∃ i∈fracs A, ∃ j∈fracs B, A.coeff i+B.coeff j=1 ∧
      (∀ k∈fracs A,k≤i) ∧ (∀ k∈fracs B,k≤j) := by
  have rv : Normalized A.reverse B.reverse :=
    ⟨monic_reflect_unit A _ le_rfl H.a0,monic_reflect_unit B _ le_rfl H.b0,
     (fun n=>(coeff_reverse A n).symm ▸ H.ha _),(fun n=>(coeff_reverse B n).symm ▸ H.hb _),
     by rw [←reverse_mul_of_domain];exact (bit_reflect _ _).2 H.bits,
     by simpa only [coeff_zero_reverse] using H.ma,by simpa only [coeff_zero_reverse] using H.mb⟩
  obtain ⟨t,ta,tb,e,la,lb⟩:=first_deficit rv (by
    rw [fracs_reverse]
    obtain ⟨i,hi⟩:=ne
    exact ⟨_,mem_map.mpr ⟨i,hi,rfl⟩⟩)
  obtain ⟨i,hi,ea,ua⟩:=flip_high ta la
  obtain ⟨j,hj,eb,ub⟩:=flip_high tb lb
  rw [ea,eb] at e
  exact ⟨i,hi,j,hj,e,ua,ub⟩

end Green28R27
