import FourthGapCompression
import RealEncoding
import Batteries.Tactic.OpenPrivate

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28ReviewR09
open scoped Classical

namespace Green28R10

-- These names refer to their existing proofs in the fixed published R04 module.
open private occupied_pack_coeff sliceRows slice_coeff self_slice row_product_witness
  TightSum sum_rows_unique ends_positive lower_corner_impossible actual_rows
  reverse_unit_invol reverse_member from BandPacking

private theorem fourth_row_faithful {P Q : Columns} {p q qr u : ℕ}
    (qu : q ≤ u) (room : u+p+qr ≤ 4) (pos : 0 < p+q ∧ 0 < p+qr)
    (corners : ¬((q=0 ∧ p+qr=4 ∧ u=0) ∨ (qr=0 ∧ p+q=4 ∧ u=q)))
    (sp : ∀ i r, (P.coeff i).coeff r ≠ 0 → TightA 4 p q qr u i r)
    (sq : ∀ i r, (Q.coeff i).coeff r ≠ 0 → TightB 4 p q qr i r)
    (t : ℕ) (stride : 4 ≤ t) :
    RowFaithful P t ∧ RowFaithful Q t ∧ RowFaithful (P*Q) t := by
  have inj := sum_rows_unique qu room (stride:=t) (by
    intro m i j top bottom
    obtain ⟨a,b,e,f,ab,ef,ae,bf⟩ := top
    obtain ⟨c,d,v,w,cd,vw,cv,dw⟩ := bottom
    have bound := band_adjacent_margin 4 p q qr u a b c d e f v w qu room ae bf cv dw (by omega)
    by_contra bad
    exact corners (bound.2 ⟨pos.1,pos.2,by omega⟩))
  have encA (a i : ℕ) (v : TightA 4 p q qr u a i) : TightSum 4 p q qr u a i :=
    ⟨a,0,i,0,by omega,by omega,v,Or.inl ⟨rfl,Nat.zero_le _⟩⟩
  have encB (b j : ℕ) (v : TightB 4 p q qr b j) : TightSum 4 p q qr u b j :=
    ⟨0,b,0,j,by omega,by omega,Or.inl ⟨rfl,Nat.zero_le _⟩,v⟩
  have encF (m r : ℕ) (nz : ((P*Q).coeff m).coeff r ≠ 0) : TightSum 4 p q qr u m r := by
    obtain ⟨a,b,i,j,ab,ij,ai,bj⟩ := row_product_witness _ _ nz
    exact ⟨a,b,i,j,ab,ij,sp _ _ ai,sq _ _ bj⟩
  exact ⟨fun a i b j ai bj => inj _ _ _ _ (encA _ _ (sp _ _ ai)) (encA _ _ (sp _ _ bj)),
    fun a i b j ai bj => inj _ _ _ _ (encB _ _ (sq _ _ ai)) (encB _ _ (sq _ _ bj)),
    fun a i b j ai bj => inj _ _ _ _ (encF _ _ ai) (encF _ _ bj)⟩

/-- A genuine central coefficient supplies a normalized degree-28 factorization.
    Both individual degrees, the product gap and coefficient tests survive repacking. -/
