import Far111
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G111
variable {U V W : ZP} {p q n d i j S : ℕ}

theorem sqLow (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (l : p<i) (e : 3*p<n) (gap : i+p<d+j) :
    Low (q+p+1) (dev q U W-X^(q+d)) ∧ Low (p+1) (1-U) := by
  have u : Low (p+1) (1-U) := by
    intro k lt
    by_cases z : k=0
    · simp [z,b.f.raw.u]
    rw [coeff_sub,coeff_one,if_neg z,x.gap b (by omega) (by omega) (by omega),sub_zero]
  refine ⟨?_,u⟩
  rw [show dev q U W-X^(q+d)=W-X^q-X^(q+d)+X^q*(1-U) by unfold dev;ring]
  refine Low.plus ?_ (((lowX q).prod u).mono (by omega))
  intro k lt
  have w := x.back b k
  have endpt := x.endpt
  have h := x.ij
  have z := x.pos
  have r := b.h.raw.hv k
  rw [coeff_sub,coeff_sub,coeff_X_pow,coeff_X_pow]
  split_ifs <;> omega

set_option maxHeartbeats 650000 in
theorem square (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (l : p<i) (e : 3*p<n) (gap : i+p<d+j) (le : d≤p) :
    b.f.H.coeff (n+p)=b.f.K.coeff (n+p)+read (n+p) (2*q) b.f.K+
      read (n+p) (3*q) b.f.K+2*(err q U W*b.f.b.A).coeff (n+p)+b.f.b.A.coeff (p-d) := by
  let A := b.f.b.A
  let R := ans q U U W A
  let D := dev q U W
  let T : ZP := X^(q+d)
  have nd := x.at_n
  have st := x.cut.st
  have ld := x.pos
  obtain ⟨a0,low⟩ := sqLow b x l e gap
  have dd : Low (q+d) D := (lows x.cut.g).mono (by omega)
  have tail : Low (n+p+1) (b.f.H-R-T*T*A) := by
    apply Low.strip _ (show (U^2).coeff 0=1 by rw [sq,coeff_mul_zero,b.f.raw.u,one_mul])
    have z : (b.f.H-R-T*T*A)*U^2 =
      ((D-T)*(D+T)*U + D*D*(W+C 2*X^q*U)+T*T*(1-U)*U)*A := by
      rw [sub_mul,sub_mul,b.f.swap']
      simp only [R,A,D,ans,dev,err,Side.K,norm,nm,
          show X^(2*q)=(X^q:ZP)^2 by rw [Nat.mul_comm,pow_mul],
          show X^(3*q)=(X^q:ZP)^3 by rw [Nat.mul_comm,pow_mul]]
      norm_num
      ring
    rw [z]
    have lt : Low (q+d) T := lowX _
    have lw := x.cut.ht.low.plus ((((lowX q).left (C (2:ℤ))).right U))
    exact (((((a0.prod (dd.plus lt)).right U).mono (by omega)).plus
      (((dd.prod dd).prod lw).mono (by omega))).plus
       ((((lt.prod lt).prod low).right U).mono (by omega))).right _
  have z := tail (n+p) (by omega)
  have plus : (T*T*A).coeff (n+p)=A.coeff (p-d) := by
    change (X^(q+d)*X^(q+d)*A).coeff (n+p)=_
    rw [←pow_add]
    change read (n+p) (q+d+(q+d)) A=_
    rw [read_at _ (by omega),show n+p-(q+d+(q+d))=p-d by omega]
  rw [coeff_sub,coeff_sub,plus] at z
  simp only [R,ans,coeff_add,coeff_C_mul,sub_self,zero_mul,coeff_zero,mul_zero,add_zero,
    show ∀ (k : ℕ) (P : ZP) (m : ℕ), (X^k*P).coeff m=read m k P from fun _ _ _ => rfl] at z
  rw [read_at _ (show q≤n+p by omega),(x.cut.g.right A) (n+p-q) (by omega)] at z
  change b.f.H.coeff (n+p)=_ 
  unfold Side.K
  simp only [A] at z
  omega
end G111
