import JFrame112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

def real_read (t k : ℕ) (B : RP) := (X^k*B).coeff t

theorem real_at (B : RP) (l : k≤t) : real_read t k B=B.coeff (t-k) := by
  rw [real_read,mul_comm,coeff_mul_X_pow',if_pos l]

theorem real_before (B : RP) (l : t<k) : real_read t k B=0 := by
  rw [real_read,mul_comm,coeff_mul_X_pow',if_neg (by omega)]

theorem real_change (B : RP) (eq : i+y=j+x) :
    real_read i x B=real_read j y B := by
  by_cases l : x≤i
  · rw [real_at _ l,real_at _ (by omega),show i-x=j-y by omega]
  rw [real_before _ (by omega),real_before _ (by omega)]

theorem real_nonneg (f : Side U V U W) (t k : ℕ) :
    0≤real_read t k f.B := by
  by_cases a : k≤t
  · rw [real_at _ a];exact f.raw.hb _
  rw [real_before _ (by omega)]

theorem real_cast (f : Side U V U W) (hs : First p V) (l : t<k+p) :
    real_read t k f.B=(read t k f.b.A:ℝ) := by
  rcases le_or_gt k t with u|u
  · rw [real_at _ u,read_at _ u,(f.below hs (show t-k<p by omega)).2]
  rw [real_before _ u,read_lt _ u,Int.cast_zero]

theorem real_heavy (f : Side U V U W) (hc : Heavy U c m)
    (small : t<2*m-c) :
    f.money t=f.B.coeff t+real_read t c f.B+real_read t m f.B := by
  have eq := congrArg liftR (heavy_emit hc f.raw.hu)
  simp only [liftR,Polynomial.map_add,Polynomial.map_one,Polynomial.map_pow,map_X] at eq
  rw [Side.money,liftR,eq]
  simp only [add_mul,one_mul,coeff_add,
    show ∀ (k : ℕ) (P : RP) (m : ℕ), (X^k*P).coeff m=real_read m k P from fun _ _ _ => rfl,
    real_before _ small,real_before _ (show t<2*m by omega),add_zero]

theorem real_clear (f : Side U V U W) (hc : Heavy U c m) (hs : First p V)
    (tm : t<m+p) (small : t<2*m-c) (lt : f.money t<1) :
    f.money t=f.B.coeff t+real_read t c f.B := by
  rw [real_heavy f hc small]
  suffices real_read t m f.B=0 by rw [this,add_zero]
  by_cases w : m≤t
  · rw [real_at _ w]
    exact (f.below hs (show t-m<p by omega)).1.resolve_right (fun e =>
      zero_ne_one ((f.noFull lt e w).symm.trans ((hc.2.2.2 m).mpr (by omega))))
  exact real_before _ (by omega)

theorem real_four (f : Side U V U W) (four : Four V p i j S)
    (ip : 0<i) (ij : i<j) (js : j<S) (t : ℕ) :
    (liftR V*f.B).coeff (p+t)=f.B.coeff t+real_read t i f.B+
      real_read t j f.B+real_read t S f.B := by
  have eq : V=X^p*(1+X^i+X^j+X^S) := by
    rw [emit four f.raw.hv ip ij js]
    simp only [pow_add]
    ring
  have v := congrArg liftR eq
  simp only [liftR,Polynomial.map_mul,Polynomial.map_add,Polynomial.map_one,Polynomial.map_pow,map_X] at v
  rw [liftR,v,mul_assoc,mul_comm (X^p),Nat.add_comm p,coeff_mul_X_pow]
  simp only [add_mul,one_mul,coeff_add,real_read]

theorem f_account (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (t : ℕ) :
    b.f.money (p+t) + b.f.a*(b.f.B.coeff t+real_read t c b.f.B+
      real_read t j b.f.B+real_read t S b.f.B)=b.f.F.coeff (p+t) := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  rw [←real_four b.f h.data.form (by omega) cj (by omega)]
  exact b.f.mass _
end G112Audit
#check G112Audit.real_at
#print axioms G112Audit.real_at
#check G112Audit.real_before
#print axioms G112Audit.real_before
#check G112Audit.real_change
#print axioms G112Audit.real_change
#check G112Audit.real_nonneg
#print axioms G112Audit.real_nonneg
#check G112Audit.real_cast
#print axioms G112Audit.real_cast
#check G112Audit.real_heavy
#print axioms G112Audit.real_heavy
#check G112Audit.real_clear
#print axioms G112Audit.real_clear
#check G112Audit.real_four
#print axioms G112Audit.real_four
#check G112Audit.f_account
#print axioms G112Audit.f_account
