import ProofBase

noncomputable section
open Polynomial Green28

namespace Green28R03

theorem degree_reflect_unit (F : Poly) (t : ℕ) (deg : F.natDegree ≤ t) (u : F.coeff 0=1) :
    (reflect t F).natDegree = t := by
  apply natDegree_eq_of_le_of_coeff_ne_zero
  · apply natDegree_le_iff_coeff_eq_zero.mpr
    intro n hn
    rw [coeff_reflect,revAt_eq_self_of_lt hn]
    exact coeff_eq_zero_of_natDegree_lt (by omega)
  · simp [u]

theorem monic_reflect_unit (F : Poly) (t : ℕ) (deg : F.natDegree ≤ t) (u : F.coeff 0=1) :
    (reflect t F).Monic := by
  show (reflect t F).coeff (reflect t F).natDegree = 1
  simp [degree_reflect_unit F t deg u,u]

theorem bit_reflect (F : Poly) (t : ℕ) : Binary (reflect t F) ↔ Binary F := by
  constructor
  · intro b n
    simpa only [coeff_reflect,revAt_invol] using b (revAt t n)
  · intro b n
    simpa only [coeff_reflect] using b (revAt t n)

/-- Reflecting a fair polynomial with possible initial zero coefficients still
    yields fairness when the displayed width exceeds its natural degree. -/
theorem fair_from_reflected (F : Poly) (t : ℕ) (bf : Binary F) (u : F.coeff 0=1)
    (deg : F.natDegree ≤ t) (hr : Fair (reflect t F)) : Fair F := by
  intro A B ma mb ha hb eq
  subst F
  rw [mul_coeff_zero] at u
  have ab := one_pair (ha 0) (hb 0) (coeff_bound _ _ mb ha hb bf 0)
    (coeff_bound _ _ ma hb ha (by rwa [mul_comm B A]) 0) u
  rw [ma.natDegree_mul mb] at deg
  have atp : A.natDegree ≤ t-B.natDegree := by omega
  have eq' : reflect (t-B.natDegree) A * reflect B.natDegree B = reflect t (A*B) := by
    rw [← reflect_mul A B atp le_rfl, Nat.sub_add_cancel (by omega : B.natDegree ≤ t)]
  have out := hr _ _ (monic_reflect_unit A _ atp ab.1) (monic_reflect_unit B _ le_rfl ab.2)
    (fun n => (coeff_reflect (t-B.natDegree) A n).symm ▸ ha _)
    (fun n => (coeff_reflect B.natDegree B n).symm ▸ hb _) eq'
  exact ⟨(bit_reflect _ _).1 out.1,(bit_reflect _ _).1 out.2⟩

theorem reflect_prefix_reverse (F : Poly) (k : ℕ) (le : k≤F.natDegree) :
    reflect k (cut F.reverse (· ≤ k)) = down F (F.natDegree-k) := by
  ext n
  by_cases nk : n≤k
  · have h1 : k-n≤k := by omega
    have h2 : k-n≤F.natDegree := by omega
    rw [coeff_reflect,revAt_le nk,coeff_cut,if_pos h1,coeff_reverse,revAt_le h2,coeff_down]
    congr 1
    omega
  · rw [coeff_reflect,revAt_eq_self_of_lt (by omega : k<n),coeff_cut,if_neg nk,coeff_down]
    exact (coeff_eq_zero_of_natDegree_lt (by omega)).symm

variable {A B : Poly} {h p : ℕ}

theorem Frame.reflected (c : Frame A B h p) : Frame A.reverse B.reverse h p := by
  have revA : A.reverse.natDegree=A.natDegree := degree_reflect_unit A _ le_rfl c.a0
  have revB : B.reverse.natDegree=B.natDegree := degree_reflect_unit B _ le_rfl c.b0
  have idprod := (reverse_mul_of_domain A B).symm
  refine ⟨monic_reflect_unit A _ le_rfl c.a0,monic_reflect_unit B _ le_rfl c.b0,
    (fun n => (coeff_reverse A n).symm ▸ c.ha _),(fun n => (coeff_reverse B n).symm ▸ c.hb _),
    ?_,?_,?_,revA.trans c.da,?_,?_⟩
  · rw [idprod]
    exact (bit_reflect _ _).2 c.bf
  · simpa only [coeff_zero_reverse] using c.ma
  · simpa only [coeff_zero_reverse] using c.mb
  · rw [revB]
    exact c.db
  · intro n nz
    rw [idprod] at nz
    have lim := (le_natDegree_of_ne_zero nz).trans (A*B).reverse_natDegree_le
    rw [coeff_reverse,revAt_le lim] at nz
    have gap := c.gap _ nz
    have df := c.df
    omega

theorem Frame.reflected_crossing (c : Frame A B h p) (cross : Crossing A B h) :
    Crossing A.reverse B.reverse h := by
  obtain ⟨i,ai,id,ib⟩ := cross
  have da := c.da
  have db := c.db
  have im := le_natDegree_of_ne_zero ai
  have revB : B.reverse.natDegree=B.natDegree := degree_reflect_unit B _ le_rfl c.b0
  refine ⟨A.natDegree-i,?_,by omega,by omega⟩
  rwa [coeff_reverse,revAt_le (by omega),show A.natDegree-(A.natDegree-i)=i by omega]

theorem Frame.reflected_prefix_fair (c : Frame A B h p) (hi : Fair (down (A*B) (4*h+1))) :
    Fair (cut (A.reverse*B.reverse) (· ≤ h+1)) := by
  rw [← reverse_mul_of_domain]
  have df := c.df
  apply fair_from_reflected (cut (A*B).reverse (· ≤ h+1)) (h+1)
    (cut_bin _ _ ((bit_reflect _ _).2 c.bf))
  · simpa only [coeff_cut,if_pos (Nat.zero_le _),coeff_zero_reverse] using c.ma.mul c.mb
  · exact prefix_deg _ _
  · rw [reflect_prefix_reverse (A*B) (h+1) (by omega),show (A*B).natDegree-(h+1)=4*h+1 by omega]
    exact hi

end Green28R03
