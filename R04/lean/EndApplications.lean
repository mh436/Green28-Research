import ThinGeometry
import ThinTwo
import BandSparse

noncomputable section
open Polynomial Green28 Green28R03

namespace Green28R04

theorem sparse_end_bound (e : ℕ) (sparse : SparseFactorThrough (e+2)) : EndFactorBound e := by
  intro A B ma mb ha hb bf a0 b0 q z width band
  have sz := card_of_two_ends B q z band
  exact (sparse A B ma mb ha hb bf (by simp [mul_coeff_zero,a0,b0]) (Or.inr (by omega))).2

theorem unequal_width_two (V W : Poly) (v w g : ℕ)
    (sep : 0<g) (o₁ : v≤w+g) (o₂ : w≤v+g) (budget : min v w≤g+2)
    (dv : V.natDegree=v) (dw : W.natDegree=w) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (one : Fair V ∨ Fair W) :
    Fair (V+X^(v+g)*W) :=
  two_blocks_crossing_transfer V W v w g 2 width_two_oriented sep o₁ o₂ budget dv dw bv bw v0 w0 one

theorem band_sparse_two_blocks_either (V W : Poly) (k h : ℕ) (sep : h<k)
    (dv : V.natDegree=2*k-h) (dw : W.natDegree=2*k-h) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (one : Fair V ∨ Fair W)
    (front : Fair (cut V (· ≤ k))) (back : Fair (down W (k-h)))
    (sparse : SparseFactorThrough (2*h+3)) : Fair (V+X^(3*k-2*h)*W) := by
  rcases one with fv|fw
  · exact band_sparse_two_blocks V W k h sep dv dw bv bw v0 w0 fv front back sparse
  have mon (F : Poly) (bits : Binary F) (unit : F.coeff 0=1) : F.Monic := by
    have nz : F≠0 := by intro e; simp [e] at unit
    exact (bits _).resolve_left (by rw [coeff_natDegree]; exact leadingCoeff_ne_zero.mpr nz)
  let d := 2*k-h
  let g := k-h
  have good : 0<g := by dsimp [g]; omega
  have shift : 3*k-2*h=d+g := by dsimp [d,g]; omega
  have bits := (separated_data V W d d (d+g) (by omega) dv dw bv bw v0 w0).1
  apply fair_of_reverse_any _ (shift.symm ▸ bits)
  rw [shift,reverse_blocks_gap V W d d g good dv dw (mon W bw w0).ne_zero,← shift]
  apply band_sparse_two_blocks W.reverse V.reverse k h sep
    ((degree_reflect_unit W _ le_rfl w0).trans dw) ((degree_reflect_unit V _ le_rfl v0).trans dv)
    ((bit_reflect W _).2 bw) ((bit_reflect V _).2 bv)
    (by simpa only [coeff_zero_reverse] using mon W bw w0)
    (by simpa only [coeff_zero_reverse] using mon V bv v0) ((Green28R02.fairness_reversal W bw w0).2 fw)
  · apply fair_from_reflected (cut W.reverse (· ≤ k)) k (cut_bin _ _ ((bit_reflect W _).2 bw))
    · simpa only [coeff_cut,if_pos (Nat.zero_le _),coeff_zero_reverse] using mon W bw w0
    · exact prefix_deg _ _
    · rwa [reflect_prefix_reverse W k (by omega),show W.natDegree-k=k-h by omega]
  · have rd : V.reverse.natDegree=V.natDegree := degree_reflect_unit V _ le_rfl v0
    have inv : V.reverse.reverse=V := by ext i; simp only [coeff_reverse,rd,revAt_invol]
    have id := reflect_prefix_reverse V.reverse k (by omega)
    rw [inv,rd,show V.natDegree-k=k-h by omega] at id
    rw [← id]
    exact (fair_fixed_reflect_iff _ k (cut_bin V _ bv) (by simp [v0]) (prefix_deg V k)).2 front
  · exact sparse

end Green28R04
