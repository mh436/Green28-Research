import Double112
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110 G111
namespace G112
variable {U V W Y A : ZP} {p q n s d i j S : ℕ}
set_option maxHeartbeats 850000 in
theorem modSquare (id : Y*U^2=norm U V*A) (zero : U.coeff 0=1)
    (f : Low n (err s U V)) (base : Low s V)
    (gap : Low (p+1) (U-1)) (wide : Low (n-2*s) (U-1))
    (le : p≤s) (sn : 2*s<n) :
    Low (n+p+1) (Y - (U*A+X^(2*s)*(U*A)+X^(3*s)*(U*A)+C 3*(X^s*(err s U V*A))+G111.delta s U V A)) := by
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
  have eq : ans s U U V A+T*T*A =
      U*A+X^(2*s)*(U*A)+X^(3*s)*(U*A)+C 3*(X^s*(err s U V*A))+G111.delta s U V A := by
    simp only [ans,G111.delta,err,dev,T,show X^(2*s)=(X^s:ZP)^2 by rw [Nat.mul_comm,pow_mul]]
    norm_num
    ring
  rwa [sub_sub,eq] at dif

theorem cubicCost (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hi : n=2*p+i) (gap : Low (p+1) (U-1)) :
    1≤ read (3*p) (2*q) b.f.K + (X^n*six i j d*b.f.b.A).coeff (3*p) := by
  have st := x.cut.st
  have rel := x.rel
  have nd := x.at_n
  have off := x.pos
  have p0 := x.cut.hs.pos
  have g := simple b x hi
  have f := modSquare b.f.b.aa.symm b.f.raw.u x.cut.f x.cut.hs.low gap
    (g.mono (by omega)) le_rfl (by omega) (3*p) (by omega)
  have h := modSquare b.f.swap' b.f.raw.u x.cut.g x.cut.ht.low gap
    (g.mono (by have := x.di;omega)) st.le (by omega) (3*p) (by omega)
  have y := b.f.k2 (n:=p) x.cut.hs x.cut.f (by omega) (by omega)
  rw [(b.f.act_hit x.cut.hs.at_s).1] at y
  simp only [coeff_sub,coeff_add,coeff_C_mul,G111.delta,
    show ∀ (k : ℕ) (P : ZP) (m : ℕ), (X^k*P).coeff m=read m k P from fun _ _ _ => rfl] at f h
  rw [read_at _ (show 2*p≤3*p by omega),read_at _ le_rfl,read_at _ (show p≤3*p by omega),
    read_at _ (show 2*p≤3*p by omega),Nat.sub_self,show 3*p-2*p=p by omega,
    (x.cut.f.right _) _ (by omega),(gap.right _) p (by omega)] at f
  rw [read_at _ (show q≤3*p by omega),read_lt _ (show 3*p<3*q by omega),
    (x.cut.g.right _) _ (by omega)] at h
  have z : read (3*p) (2*q) ((U-1)*b.f.b.A)=0 := by
    rw [read_at _ rel]; exact (gap.right _) _ (by omega)
  rw [z] at h
  have v := b.f.bf (3*p)
  have w := b.f.bh (3*p)
  have k := b.f.k0
  rw [←cancel b x hi,sub_mul,coeff_sub]
  unfold Side.K at y k ⊢
  omega
end G112
#check G112.cubicCost
#print axioms G112.cubicCost
