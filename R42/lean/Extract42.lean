import Contact42

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40 Green28R41
namespace Green28R42

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

theorem r_nn (v : Live u) (g : Shape u) : NN u.b.b.R := by
  intro i
  rw [u.b.r]
  have := labels g i
  have := only_two v g
  omega

theorem u_nn (b : Book t) : NN b.b.U := by
  intro i
  rw [b.u]
  rcases (uv b i).1 with e|e <;> omega

theorem v_nn (b : Book t) : NN b.b.V := by
  intro i
  rw [b.v]
  rcases (uv b i).2 with e|e <;> omega

theorem Front.zero {b : Book t} {n : ℕ} (w : Front b n) (hn : NN b.b.R)
    (z : ℕ×ℕ) (h : z∈(antidiagonal n).erase (0,n)) :
    (b.L z.2).r=0 ∨ (b.L z.1).u=0 ∧ (b.L z.1).v=0 := by
  have x : (b.L z.1).u*(b.L z.2).r≤0 := by
    let f := fun x : ℕ×ℕ => b.b.U.coeff x.1 * b.b.R.coeff x.2
    have a := sum_erase_add (antidiagonal n) f
      (show (0,n)∈antidiagonal n from mem_antidiagonal.mpr (zero_add _))
    have le := single_le_sum (f:=f) (fun x _ => mul_nonneg (u_nn b _) (hn _)) h
    have e := w.paid
    rw [coeff_mul] at e
    change ∑ x∈antidiagonal n,f x = _ at e
    rw [e] at a
    have d : f (0,n)=(b.L n).r := by simp only [f,b.b.u,one_mul,b.r]
    rw [d] at a
    rw [←b.u,←b.r]
    exact le.trans (show ∑ x∈(antidiagonal n).erase (0,n),f x≤0 by omega)
  have e : z.1+z.2=n := mem_antidiagonal.mp (mem_erase.mp h).2
  have y := hn z.2
  rw [b.r] at y
  by_cases r : (b.L z.2).r=0
  · exact .inl r
  refine .inr ⟨(uv b _).1.resolve_right ?_,(uv b _).2.resolve_right (fun t => r (w.off _ _ e t))⟩
  intro o
  rw [o,one_mul] at x
  omega

def uq (_t : Row) (x y : Letter) : ℤ := x.u*y.q
def vz (_t : Row) (x y : Letter) : ℤ := x.v*(y.w-y.q)

theorem cell (v : Live u) (g : Shape u) {n : ℕ} (w : Front u.b n)
    (z : ℕ×ℕ) (h : z∈(antidiagonal n).erase (0,n)) :
    0≤wr u.b uq z ∧ 0≤wr u.b vz z ∧
    wr u.b uq z≤wr u.b cw z ∧
    wr u.b cw z-wr u.b sw z-wr u.b quad z=wr u.b uq z-wr u.b vz z := by
  rcases w.zero (r_nn v g) z h with r|⟨x,y⟩
  · have m : 0≤(u.b.L z.2).q ∧ (u.b.L z.2).q≤(u.b.L z.2).w := by
      have := v.full g z.2
      have := only_two v g
      unfold digit at *
      omega
    have a := u_nn u.b z.1
    have b := v_nn u.b z.1
    rw [u.b.u] at a
    rw [u.b.v] at b
    simp only [wr,uq,vz,quad,cw,sw,r,mul_zero,sub_zero,zero_mul]
    exact ⟨mul_nonneg a m.1,mul_nonneg b (sub_nonneg.mpr m.2),
      mul_le_mul_of_nonneg_left m.2 a,by ring⟩
  simp [wr,uq,vz,quad,cw,sw,x,y]

theorem front_counts (v : Live u) (g : Shape u) {n : ℕ} (w : Front u.b n) :
    ∃ h c : ℤ, 0≤h ∧ 0≤c ∧ (u.b.L n).w+h≤1 ∧ (u.b.L n).q=(u.b.L n).r-h+c := by
  have ss := split_row u.b sw n
  have cc := split_row u.b cw n
  have qq := split_row u.b quad n
  rw [row_swap] at ss
  rw [quad_zero] at qq
  simp only [sw,cw,quad,origin,one_mul,zero_mul,mul_zero,add_zero,sub_zero] at cc ss qq
  have e : base u.b cw n-base u.b sw n-base u.b quad n =
      base u.b uq n-base u.b vz n := by
    simp only [base,←sum_sub_distrib]
    exact sum_congr rfl (fun z h => (cell v g w z h).2.2.2)
  have le : base u.b uq n ≤ base u.b cw n := sum_le_sum (fun z h => (cell v g w z h).2.2.1)
  refine ⟨base u.b uq n,base u.b vz n,
    sum_nonneg (fun z h => (cell v g w z h).1),sum_nonneg (fun z h => (cell v g w z h).2.1),
    by have := v.cap n;omega,by omega⟩

structure Counts (z : Letter) where
  b : ℤ
  c : ℤ
  hb : 0≤b
  hc : 0≤c
  disjoint : b*c=0
  w : z.w=1-b
  q : z.q=z.r-b+c

theorem counts (v : Live u) (g : Shape u) {n : ℕ} (w : Front u.b n) :
    Nonempty (Counts (u.b.L n)) := by
  obtain ⟨h,c,lo,lc,up,q⟩ := front_counts v g w
  have r := w.pos
  have pos := (v.strict r.ne').1
  rw [WeightB,q] at pos
  push_cast at pos
  have ah := sub_pos.mpr u.lt
  have u1 := mul_nonneg (show (0:ℝ)≤h by exact_mod_cast lo) ah.le
  have u2 := mul_nonneg (show (0:ℝ)≤c by exact_mod_cast lc) u.pos.le
  have u3 := mul_pos (show (0:ℝ)<(u.b.L n).r by exact_mod_cast r) (mul_pos u.pos ah)
  have o : (0:ℝ)<(u.b.L n).w+h := by linarith only [pos,u1,u2,u3]
  norm_cast at o
  have a1 : (u.b.L n).w=1-h := by omega
  refine ⟨⟨h,c,lo,lc,?_,a1,q⟩⟩
  by_contra ne
  have x := mul_le_mul_of_nonneg_right
    (show (1:ℝ)≤h by exact_mod_cast (show 1≤h by have : h≠0 := left_ne_zero_of_mul ne;omega)) ah.le
  have y := mul_le_mul_of_nonneg_right
    (show (1:ℝ)≤c by exact_mod_cast (show 1≤c by have : c≠0 := right_ne_zero_of_mul ne;omega)) u.pos.le
  rw [a1] at pos
  push_cast at pos
  linarith only [pos,x,y,u3]

end Green28R42
