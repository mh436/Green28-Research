import LayerBase
import SmallFactor

noncomputable section
open Polynomial Green28 Green28R03

namespace Green28R04
variable {A B : Poly} {h p s q : ℕ}

/-- A genuine prefix suffices when it is the prescribed fair window, or when one
    of the two normalized pieces has degree at most two. -/
theorem layer_prefix_from_cut (c : LayerFrame A B h p) (q m : ℕ)
    (eq : cut (A*B) (· ≤ m) = cut A (· ≤ p) * cut B (· ≤ q))
    (input : Fair (cut (A*B) (· ≤ m)) ∨ p≤2 ∨ q≤2) : Binary (cut B (· ≤ q)) := by
  let U := cut A (·≤p)
  let E := cut B (·≤q)
  have bc : Binary (U*E) := eq ▸ cut_bin (A*B) (· ≤ m) c.bf
  obtain ⟨mU,mE⟩ := monic_prefix_factors _ _ _ _ c.ha c.hb c.a0 c.b0 c.ua c.ub bc
  have hU : Nonneg U := cut_nn A _ c.ha
  have hE : Nonneg E := cut_nn B _ c.hb
  have unit : (U*E).coeff 0=1 := by simp [U,E,mul_coeff_zero,c.a0,c.b0]
  rcases input with fair|short|short
  · exact (fair U E mU mE hU hE eq.symm).2
  · have bitU := small_factor_binary U E mU mE hU hE bc unit ((prefix_deg A p).trans short)
    exact binary_cofactor E U mU bitU hE hU (by rwa [mul_comm E U])
  · exact small_factor_binary E U mE mU hE hU (by rwa [mul_comm E U]) (by rwa [mul_comm E U])
      ((prefix_deg B q).trans short)

/-- When p=0 the only index at distance more than h from both ends is b/2.
    A positive middle coefficient rules out its competitor there. -/
theorem layer_zero_deficit (c : LayerFrame A B h 0) (hh : 2≤h) (g : LayerBands A B h 0 s q) :
    Binary B := by
  have db := c.db
  have da := c.da
  have sq := g.sq
  have pos := g.pos
  have noH : A.coeff h=0 := by
    by_contra nz
    have clash := unit_pair_unique A B c.ha c.hb c.bf (3*h+2+0) 0 h B.natDegree
      c.atM c.b0 nz (c.bt ▸ one_ne_zero) (by omega)
    omega
  intro j
  by_cases zero : B.coeff j=0
  · exact Or.inl zero
  by_cases low : j≤h+1
  · have midpoint (ej : j=h+1) : A.coeff j=0 := by
      by_contra nz
      have clash := unit_pair_unique A B c.ha c.hb c.bf 0 B.natDegree j j c.a0 c.bt nz zero (by omega)
      omega
    have value := coeff_single_pair A B 0 j (by
      intro u v eq au _
      have bands := g.aBand u au
      have ne : u≠h := fun e => au (e ▸ noH)
      by_contra bad
      have uj : u=j := by omega
      exact au (uj ▸ midpoint (by omega)))
    simpa only [value,c.a0,one_mul] using c.bf (0+j)
  · have value := coeff_single_pair A B (3*h+2+0) j (by
      intro u v eq au bv
      have bands := g.aBand u au
      have um := le_natDegree_of_ne_zero au
      have vb := le_natDegree_of_ne_zero bv
      omega)
    simpa only [value,c.atM,one_mul] using c.bf ((3*h+2+0)+j)

/-- The low part of B when p is large. In the single overlap with a penultimate
    coefficient, that positive coefficient forces the linear coefficient of A to vanish. -/
