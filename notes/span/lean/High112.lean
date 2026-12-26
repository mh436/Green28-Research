import Second112
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110 G111
namespace G112
variable {U V W : ZP} {p q n d i j S : ℕ}

theorem costHigh (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hi : n=2*p+i) (a : (err p U V).coeff n=1) (gap : Low (p+1) (U-1)) :
    3≤read (n+p) (2*q) b.f.K+read (n+p) (3*q) b.f.K+((W^2-X^(2*q)-(V^2-X^(2*p)))*b.f.b.A).coeff (n+p) := by
  have st := x.cut.st
  have eq := x.at_n
  have po := x.pos
  have g := simple b x hi
  have lt := (strict b x a).1
  have id := exactSquare b.f.b.aa.symm b.f.raw.u x.cut.f x.cut.hs.low gap
    (g.mono (by omega)) le_rfl (by omega)
  have id' := exactSquare b.f.swap' b.f.raw.u x.cut.g x.cut.ht.low gap
    (g.mono (by have := x.di;omega)) st.le (by omega)
  rw [read_at _ (show p≤n+p by omega),Nat.add_sub_cancel,x.cut.f.head,b.f.a0,mul_one,a,
    read_at _ (show 2*p≤n+p by omega),read_at _ (show 3*p≤n+p by omega),
    show n+p-2*p=n-p by omega,show n+p-3*p=n-2*p by omega] at id
  rw [read_at _ (show q≤n+p by omega),(x.cut.g.right _) _ (by omega)] at id'
  have f : 1≤b.f.K.coeff (n-p)+b.f.K.coeff (n-2*p) := by
    by_cases z : 3*p≤n
    · exact b.f.subtotal x.cut.hs x.cut.f z (by have := x.rel;omega) a
    rw [b.f.k2 x.cut.hs x.cut.f (show n-p<n by omega) (by omega),
      show n-p=p+i by omega,(b.f.act_hit ((x.form _).mpr (by omega))).1]
    have := b.f.k3 x.cut.hs x.cut.f (show n-2*p<n by omega) (by omega)
    omega
  
  have fst := b.f.bf (n+p)
  have sec := b.f.bh (n+p)
  have c0 : ((U-1)*b.f.b.A).coeff (n-p)=0 := by
    apply g.mul_zero
    intro k kl kn ne
    rw [coeff_sub,coeff_one,if_neg (show k≠0 by omega),sub_zero] at ne
    have ui := (x.classify b a).2
    rw [show n-2*p=i by omega] at ui
    have kni : k≠i := fun eq => ne (eq.symm ▸ ui)
    rcases b.f.lowBit x.cut.hs (show n-p-k<p by omega) with zero|⟨_,one⟩
    · exact zero
    have vi : V.coeff (n-p)=1 := by rw [x.form];omega
    exact False.elim (ne (b.f.noFull ((b.f.act_hit vi).2.trans_lt
      (by linarith [b.f.raw.pos])) one kn))
  have c1 : 0≤((U-1)*b.f.b.A).coeff (n+p-2*q) := by
    rw [coeff_mul]
    apply sum_nonneg
    rintro ⟨k,l⟩ m
    change 0≤(U-1).coeff k*b.f.b.A.coeff l
    have kl : k+l=n+p-2*q := mem_antidiagonal.mp m
    by_cases z : k<i
    · rw [g k z,zero_mul]
    rw [coeff_sub,coeff_one,if_neg (show k≠0 by omega),sub_zero]
    have u := b.f.raw.hu k
    have m := b.f.lowBit x.cut.hs (show l<p by have := x.di;omega)
    exact mul_nonneg (by omega) (by omega)
  simp only [G111.delta,coeff_sub,coeff_C_mul,mul_comm (X^(2*q):ZP) ((U-1)*b.f.b.A),
    mul_comm (X^(2*p):ZP) ((U-1)*b.f.b.A),coeff_mul_X_pow',
    if_pos (show 2*q≤n+p by omega),if_pos (show 2*p≤n+p by omega)] at id id'
  rw [show n+p-2*p=n-p by omega,c0] at id
  rw [sub_mul,coeff_sub]
  unfold Side.K at f ⊢
  omega

theorem highPair (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (hi : n=2*p+i) (a : (err p U V).coeff n=1) (l : p<i) :
    1≤read (n+p) (2*q) b.f.K+read (n+p) (3*q) b.f.K := by
  have ij := x.ij
  have off := x.pos
  have h := costHigh b x hi a ((simple b x hi).mono (by omega))
  rw [cancel b x hi,mul_assoc,mul_comm (X^n),Nat.add_comm n p,coeff_mul_X_pow] at h
  unfold six at h
  simp only [sub_mul,add_mul,coeff_add,coeff_sub,
    show ∀ (k : ℕ) (P : ZP) (m : ℕ), (X^k*P).coeff m=read m k P from fun _ _ _ => rfl] at h
  rw [read_lt _ (show p<d+2*j by omega),read_lt _ l,read_lt _ (show p<i+2*(j-i) by omega),
    read_lt _ (show p<i+2*(j-i+d) by omega),Nat.add_comm p n] at h
  have bit (t : ℕ) (pos : 0<t) : read p t b.f.b.A≤1 := by
    by_cases le : t≤p
    · rw [read_at _ le]
      have := b.f.lowBit x.cut.hs (show p-t<p by omega)
      omega
    rw [read_lt _ (by omega)];omega
  have l1 := bit d off
  have l2 := bit (d+2*(j-i)) (by omega)
  omega
end G112
#check G112.highPair
#print axioms G112.highPair
