import Compression
import BandFrame

noncomputable section
open Polynomial Finset Green28 Green28R03

namespace Green28R04

/-- Occupied exponents are contained in finitely many translates of one interval. -/
def InRows (F : Poly) (g m w : ℕ) : Prop :=
  ∀ n, F.coeff n≠0 → ∃ i≤m, ∃ r≤w, n=g*i+r

def rowsOf (F : Poly) (g m w : ℕ) : Columns :=
  ∑ i ∈ range (m+1), monomial i (cut (down F (g*i)) (· ≤ w))

private theorem row_coeff (F : Poly) (g m w i : ℕ) :
    (rowsOf F g m w).coeff i=if i≤m then cut (down F (g*i)) (· ≤ w) else 0 := by
  classical
  simp [rowsOf,finset_sum_coeff,coeff_monomial,Finset.sum_ite_eq',Nat.lt_succ_iff]

theorem rows_width (F : Poly) (g m w : ℕ) : RowWidth (rowsOf F g m w) w := by
  intro i
  rw [row_coeff]
  split
  · exact prefix_deg _ _
  · simp

theorem rows_degree (F : Poly) (g m w : ℕ) : (rowsOf F g m w).natDegree≤m := by
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro i hi
  rw [row_coeff,if_neg (by omega)]

theorem pack_rows (F : Poly) (g m w : ℕ) (sep : w<g) (occ : InRows F g m w) :
    packColumns g (rowsOf F g m w)=F := by
  ext n
  let i := n/g
  let r := n%g
  have inside : r<g := Nat.mod_lt _ (by omega)
  have split : g*i+r=n := by simpa only [i,r,Nat.add_comm] using Nat.mod_add_div n g
  rw [← split,pack_coeff _ w g i r (rows_width F g m w) sep inside,row_coeff]
  by_cases bounds : i≤m ∧ r≤w
  · simp [bounds.1,bounds.2,Nat.add_comm]
  · have z : F.coeff (g*i+r)=0 := by
      by_contra nz
      obtain ⟨j,jm,s,sw,eq⟩ := occ _ nz
      have same : i=j := by
        rcases lt_trichotomy i j with lt|eq'|gt
        · have b := Nat.mul_le_mul_left g (Nat.succ_le_of_lt lt)
          rw [Nat.mul_succ] at b
          omega
        · exact eq'
        · have b := Nat.mul_le_mul_left g (Nat.succ_le_of_lt gt)
          rw [Nat.mul_succ] at b
          omega
      subst j
      omega
    rw [z]
    by_cases im : i≤m
    · simp [im,show ¬r≤w by omega]
    · simp [im]

theorem grid_finite (A B : Poly) (g t m l a b K : ℕ)
    (ra : InRows A g m a) (rb : InRows B g l b) (sep : a+b<g)
    (target : a+b<t) (bound : t*(m+l)+(a+b)≤K) (base : Green28R02.FairThrough K)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B) (bf : Binary (A*B)) :
    Binary A ∧ Binary B := by
  have aa := pack_rows A g m a (by omega) ra
  have bb := pack_rows B g l b (by omega) rb
  have h := compressed_factorization (rowsOf A g m a) (rowsOf B g l b) a b m l g t K
    (rows_width A g m a) (rows_width B g l b) (rows_degree A g m a) (rows_degree B g l b) sep target bound base
  simpa only [aa,bb] using h (aa.symm ▸ ma) (bb.symm ▸ mb) (aa.symm ▸ ha) (bb.symm ▸ hb)
    (by simpa only [aa,bb] using bf)

/-- An actual middle term in the shorter factor, together with a crossing long
middle endpoint, is enough for a finite-degree reduction uniform in the gap. -/
theorem central_finite {A B : Poly} {g h p s q : ℕ} (c : BandFrame A B g h p)
    (shape : BandGeometry A B g h p s q) (u z : ℕ) (up : u≤h)
    (small : p+q≤h) (small' : p+z≤h)
    (bj : B.coeff (g+u)≠0) (ai : A.coeff (g+p+z)≠0)
    (base : Green28R02.FairThrough (12*h+5)) : Binary A ∧ Binary B := by
  by_cases near : g≤2*h
  · exact base _ c.bf (by have := c.df; omega) A B c.ma c.mb c.ha c.hb rfl
  have ra : InRows A g 3 (h+p) := by
    intro n nz
    have loc := shape.aBand n nz
    have inc := c.incl n (g+u) nz bj
    have nd := le_natDegree_of_ne_zero nz
    have dega := c.da
    have sq := shape.sq
    rcases loc with low|mid|high
    · exact ⟨0,by decide,n,by omega,by simp⟩
    · rcases inc with l|r
      · exact ⟨1,by decide,n-g,by omega,by simp; omega⟩
      · exact ⟨2,by decide,n-2*g,by omega,by omega⟩
    · exact ⟨3,by decide,n-3*g,by omega,by omega⟩
  have rb : InRows B g 2 (h-p) := by
    intro n nz
    have loc := shape.bBand n nz
    have inc := c.incl (g+p+z) n ai nz
    have nd := le_natDegree_of_ne_zero nz
    have degb := c.db
    rcases loc with low|high
    · exact ⟨0,by decide,n,by omega,by simp⟩
    · rcases inc with l|r
      · exact ⟨1,by decide,n-g,by omega,by simp; omega⟩
      · exact ⟨2,by decide,n-2*g,by omega,by omega⟩
  exact grid_finite A B g (2*h+1) 3 2 (h+p) (h-p) (12*h+5) ra rb (by omega) (by omega)
    (by omega) base c.ma c.mb c.ha c.hb c.bf

end Green28R04
