import FirstCycle112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

set_option maxHeartbeats 720000 in
theorem extraSquare {Y A : ZP} (id : Y*U^2=norm U V*A) (zero : U.coeff 0=1)
    (f : Low n (err s U V)) (base : Low s V)
    (gap : Low (p+1) (U-1)) (wide : Low (n-2*s) (U-1))
    (le : p<n-s) (sn : 2*s<n) :
    Y.coeff (n+p)=(U*A).coeff (n+p)+read (n+p) (2*s) (U*A)+read (n+p) (3*s) (U*A)
       +2*(err s U V*A).coeff (n+p) + 3*read (n+p) s (err s U V*A)
       +((V-X^s)*(V-X^s)*A).coeff (n+p) := by
  let D := dev s U V
  let T := V-X^s
  have ld : Low (n-s) D := lows f
  have lt : Low (n-s) T := by
    rw [show T=D+X^s*(U-1) by dsimp [T,D,dev];ring]
    exact ld.plus (((lowX s).prod wide).mono (by omega))
  have dif : Low (n+p+1) (Y-ans s U U V A-T*T*A) := by
    apply Low.strip _ (show (U^2).coeff 0=1 by rw [sq,coeff_mul_zero,zero,one_mul])
    have z : (Y-ans s U U V A-T*T*A)*U^2 =
      (-(X^s*(U-1)*(D+T)*U) + D*D*(V+C 2*X^s*U)-T*T*(U-1)*U)*A := by
      rw [sub_mul,sub_mul,id]
      simp only [T,D,ans,dev,err,norm,nm,
          show X^(2*s)=(X^s:ZP)^2 by rw [Nat.mul_comm,pow_mul],
          show X^(3*s)=(X^s:ZP)^3 by rw [Nat.mul_comm,pow_mul]]
      norm_num
      ring
    rw [z]
    have a : Low (n+p+1) (X^s*(U-1)*(D+T)*U) :=
      ((((lowX s).prod gap).prod (ld.plus lt)).right U).mono (by omega)
    have neg : Low (n+p+1) (-(X^s*(U-1)*(D+T)*U)) := by
      intro k l
      rw [coeff_neg,a _ l,neg_zero]
    have lw := base.plus ((((lowX s).left (C (2:ℤ))).right U))
    exact ((neg.plus (((ld.prod ld).prod lw).mono (by omega))).minus
       ((((lt.prod lt).prod gap).right U).mono (by omega))).right _
  have h := dif (n+p) (by omega)
  rw [coeff_sub,sub_eq_zero] at h
  simp only [ans,T,coeff_sub,coeff_add,coeff_C_mul,sub_self,zero_mul,coeff_zero,add_zero] at h
  unfold G105.read
  omega

theorem square_cost (b : Bridge U V U W) (h : Window b p q n d i j S e) :
    1≤((V-X^p)*(V-X^p)*b.h.b.A).coeff (n+q) := by
  have st := h.data.cut.st
  have rel := h.data.rel
  have ge := h.pe
  have ge' := h.ne
  have pq := h.ei
  have top := h.iq
  have z := extraSquare b.h.swap' b.h.raw.u h.data.cut.f h.data.cut.hs.low h.gap
    (h.gap.mono (by omega)) (by omega) (by omega)
  have v := long_cost b h.data (below_q b h.data h.alpha h.short) h.gap
  have w := core_limit b h.data h.alpha h.short
  have := b.h.bh (n+q)
  unfold Side.K at v w
  omega
end G112Audit
#check G112Audit.extraSquare
#print axioms G112Audit.extraSquare
#check G112Audit.square_cost
#print axioms G112Audit.square_cost
