import Closed103
/- Realise a table with integer multiplicities as a finite array on ℕ.
   The weighted sums avoid unrolling a large index set during reduction. -/
namespace G103.Algebra.Table109
open Finset
abbrev Row := ℕ × Col
abbrev Block := List Row
variable {a : ℝ} {m k n : ℕ}

def coord (v : Col) : Exp → ℤ
| (0,0) => v.z
| (1,0) => v.u
| (0,1) => v.v
| (2,0) => v.s
| (1,1) => v.t
| (0,2) => v.r
| (3,0) => v.l
| (2,1) => v.k
| (1,2) => v.o
| (0,3) => v.j
| _ => 0

noncomputable def read (v : Col) (u : Exp) : ℝ := coord v u
theorem vec (v : Col) : v.vec = exps.map (read v) := by rfl

def isum (p : Col → ℤ) : Block → ℤ
| [] => 0
| (n,v)::vs => n * p v + isum p vs

theorem expand (b : Block) :
    ∃ (n : ℕ) (v : ℕ → Col),
      (∀ i ∈ range n, ∃ r ∈ b, v i = r.2) ∧
      (∀ p : Col → ℤ, ∑ i ∈ range n, (p (v i) : ℝ) = (isum p b : ℝ)) := by
  induction b with
  | nil =>
    refine ⟨0,fun _ => ⟨0,0,0,0,0,0,0,0,0,0⟩,?_,?_⟩ <;> simp [isum]
  | cons r rs ih =>
    obtain ⟨c,x⟩ := r
    obtain ⟨n,v,member,value⟩ := ih
    let w : ℕ → Col := fun i => if i < n then v i else x
    refine ⟨n+c,w,?_,?_⟩
    · intro i hi
      by_cases s : i<n
      · obtain ⟨z,hz,he⟩ := member i (mem_range.mpr s)
        exact ⟨z, List.mem_cons_of_mem _ hz, (if_pos s).trans he⟩
      · exact ⟨(c,x),List.mem_cons_self _ _,if_neg s⟩
    intro p
    rw [sum_range_add]
    have one : ∑ i ∈ range n, (p (w i) : ℝ) = (isum p rs : ℝ) := by
      rw [←value p]
      refine sum_congr rfl (fun i hi => ?_)
      rw [show w i = v i from if_pos (mem_range.mp hi)]
    have two : ∑ j ∈ range c, (p (w (n+j)) : ℝ) = (c:ℝ)*(p x:ℝ) := by
      have z : ∀ j, w (n+j) = x := fun j => if_neg (by omega)
      simp [z]
    rw [one,two,isum]
    push_cast
    ring

def yy (v : Col) : K := ⟨v.u+v.l,-v.s,v.l⟩
def ww (v : Col) : K := ⟨v.v+v.k,-v.t,v.k⟩
theorem eval_y (v : Col) (a : ℝ) : (yy v).val a = v.y a := by
  simp [yy,K.val,Col.y];ring
theorem eval_w (v : Col) (a : ℝ) : (ww v).val a = v.w a := by
  simp [ww,K.val,Col.w];ring
def good (v : Col) : Bool :=
  decide (v.c=0 ∨ v.c=1) && decide (v.h=0 ∨ v.h=1) && (yy v).ok &&
  ((K.inv.times (K.ofZ v.c)).sub (yy v)).ok && (ww v).ok &&
  (((K.ofZ 3).times K.inv).sub ((K.ofZ 2).times (ww v))).ok
theorem of_good (ha : Root a) (v : Col) (chk : good v=true) (cap : Bool) :
    v.Good a cap := by
  simp only [good,Bool.and_eq_true,decide_eq_true_eq] at chk
  rcases chk with ⟨⟨⟨⟨⟨c,h⟩,yl⟩,yh⟩,wl⟩,wh⟩
  have Y := K.cert ha yl
  have Z := K.cert ha yh
  have W := K.cert ha wl
  have H := K.cert ha wh
  simp only [K.v_sub,K.v_times ha,eval_y,eval_w,K.v_ofZ,K.v_inv] at Y Z W H
  refine ⟨c,h,Y,sub_nonneg.mp Z,W,?_⟩
  intro _
  norm_num at H
  exact H

def total (m k : ℕ) (u : Exp) : ℤ :=
  (m:ℤ)^(3-(u.1+u.2))*(k:ℤ)^(u.1+u.2)
def entry (B : Block) (u v : Exp) :=
  isum (fun z => coord z u * coord z v) B
def line (m k : ℕ) (d : ℤ) (G : Exp → ℤ) (B : Block) (u : Exp) : Bool :=
  decide (isum (fun z => coord z u) B = d * total m k u) &&
  exps.all fun v => decide (entry B u v = G (key u v))

theorem realise (ha : Root a) {d : ℤ} {G : Exp → ℤ} {B : Block}
    (pos : 0<d) (rows : B.all (fun x => good x.2)=true)
    (balance : exps.all (line m k d G B) = true) :
    ∃ A : ArrayProof a m k ℕ, ∀ i ∈ A.T, 2 * (A.D i).w a ≤ 3*(1+a^2) := by
  obtain ⟨n,v,member,value⟩ := expand B
  have row (i : ℕ) (hi : i ∈ range n) (cap : Bool) : (v i).Good a cap := by
    obtain ⟨r,h,eq⟩ := member i hi
    rw [eq]
    exact of_good ha _ (List.all_eq_true.mp rows r h) cap
  have pair (u : Exp) (hu : u ∈ exps) := List.all_eq_true.mp balance u hu
  have tot : ∀ u ∈ exps, ∑ i ∈ range n, read (v i) u = (d:ℝ)*mon m k u := by
    intro u hu
    have z := pair u hu
    simp only [line,Bool.and_eq_true,decide_eq_true_eq] at z
    simpa only [read,z.1,total,Int.cast_mul,Int.cast_pow,Int.cast_natCast,mon] using
      value (fun x => coord x u)
  have cols : products (range n) (fun i => read (v i)) (fun p => (G p:ℝ)) exps := by
    intro u hu w hw
    have z := pair u hu
    simp only [line,Bool.and_eq_true] at z
    have eq := of_decide_eq_true (List.all_eq_true.mp z.2 w hw)
    change ∑ i ∈ range n, read (v i) u * read (v i) w = (G (key u w):ℝ)
    rw [←eq]
    simpa only [read,entry,Int.cast_mul] using value (fun x => coord x u * coord x w)
  refine ⟨⟨range n,v,fun i => read (v i),fun p => (G p:ℝ),d,by exact_mod_cast pos,
    fun i hi => row i hi _,fun i _ => vec _,tot,cols⟩,?_⟩
  exact fun i hi => (row i hi true).Whigh rfl

end G103.Algebra.Table109
