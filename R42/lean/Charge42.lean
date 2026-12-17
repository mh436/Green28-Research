import Projection42
import Extract42

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40 Green28R41
namespace Green28R42

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

def Scale (z : Letter) (h v b c : ℤ) : Prop :=
  (z.r=0 ∧ 0≤z.q ∧ z.q≤z.w ∧ z.w≤1) ∨
  (z.r=1 ∧ z.w=1-h ∧ z.q=1-h+v) ∨
  (z.r=2 ∧ z.w=1-b ∧ z.q=2-b+c)

theorem spectrum (l : Live u) (g : Shape u)
    (a1 : Counts (u.b.L (2*u.b.p))) (a2 : Counts (u.b.L g.s)) (i : ℕ) :
    Scale (u.b.L i) a1.b a1.c a2.b a2.c := by
  have q1 := a1.q
  have q2 := a2.q
  rw [g.second] at q1
  rw [only_two l g] at q2
  have r := only_two l g
  rcases l.full g i with ⟨h,w,y⟩|⟨h,w,y⟩|⟨h,w,y⟩|⟨h,w,y⟩
  · exact .inl ⟨h,by unfold digit at y;omega⟩
  · exact .inl ⟨h,by omega⟩
  · exact .inr (.inl ⟨h,y.trans a1.w,w.trans q1⟩)
  exact .inr (.inr ⟨h.trans r,y.trans a2.w,w.trans q2⟩)

def takeU (d : ℤ) (_t : Row) (x y : Letter) := if y.r=d then x.u else 0
def takeV (_t : Row) (x y : Letter) := if y.r=2 then x.v else 0
def vr (_t : Row) (x y : Letter) := x.v*y.r
def spend (_t : Row) (x y : Letter) := (x.u+x.v)*(y.w-y.q+y.r)
def N (t : Row) := 1+t.k+t.m+t.l

theorem spend_row (b : Book t) (n : ℕ) :
    line b spend n=line b cw n + N t * line b vr n := by
  have e : line b spend n=line b sw n+line b quad n+N t*line b vr n := by
    simp only [line,mul_sum,←sum_add_distrib]
    apply sum_congr rfl
    intro z _
    unfold wr spend sw quad N vr
    ring
  simpa only [row_swap,quad_zero,add_zero] using e

theorem takeU_nn (b : Book t) (d : ℤ) (n : ℕ) : 0≤line b (takeU d) n := by
  apply sum_nonneg
  intro z _
  simp only [wr,takeU]
  split
  · rw [←b.u]
    exact u_nn b _
  exact le_rfl

theorem spend_hit (l : Live u) (g : Shape u) (d : Deviation u.b) :
    2≤line u.b vr (u.b.p+(u.b.p+d.j)) ∧ 1≤line u.b takeV (u.b.p+(u.b.p+d.j)) := by
  let z := (u.b.p,u.b.p+d.j)
  have mem : z∈antidiagonal (u.b.p+(u.b.p+d.j)) := mem_antidiagonal.mpr rfl
  have first : 2=wr u.b vr z := by simp [wr,vr,z,u.b.first,touch,d.hit]
  have second : 1=wr u.b takeV z := by simp [wr,takeV,z,u.b.first,touch,d.hit]
  refine ⟨first.le.trans (single_le_sum (f:=wr u.b vr) ?_ mem),
    second.le.trans (single_le_sum (f:=wr u.b takeV) ?_ mem)⟩
  · intro i _
    simp only [wr,vr,←u.b.v,←u.b.r]
    exact mul_nonneg (v_nn u.b _) (r_nn l g _)
  intro i _
  simp only [wr,takeV]
  split
  · rw [←u.b.v]
    exact v_nn u.b _
  exact le_rfl

variable {z x : Letter} {h v b c : ℤ}

theorem cost_cell (t : Row) (hx : 0≤x.u) (s : Scale z h v b c) :
    -t.l*vr t x z ≤ cw t x z + ((h-1)*takeU 1 t x z+(b-1)*takeU 2 t x z) := by
  rcases s with ⟨r,lo,le,_⟩|⟨r,w,_⟩|⟨r,w,_⟩
  · norm_num [vr,cw,takeU,r]
    exact mul_nonneg hx (lo.trans le)
  · norm_num [vr,cw,takeU,r,w]
    exact le_of_eq (by ring)
  norm_num [vr,cw,takeU,r,w]
  exact le_of_eq (by ring)

theorem cost (b0 : Book t) (n : ℕ) (top : line b0 cw n≤1)
    (scale : ∀ i, Scale (b0.L i) h v b c) :
    -t.l*line b0 vr n-1≤(h-1)*line b0 (takeU 1) n+(b-1)*line b0 (takeU 2) n := by
  have k : -t.l*line b0 vr n≤line b0 cw n+
      ((h-1)*line b0 (takeU 1) n+(b-1)*line b0 (takeU 2) n) := by
    simp only [line,mul_sum,←sum_add_distrib]
    apply sum_le_sum
    intro z _
    exact cost_cell t (x:=b0.L z.1) (by rw [←b0.u];exact u_nn b0 _) (scale z.2)
  omega

theorem spend_cell (t : Row) (hx : 0≤x.u) (hv : 0≤x.v)
    (s : Scale z h v b c) (bit : v≤1) :
    (1-v)*takeU 1 t x z+(1-c)*(takeU 2 t x z+takeV t x z) ≤ spend t x z := by
  rcases s with ⟨r,_,le,_⟩|⟨r,w,q⟩|⟨r,w,q⟩
  · norm_num [spend,takeU,takeV,r]
    exact mul_nonneg (add_nonneg hx hv) (sub_nonneg.mpr le)
  · norm_num [spend,takeU,takeV,r,w,q]
    linarith only [mul_nonneg hv (sub_nonneg.mpr bit)]
  norm_num [spend,takeU,takeV,r,w,q]
  exact le_of_eq (by ring)

theorem spend_bound (b0 : Book t) (n : ℕ) (top : line b0 cw n≤1)
    (scale : ∀ i, Scale (b0.L i) h v b c) (touch : 1≤line b0 takeV n)
    (bit : v≤1) (cz : c=0) :
    (1-v)*line b0 (takeU 1) n + (1-c)*(line b0 (takeU 2) n+1) ≤
      1+N t*line b0 vr n := by
  have k : (1-v)*line b0 (takeU 1) n+(1-c)*(line b0 (takeU 2) n+line b0 takeV n)
      ≤line b0 spend n := by
    simp only [line,←sum_add_distrib,mul_sum]
    apply sum_le_sum
    intro z _
    exact spend_cell t (x:=b0.L z.1) (by rw [←b0.u];exact u_nn b0 _)
      (by rw [←b0.v];exact v_nn b0 _) (scale z.2) bit
  rw [spend_row,cz,sub_zero,one_mul] at k
  rw [cz,sub_zero,one_mul]
  omega

end Green28R42
