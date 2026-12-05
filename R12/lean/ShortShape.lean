import FifthCentral
import ShortCheck

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R09

namespace Green28R12

open private ends_positive reverse_member from BandPacking
open private position_slot from CentralGeometry

/-- The marked central index is the only interior exponent of the short factor.
All three coefficients are one. -/
theorem fifth_central_trinomial {A B : Poly} {g p j : Nat}
    (c : BandFrame A B g 5 p) (cross : BandCrossing A B g 5) (hg : 6≤g)
    (pos : 0<B.coeff j) (low : actualWidth A (2*g+5)<j)
    (high : actualWidth A.reverse (2*g+5)<B.natDegree-j) :
    (p=1 ∨ p=3) ∧ B=1+X^j+X^B.natDegree := by
  obtain ⟨s,q,f⟩ := c.bands cross
  obtain ⟨sr,r,v⟩ := c.reflected.bands (c.reflected_crossing cross)
  rw [geometry_width f (by omega)] at low
  rw [geometry_width v (by omega)] at high
  have nz := ne_of_gt pos
  have jb := le_natDegree_of_ne_zero nz
  have db := c.db
  have front := f.bBand j nz
  have back := v.bBand _ (reverse_member B nz)
  let u := j-g
  have idx : j=g+u := by dsimp [u]; omega
  have qu : q≤u := by omega
  have room : u+p+r≤5 := by omega
  have mid : B.coeff (g+u)≠0 := idx ▸ nz
  let t := fifthTable c f v hg qu room mid
  let norm : Normalized A B := ⟨c.ma,c.mb,c.ha,c.hb,c.bf,c.a0,c.b0⟩
  let m := t.model norm
  have real : Realises m (initial p q r u) := geometry_realises c f v hg qu room mid
  have pq := ends_positive c f (by decide)
  have pr := ends_positive c.reflected v (by decide)
  obtain ⟨tr,ok⟩ := certified_all p q r u qu room pq pr
  have uniq := check_sound tr _ m real ok
  obtain ⟨p13,only⟩ := short_root p q r u qu room pq pr m real uniq
  have bj := ((binary_of_single_sums norm (t.single_sums norm uniq)).2 j).resolve_left nz
  have covered (n : Nat) (bn : B.coeff n≠0) : n=0 ∨ n=j ∨ n=B.natDegree := by
    obtain ⟨k,sk,ek⟩ := t.coverB n bn
    have bk : m.b k := ⟨sk,ek.symm ▸ bn⟩
    have allowed := only k bk
    change k ∈ [0,11+u,22+(5-p)] at allowed
    simp only [List.mem_cons,List.not_mem_nil,or_false] at allowed
    change position g k=n at ek
    rcases allowed with rfl|rfl|rfl
    · exact Or.inl (by simpa [position] using ek.symm)
    · have val := position_slot g 1 u (by omega)
      change position g (11+u)=_ at val
      rw [val,Nat.mul_one] at ek
      omega
    · have val := position_slot g 2 (5-p) (by omega)
      change position g (22+(5-p))=_ at val
      rw [val] at ek
      omega
  refine ⟨p13,?_⟩
  have j0 : j≠0 := by omega
  have b0 : B.natDegree≠0 := by omega
  have diff : j≠B.natDegree := by omega
  ext n
  by_cases z : n=0
  · subst n
    simp [c.b0,coeff_X_pow,Ne.symm j0,Ne.symm b0]
  by_cases edge : n=j
  · subst n
    simp [bj,coeff_one,coeff_X_pow,j0,diff]
  by_cases top : n=B.natDegree
  · subst n
    simp [c.bt,coeff_one,coeff_X_pow,b0,Ne.symm diff]
  have absent : B.coeff n=0 := by
    by_contra nz'
    rcases covered n nz' with h|h|h <;> contradiction
  simp [absent,coeff_one,coeff_X_pow,z,edge,top]

end Green28R12
