import SignedRead24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

def tailRead (A B : Poly) (i : ℤ) : ℝ:=∑p∈(units A).erase 0,atZ B (i-p)

theorem mass_row {A B : Poly} {r : ℕ} (S : Single A B r) (i : ℤ) :
    atZ (A*B) i=atZ B i+tailRead A B i+A.coeff r*atZ B (i-r) := by
  by_cases pos : 0≤i
  · have index:=Int.toNat_of_nonneg pos
    have cell (p:ℕ) : slot B p i.toNat=atZ B (i-p):=by
      by_cases fit : (p:ℤ)≤i
      · have ni:=Int.toNat_of_nonneg (show 0≤i-(p:ℤ) by omega)
        simp only [slot,atZ,if_pos (show p≤i.toNat by omega),if_pos (show (0:ℤ)≤i-p by omega)]
        congr 1;omega
      · simp [slot,atZ,show ¬p≤i.toNat by omega,show ¬(0:ℤ)≤i-p by omega]
    have e:=triangular_row S i.toNat
    simp only [cell] at e
    change B.coeff i.toNat=(A*B).coeff i.toNat-A.coeff r*atZ B (i-r)-tailRead A B i at e
    rw [←(atZ_nat B i.toNat),←(atZ_nat (A*B) i.toNat),index] at e
    linarith only [e]
  · have cell (p:ℕ) : atZ B (i-p)=0:=atZ_neg _ (by omega)
    simp [atZ_neg _ (show i<0 by omega),tailRead,cell]

theorem mass_bounds {A B : Poly} {r : ℕ} (S : Single A B r) (i : ℤ) :
    0≤tailRead A B i ∧ tailRead A B i+atZ B i+A.coeff r*atZ B (i-r)≤1 := by
  refine ⟨sum_nonneg (fun _ _=>zread_nonneg S.hb _),?_⟩
  have h:=mass_row S i
  rcases zread_binary S.bits i with z|o
  · linarith only [z,h]
  · linarith only [o,h]

theorem tail_slot {A B : Poly} {r p : ℕ} (S : Single A B r) (pu : p∈units A) (pp : p≠0) (i : ℤ) :
    atZ B (i-p)≤tailRead A B i :=
  single_le_sum (f:=fun q:ℕ=>atZ B (i-q)) (fun _ _=>zread_nonneg S.hb _) (mem_erase.mpr ⟨pp,pu⟩)

theorem tail_hit {A B : Poly} {r : ℕ} (S : Single A B r) {i : ℤ} (early : i<r) (hit : tailRead A B i=1) :
    ∃p∈units A,p≠0 ∧ atZ B (i-p)=1 := by
  by_contra! no
  have z : tailRead A B i=0:=sum_eq_zero (fun p hp=>(zread_low S (show i-(p:ℤ)<r by omega)).resolve_right
    (no p (mem_erase.mp hp).2 (mem_erase.mp hp).1))
  linarith only [z,hit]

theorem unit_sum_bound {A B : Poly} {r : ℕ} (S : Single A B r) (U : Finset ℕ)
    (sub : U⊆units A) (i : ℤ) : ∑p∈U,atZ B (i-p)≤atZ (A*B) i := by
  have le:=sum_le_sum_of_subset_of_nonneg (f:=fun p:ℕ=>atZ B (i-p)) sub (fun _ _ _=>zread_nonneg S.hb _)
  have row:=sum_erase_add (units A) (fun p:ℕ=>atZ B (i-p)) (mem_units.mpr S.a0)
  change tailRead A B i+atZ B (i-(0:ℕ))=_ at row
  simp only [Nat.cast_zero,sub_zero] at row
  have e:=mass_row S i
  have x:=mul_nonneg (S.ha r) (zread_nonneg S.hb (i-r))
  linarith only [le,row,e,x]

theorem unit_three {A B : Poly} {r p q z : ℕ} (S : Single A B r)
    (pa : p∈units A) (qa : q∈units A) (za : z∈units A) (pq : p≠q) (pz : p≠z) (qz : q≠z) (i : ℤ) :
    atZ B (i-p)+atZ B (i-q)+atZ B (i-z)≤atZ (A*B) i := by
  have h:=unit_sum_bound S {p,q,z} (by intro v hv;simp only [mem_insert,mem_singleton] at hv;rcases hv with rfl|rfl|rfl <;> assumption) i
  rw [sum_insert (by simp [pq,pz]),sum_insert (by simp [qz]),sum_singleton] at h
  linarith only [h]

theorem tail_as_polynomial {A B : Poly} {r : ℕ} (S : Single A B r) (i : ℤ) :
    atZ (asReal (unitMask A-1)*B) i=tailRead A B i := by
  have form : A*B=B+asReal (unitMask A-1)*B+C (A.coeff r)*(X^r*B):=by
    conv_lhs => rw [(mask_data S).2.2.2]
    simp [asReal];ring
  have e:=congrArg (fun P:Poly=>atZ P i) form
  simp only [atZ_add,atZ_scalar,atZ_shift] at e
  linarith only [e,mass_row S i]

theorem signed_bit_cap {P : Poly} (bits : Binary P) (i : ℤ) : atZ P i≤1 := by
  rcases zread_binary bits i with z|o <;> first | linarith only [z] | exact o.le

end Green28R24
