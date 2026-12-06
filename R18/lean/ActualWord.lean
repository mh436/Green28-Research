import FourWord

noncomputable section
open Finset Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17 Green28R13.Examples
namespace Green28R18

def zcoeff (P : Poly) (z : ℤ) : ℝ := if 0≤z then P.coeff z.toNat else 0
@[simp] theorem zcoeff_nat (P : Poly) (n : ℕ) : zcoeff P (n:ℤ)=P.coeff n := by simp [zcoeff]
theorem zcoeff_neg (P : Poly) {n : ℤ} (neg : n<0) : zcoeff P n=0 := if_neg (not_le.mpr neg)

theorem zcoeff_shift (P : Poly) (p : ℕ) (z : ℤ) :
    zcoeff (X^p*P) z=zcoeff P (z-p) := by
  by_cases hz : 0≤z
  · let m:=z.toNat
    have asNat : z=(m:ℤ):=(Int.toNat_of_nonneg hz).symm
    rw [asNat,zcoeff_nat,coeff_X_pow_mul']
    by_cases small : p≤m
    · rw [if_pos small,show (m:ℤ)-(p:ℤ)=((m-p:ℕ):ℤ) by omega,zcoeff_nat]
    · rw [if_neg small,zcoeff_neg P (by omega)]
  · rw [zcoeff_neg _ (by omega),zcoeff_neg _ (by omega)]

theorem zcoeff_add (P Q : Poly) (z) : zcoeff (P+Q) z=zcoeff P z+zcoeff Q z := by
  simp only [zcoeff];split <;> simp_all only [coeff_add,add_zero]
theorem zcoeff_cmul (x : ℝ) (P : Poly) (z) : zcoeff (C x*P) z=x*zcoeff P z := by
  simp only [zcoeff];split <;> simp_all only [coeff_C_mul,mul_zero]

theorem word_from_product {A B : Poly} {t a b d : ℕ} (P : Single A B t) {w : ℝ}
    (ap : 0<a) (at' : a<t) (tb : t<b) (bd : b<d) (layout : units A={0,a,b,d})
    (alpha : Alphabet (A.coeff t) w)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w) :
    Nonempty (FourWord (A.coeff t) w) := by
  classical
  let u:=A.coeff t
  let code (z : ℤ):=letterOf u w (zcoeff B z)
  have den (z): (code z).value u w=zcoeff B z := by
    apply letter_left
    by_cases h : 0≤z
    · rw [show zcoeff B z=B.coeff z.toNat from if_pos h]
      by_cases q : B.coeff z.toNat=0
      · exact Or.inl q
      by_cases e : B.coeff z.toNat=1
      · exact Or.inr (Or.inl e)
      exact Or.inr (Or.inr (all _ (mem_image_of_mem _ (mem_fracs.mpr ⟨q,e⟩))))
    · exact Or.inl (if_neg h)
  have fixed (z : ℤ) (s : Letter) (eq : zcoeff B z=s.value u w) : code z=s := by
    dsimp [code];rw [eq,letter_right alpha]
  have early (z : ℤ) (low : z<(t:ℤ)) : code z=.zero ∨ code z=.one := by
    by_cases hz : z<0
    · exact Or.inl (fixed z _ (zcoeff_neg B hz))
    have nat : (z.toNat:ℤ)=z := Int.toNat_of_nonneg (by omega)
    by_cases zer : B.coeff z.toNat=0
    · exact Or.inl (fixed z .zero ((if_pos (le_of_not_gt hz) : zcoeff B z=_).trans zer))
    have one : B.coeff z.toNat=1 := by
      by_contra ne
      have h:=P.first_weight.2.2 z.toNat (mem_fracs.mpr ⟨zer,ne⟩)
      omega
    exact Or.inr (fixed z .one ((if_pos (le_of_not_gt hz) : zcoeff B z=_).trans one))
  have unit_zero (n : ℕ) (nz : n≠0) (hn : n∈units A) : B.coeff n=0 := by
    by_contra nope
    have eq:=unit_pair_unique A B P.ha P.hb P.bits n 0 0 n (mem_units.mp hn) P.b0 (P.a0 ▸ one_ne_zero) nope (by omega)
    omega
  have ma : a∈units A := by rw [layout];simp
  have mb : b∈units A := by rw [layout];simp
  have md : d∈units A := by rw [layout];simp
  have hit := P.least_unit_contact ma ap.ne' (by
    intro i hi ni; rw [layout] at hi; simp only [mem_insert,mem_singleton] at hi;omega)
  have poly : A=1+X^a+X^b+X^d+C u*X^t := by
    calc
      A=ofSet (units A)+monomial t u := P.decomposition
      _=_ := by
        simp [layout,ofSet,show 0≠a by omega,show 0≠b by omega,show 0≠d by omega,
          show a≠b by omega,show a≠d by omega,show b≠d by omega,C_mul_X_pow_eq_monomial]
        ring
  refine ⟨⟨a,t,b,d,by omega,by omega,by omega,by omega,code,
    fun z hz=>fixed z .zero (zcoeff_neg B hz),early,fixed 0 .one ((zcoeff_nat B 0).trans P.b0),
    fixed _ .zero ((zcoeff_nat B a).trans hit.1),fixed _ .v ((zcoeff_nat B t).trans P.first_weight.2.1),
    fixed _ .zero ((zcoeff_nat B b).trans (unit_zero b (by omega) mb)),
    fixed _ .zero ((zcoeff_nat B d).trans (unit_zero d (by omega) md)),
    fixed _ .u (by rw [←Nat.cast_add,zcoeff_nat];exact hit.2),?_⟩⟩
  intro z
  simp only [den]
  let n:=z+(t:ℤ)
  have bit : IsBit (zcoeff (A*B) n) := by
    by_cases hn : 0≤n
    · change IsBit (if 0≤n then (A*B).coeff n.toNat else 0)
      rw [if_pos hn];exact P.bits n.toNat
    · exact Or.inl (if_neg hn)
  have prod : A*B=B+X^a*B+X^b*B+X^d*B+C u*(X^t*B) := by rw [poly];ring
  rw [prod] at bit
  simp only [zcoeff_add,zcoeff_shift,zcoeff_cmul] at bit
  change IsBit _ at bit
  rw [show n-(t:ℤ)=z by dsimp [n];omega] at bit
  unfold IsBit at bit ⊢
  rcases bit with zero|one
  · left;dsimp [n] at zero;linarith only [zero]
  · right;dsimp [n] at one;linarith only [one]
end Green28R18