theorem layer_large_p (c : LayerFrame A B h p) (hh : 2≤h) (hp : h≤p) (hq : 0<q)
    (g : LayerBands A B h p s q) : ∀ j, j≤q → Bit (B.coeff j) := by
  have db := c.db
  have budget := g.budget
  by_cases doubleEdge : p=h ∧ q=1
  · obtain ⟨ph,qone⟩ := doubleEdge
    subst p
    subst q
    by_cases pen : B.coeff (h+1)=0
    · have eq : cut (A*B) (·≤h+1) = cut A (·≤h)*cut B (·≤1) := by
        apply cut_mul
        intro i j ai bj
        have ab := g.aBand i ai
        have bb := g.bBand j bj
        have ne : j≠h+1 := fun e => bj (e ▸ pen)
        constructor <;> intro stmt <;> omega
      have lower := layer_prefix_from_cut c 1 (h+1) eq (Or.inr (Or.inr (by omega)))
      intro j hj
      simpa only [coeff_cut,if_pos hj] using lower j
    · have a1 : A.coeff 1=0 := by
        by_contra nz
        have clash := unit_pair_unique A B c.ha c.hb c.bf 0 B.natDegree 1 (h+1) c.a0 c.bt nz pen
          (by omega)
        omega
      intro j hj
      have value := coeff_single_pair A B 0 j (by
        intro u v eq au _
        have ne : u≠1 := fun e => au (e ▸ a1)
        omega)
      simpa only [value,c.a0,one_mul] using c.bf (0+j)
  · have full : p+q=h+2 := by omega
    have eq : cut (A*B) (·≤B.natDegree-1) = cut A (·≤p)*cut B (·≤q) := by
      apply cut_mul
      intro i j ai bj
      have ab := g.aBand i ai
      have bb := g.bBand j bj
      constructor
      · intro sm
        omega
      · rintro ⟨ip,jq⟩
        have ia : i≠B.natDegree := by
          intro ie
          have clash := unit_pair_unique A B c.ha c.hb c.bf 0 B.natDegree i 0 c.a0 c.bt
            ai (c.b0 ▸ one_ne_zero) (by omega)
          omega
        have sumne : i+j≠B.natDegree := by
          intro e
          have clash := unit_pair_unique A B c.ha c.hb c.bf 0 B.natDegree i j c.a0 c.bt ai bj (by omega)
          omega
        omega
    have lower := layer_prefix_from_cut c q _ eq (Or.inr (Or.inr (by omega)))
    intro j hj
    simpa only [coeff_cut,if_pos hj] using lower j

/-- At the other corner the top product DG is pure. Only its companion DE is
    needed to recover E. The possibly affected degree-one entry is already full. -/
theorem layer_large_q (c : LayerFrame A B h p) (hh : 2≤h) (hp : 0<p) (ph : p<h) (hq : h≤q)
    (g : LayerBands A B h p s q) : Binary (cut B (·≤q)) := by
  let l := 3*h+2
  let u := h+q
  let D := down A l
  let G := down B u
  let E := cut B (·≤q)
  have db := c.db
  have da : A.natDegree=l+p := c.da
  have sq := g.sq
  have budget := g.budget
  have dData := suffix_degree_monic A c.ma l (by omega)
  have gData := suffix_degree_monic B c.mb u (by omega)
  have dD : D.natDegree=p := by change (down A l).natDegree=p; omega
  have exactTop : down (A*B) (l+u)=D*G := by
    apply down_rectangle
    intro i j ai bj
    have aBand := g.aBand i ai
    have bBand := g.bBand j bj
    have di := le_natDegree_of_ne_zero ai
    have dj := le_natDegree_of_ne_zero bj
    constructor <;> intro z <;> omega
  have dgBit : Binary (D*G) := by
    rw [← exactTop]
    exact fun n => (coeff_down _ _ n).symm ▸ c.bf _
  have hD : Nonneg D := fun i => (coeff_down A l i).symm ▸ c.ha _
  have hG : Nonneg G := fun i => (coeff_down B u i).symm ▸ c.hb _
  have hE : Nonneg E := cut_nn B _ c.hb
  have bD := small_factor_binary_any D G dData.2 gData.2 hD hG dgBit (by omega)
  have e0 : E.coeff 0=1 := by simp [E,c.b0]
  have bound (m : ℕ) : (D*E).coeff m≤1 := by
    rw [← show (cut A (l≤·) * cut B (·≤q)).coeff (l+m)=(D*E).coeff m from
      shifted_piece_coeff A B l q m]
    exact (clipped_coefficient_le A B _ _ c.ha c.hb _).trans (bound_of_bit (c.bf _))
  have bDE : Binary (D*E) := by
    intro m
    by_cases zero : m=0
    · simpa only [zero,mul_coeff_zero,e0,mul_one] using bD 0
    by_cases tiny : m≤h+2-(p+q)
    · have ep : p=1 := by omega
      have em : m=1 := by omega
      have d1 : D.coeff 1=1 := (dD.trans ep) ▸ dData.2.coeff_natDegree
      have lower := term_le_coeff D E hD hE 1 0
      rw [d1,e0,mul_one,Nat.add_zero] at lower
      exact Or.inr (em ▸ le_antisymm (bound 1) lower)
    by_cases far : p+q<m
    · have eDeg : E.natDegree≤q := prefix_deg B q
      have deg := natDegree_mul_le (p := D) (q := E)
      exact Or.inl (coeff_eq_zero_of_natDegree_lt (by omega))
    · have pair := retained_coefficient A B (l≤·) (·≤q) (l+m) (by
        intro i j eq ai bj
        have aBand := g.aBand i ai
        have bBand := g.bBand j bj
        have di := le_natDegree_of_ne_zero ai
        have dj := le_natDegree_of_ne_zero bj
        omega)
      have coeff : (A*B).coeff (l+m)=(D*E).coeff m :=
        pair.trans (shifted_piece_coeff A B l q m)
      rw [← coeff]
      exact c.bf _
  exact binary_cofactor E D dData.2 bD hE hD (by rwa [mul_comm E D])

end Green28R04