theorem fourth_gap_repack {A B : Poly} {g p s q sr qr u : ℕ}
    (c : BandFrame A B g 4 p)
    (f : BandGeometry A B g 4 p s q)
    (v : BandGeometry A.reverse B.reverse g 4 p sr qr)
    (hg : 5 ≤ g) (qu : q ≤ u) (room : p+u+qr ≤ 4) (middle : B.coeff (g+u) ≠ 0) :
    ∃ U V : Poly, Normalized U V ∧ U.natDegree=16+p ∧ V.natDegree=12-p ∧
      (∀ n, (U*V).coeff n ≠ 0 → n≤12 ∨ 16≤n) ∧
      (Binary U ↔ Binary A) ∧ (Binary V ↔ Binary B) := by
  have budget : u+p+qr ≤ 4 := by omega
  have db := c.db
  have pos := And.intro (ends_positive c f (by decide)) (ends_positive c.reflected v (by decide))
  have corners : ¬((q=0 ∧ p+qr=4 ∧ u=0) ∨ (qr=0 ∧ p+q=4 ∧ u=q)) := by
    rintro (⟨q0,edge,u0⟩|⟨r0,edge,_⟩)
    · exact lower_corner_impossible c f v (by omega) (by decide) q0 edge
        (by simpa [u0] using middle)
    · have ff : BandGeometry A.reverse.reverse B.reverse.reverse g 4 p s q := by
        rwa [reverse_unit_invol A c.a0,reverse_unit_invol B c.b0]
      have rev := reverse_member B middle
      rw [show B.natDegree-(g+u)=g by omega] at rev
      exact lower_corner_impossible c.reflected v ff (by omega) (by decide) r0 edge rev
  obtain ⟨ac,bc⟩ := actual_rows c f v (by omega) budget middle
  let M := TightA 4 p q qr u
  let N := TightB 4 p q qr
  let P := sliceRows A g 3 M
  let Q := sliceRows B g 2 N
  have sp (i r : ℕ) (nz : (P.coeff i).coeff r ≠ 0) : M i r := by
    by_contra bad
    simp [P,slice_coeff,bad] at nz
  have sq (i r : ℕ) (nz : (Q.coeff i).coeff r ≠ 0) : N i r := by
    by_contra bad
    simp [Q,slice_coeff,bad] at nz
  obtain ⟨pg,qg,fg⟩ := fourth_row_faithful qu budget pos corners sp sq g (by omega)
  obtain ⟨p4,q4,f4⟩ := fourth_row_faithful qu budget pos corners sp sq 4 le_rfl
  have ae : packColumns g P = A := self_slice A g 3 M (by
    intro n nz
    obtain ⟨i,r,h,e⟩ := ac n nz
    exact ⟨i,r,by rcases h with h|h|h|h <;> omega,h,e⟩) pg
  have be : packColumns g Q = B := self_slice B g 2 N (by
    intro n nz
    obtain ⟨i,r,h,e⟩ := bc n nz
    exact ⟨i,r,by rcases h with h|h|h <;> omega,h,e⟩) qg
  have atop : (P.coeff 3).coeff (4+p) = 1 := by
    have h : M 3 (4+p) := Or.inr (Or.inr (Or.inr ⟨rfl,by omega,le_rfl⟩))
    dsimp only [P]
    rw [slice_coeff,if_pos ⟨le_rfl,h⟩,show g*3+(4+p)=3*g+4+p by omega]
    exact c.atM
  have btop : (Q.coeff 2).coeff (4-p) = 1 := by
    have h : N 2 (4-p) := Or.inr (Or.inr ⟨rfl,by omega,by omega⟩)
    dsimp only [Q]
    rw [slice_coeff,if_pos ⟨le_rfl,h⟩,show g*2+(4-p)=B.natDegree by omega]
    exact c.bt
  have arow0 : (P.coeff 0).coeff 0 = 1 := by
    have h : M 0 0 := Or.inl ⟨rfl,Nat.zero_le _⟩
    simp [P,slice_coeff,h,c.a0]
  have brow0 : (Q.coeff 0).coeff 0 = 1 := by
    have h : N 0 0 := Or.inl ⟨rfl,Nat.zero_le _⟩
    simp [Q,slice_coeff,h,c.b0]
  have an := atop.trans_ne one_ne_zero
  have bn := btop.trans_ne one_ne_zero
  obtain ⟨du,dv⟩ := fourth_packed_degrees P Q p q qr u qu budget sp sq an bn p4 q4
  have pm : (packColumns 4 P).Monic := by
    change (packColumns 4 P).coeff (packColumns 4 P).natDegree = 1
    rw [du,show 16+p=4*3+(4+p) by omega,occupied_pack_coeff P p4 an,atop]
  have qm : (packColumns 4 Q).Monic := by
    change (packColumns 4 Q).coeff (packColumns 4 Q).natDegree = 1
    rw [dv,show 12-p=4*2+(4-p) by omega,occupied_pack_coeff Q q4 bn,btop]
  have mul (s : ℕ) : packColumns s (P*Q) = packColumns s P * packColumns s Q := by simp [packColumns]
  have changeStride (C : Columns) (cg : RowFaithful C g) (ct : RowFaithful C 4)
      (T : ℝ → Prop) (zero : T 0) :
      (∀ n, T ((packColumns g C).coeff n)) ↔ ∀ n, T ((packColumns 4 C).coeff n) :=
    (irregular_pack_property C g cg T zero).trans (irregular_pack_property C 4 ct T zero).symm
  have hab := (changeStride _ pg p4 (0≤·) le_rfl).1 (ae.symm ▸ c.ha)
  have hbb := (changeStride _ qg q4 (0≤·) le_rfl).1 (be.symm ▸ c.hb)
  have original : packColumns g (P*Q) = A*B := by rw [mul,ae,be]
  have bits := (changeStride _ fg f4 Bit (Or.inl rfl)).1 (original.symm ▸ c.bf)
  have gap := fourth_packed_gap (P*Q) g hg fg
    (fourth_product_offset P Q p q qr u qu budget sp sq) (original.symm ▸ c.gap)
  have a0 := (occupied_pack_coeff P p4 (arow0.trans_ne one_ne_zero)).trans arow0
  have b0 := (occupied_pack_coeff Q q4 (brow0.trans_ne one_ne_zero)).trans brow0
  refine ⟨packColumns 4 P,packColumns 4 Q,⟨pm,qm,hab,hbb,mul 4 ▸ bits,a0,b0⟩,
    du,dv,mul 4 ▸ gap,?_,?_⟩
  · exact ae ▸ (changeStride _ pg p4 Bit (Or.inl rfl)).symm
  · exact be ▸ (changeStride _ qg q4 Bit (Or.inl rfl)).symm

end Green28R10
