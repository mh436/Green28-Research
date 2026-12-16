import Sizes37
import Pairs32

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17
open Green28R27 Green28R28 Green28R29 Green28R31
namespace Green28R37
open Green28R21 Green28R30 Green28R32 FiniteDimensional

theorem strict_mass {A : Poly} (bound : ∀ i, A.coeff i≤1) (many : 2≤(fracs A).card) :
    A.eval 1<(A.support.card:ℝ) := by
  obtain ⟨i,hi⟩ := card_pos.mp (show 0<(fracs A).card by omega)
  have q : (∑ j∈fracs A,A.coeff j)<∑ _j∈fracs A,(1:ℝ) :=
    sum_lt_sum (fun j _ => bound j) ⟨i,hi,lt_of_le_of_ne (bound i) (mem_fracs.mp hi).2⟩
  simp only [sum_const,nsmul_eq_mul,mul_one] at q
  rw [eval_weights,split_card,Nat.cast_add]
  exact add_lt_add_left q _

theorem tight_side {A : Poly} (bound : ∀ i, A.coeff i≤1) (many : 2≤(fracs A).card)
    {p t : ℕ} (hp : p∈fracs A) (ht : t∈fracs A)
    (low : ∀ i∈fracs A,p≤i) (high : ∀ i∈fracs A,i≤t)
    (mass : A.eval 1+1=(A.support.card:ℝ))
    (both : A.coeff p+A.coeff t=1) : fracs A={p,t} := by
  have ne : t≠p := by
    intro eq
    have sub : fracs A⊆{p} := by
      intro i hi
      exact mem_singleton.mpr (by have := low i hi;have := high i hi;omega)
    have := card_le_card sub
    rw [card_singleton] at this
    omega
  have mem := mem_erase.mpr (And.intro ne ht)
  let T := ((fracs A).erase p).erase t
  have c : (T.card:ℝ)+2=(fracs A).card := by
    have q := card_erase_add_one hp
    have r := card_erase_add_one mem
    exact_mod_cast (show T.card+2=(fracs A).card by dsimp [T];omega)
  rw [eval_weights,split_card,Nat.cast_add,←sum_erase_add _ A.coeff hp,
      ←sum_erase_add _ A.coeff mem] at mass
  change (units A).card+((∑ i∈T,A.coeff i)+A.coeff t+A.coeff p)+1=_ at mass
  ext i
  constructor
  · intro hi
    by_contra hn
    rw [mem_insert,mem_singleton] at hn
    have sub : i∈T := mem_erase.mpr ⟨fun e=>hn (Or.inr e),mem_erase.mpr ⟨fun e=>hn (Or.inl e),hi⟩⟩
    have q : (∑ j∈T,A.coeff j)<∑ _j∈T,(1:ℝ) :=
      sum_lt_sum (fun j _=>bound j) ⟨i,sub,lt_of_le_of_ne (bound i) (mem_fracs.mp hi).2⟩
    simp only [sum_const,nsmul_eq_mul,mul_one] at q
    linarith
  rw [mem_insert,mem_singleton]
  rintro (rfl|rfl) <;> assumption

/-- The two endpoint costs cannot both be tight at equal integral deficits. -/
theorem no_balanced {A B : Poly} (H : Normalized A B)
    (a : 2≤(fracs A).card) (b : 2≤(fracs B).card)
    (m : A.eval 1+1=(A.support.card:ℝ)) (n : B.eval 1+1=(B.support.card:ℝ)) : False := by
  obtain ⟨p,pa,pb,first,la,lb⟩ := first_deficit H (card_pos.mp (by omega))
  obtain ⟨i,ia,j,jb,last,ua,ub⟩ := last_deficit H (card_pos.mp (by omega))
  have l := two_term_deficit H.ua a pa ia la ua
  have r := two_term_deficit H.ub b pb jb lb ub
  have x : A.coeff p+A.coeff i=1 := by linarith
  have y : B.coeff p+B.coeff j=1 := by linarith
  have pair := tight_side H.ua a pa ia la ua m x
  have other := tight_side H.ub b pb jb lb ub n y
  have two : strictPositions A={p,i} := (strict_eq H.mb H.ha H.hb H.bits).trans pair
  have upper := affine_pair H.ma H.mb H.ha H.hb H.bits two 1 (-1)
    (by push_cast; linarith)
  have cap : (strictValues B).card≤2 := by
    rw [strictValues,strict_eq H.ma H.hb H.ha (by rw [mul_comm];exact H.bits : Binary (B*A)),other]
    exact card_image_le.trans card_le_two
  let K := coeffField A
  letI : FiniteDimensional ℚ K := finite_field H.ma H.mb H.bits
  letI : NumberField K := {}
  let v : K →+* ℝ := K.val.toRingHom
  have real := small_real K v (upper.trans cap)
  have bin := (binary_factors_of_totally_real v real H.ma H.mb H.ha H.hb H.bits
    (fun k=>⟨⟨A.coeff k,coeff_in_field A k⟩,rfl⟩)).1
  exact (bin p).elim (mem_fracs.mp pa).1 (mem_fracs.mp pa).2

end Green28R37
