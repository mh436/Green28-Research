import Real41
import Defect39

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40
namespace Green28R41

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

theorem v_nonzero (b : Book t) : b.b.V ≠ 0 := by
  intro h
  have e : b.b.V.coeff b.p=1 := by rw [b.v,b.first];rfl
  rw [h,coeff_zero] at e
  contradiction

theorem tail (b : Book t) : b.b.T=b.b.Q+C t.k*b.b.R := by
  ext i
  simp only [coeff_add,coeff_C_mul,b.tail,b.q,b.r,T]

theorem square (b : Book t) : (b.b.D-C t.k*b.b.Q)*b.b.R=b.b.Q*b.b.Q := by
  have h := b.b.r
  rw [tail] at h
  apply mul_left_cancel₀ (v_nonzero b)
  linear_combination h*b.b.Q - b.b.q*b.b.R

def loss (t : Row) (j : ℤ) (z : Letter) : ℤ :=
  (z.w - t.m*z.r - t.k*z.q - 2*j*z.q + j^2*z.r)*z.r +
    (z.q-j*z.r)*(z.q-j*z.r-1)

theorem gram (b : Book t) (j : ℤ) :
    ∃ N : ℕ, 2*b.p≤N ∧ b.b.R.natDegree≤N ∧
    0≤∑ i∈range (N+1),loss t j (b.L i) := by
  let Q := b.b.Q - C j*b.b.R
  let D' := b.b.D - C t.k*b.b.Q - C (2*j)*b.b.Q + C (j^2)*b.b.R
  have eq : D'*b.b.R=Q*Q := by
    dsimp only [D',Q]
    rw [map_mul,map_ofNat,map_pow]
    linear_combination square b
  let N := 2*b.p+b.b.R.natDegree+D'.natDegree+Q.natDegree
  have d : D'.support ⊆ range (N+1) := by
    intro i h
    apply mem_range_succ_iff.mpr
    have := le_natDegree_of_ne_zero (mem_support_iff.mp h)
    dsimp [N];omega
  have q : Q.support ⊆ range (N+1) := by
    intro i h
    apply mem_range_succ_iff.mpr
    have := le_natDegree_of_ne_zero (mem_support_iff.mp h)
    dsimp [N];omega
  have g := defect_square eq
  rw [excess,sum_subset d (by
    intro i _ hi
    simp only [mem_support_iff,not_not] at hi
    rw [hi,zero_mul]),sum_subset q (by
    intro i _ hi
    simp only [mem_support_iff,not_not] at hi
    rw [hi,zero_mul])] at g
  refine ⟨N,by dsimp [N];omega,by dsimp [N];omega,?_⟩
  simp only [D',Q,coeff_add,coeff_sub,coeff_C_mul,b.data,b.q,b.r,D] at g
  unfold loss
  rw [sum_add_distrib]
  omega

theorem loss_gap (b : Book t) (j : ℤ) (neg : ∀ i, loss t j (b.L i)≤0)
    (at2 : loss t j (b.L (2*b.p))<0) : False := by
  obtain ⟨N,h,_,g⟩ := gram b j
  have bad := sum_neg' (s:=range (N+1)) (f:=fun i => loss t j (b.L i))
    (fun i _ => neg i) ⟨2*b.p,mem_range_succ_iff.mpr h,at2⟩
  exact (not_lt.mpr g) bad

theorem loss_r (b : Book t) (j : ℤ) (neg : ∀ i, loss t j (b.L i)≤ - (b.L i).r) :
    b.b.R.eval 1 ≤ 0 := by
  obtain ⟨N,_,h,g⟩ := gram b j
  have le : 0≤∑ i∈range (N+1),-b.b.R.coeff i :=
    g.trans (sum_le_sum (fun i _ => by rw [b.r];exact neg i))
  rw [sum_neg_distrib,←int_mass b.b.R h] at le
  omega

theorem mass_r (b : Book t) (k : t.k= -4) (m : t.m=6) (pos : ∀ i, (b.L i).r≤(b.L i).w) :
    0<b.b.R.eval 1 := by
  have nu : NN b.b.U := by
    intro i
    rw [b.u]
    rcases (uv b i).1 with e|e <;> omega
  have nv : NN b.b.V := by
    intro i
    rw [b.v]
    rcases (uv b i).2 with e|e <;> omega
  have nd : NN (b.b.D+C (5:ℤ)*b.b.R) := by
    intro i
    rw [coeff_add,coeff_C_mul,b.data,b.r,D,m]
    have := pos i
    omega
  have pu : 0<b.b.U.eval 1 := by have := nu.atMost 0;have := b.b.u;omega
  have pv : 0<b.b.V.eval 1 := by
    have h := nv.atMost b.p
    rw [b.v,b.first] at h
    change 1≤_ at h
    omega
  by_contra no
  have pd : 0<b.b.D.eval 1 := by
    have h := nd.atMost 0
    rw [coeff_add,coeff_C_mul,b.b.d,b.r,b.start,eval_add,eval_mul,eval_C] at h
    simp only [origin] at h
    omega
  have e := congrArg (Polynomial.eval 1) b.b.q
  simp only [eval_mul] at e
  have q : 0<b.b.Q.eval 1 := pos_of_mul_pos_right
    (show 0<b.b.U.eval 1*b.b.Q.eval 1 by rw [e];exact mul_pos pv pd) pu.le
  have h := congrArg (Polynomial.eval 1) b.b.r
  simp only [tail,eval_mul,eval_add,eval_C,k] at h
  have l := mul_nonpos_of_nonneg_of_nonpos pu.le (show b.b.R.eval 1≤0 by omega)
  rw [h] at l
  exact (not_lt.mpr l) (mul_pos pv (by omega))

end Green28R41
