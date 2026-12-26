import Reflect104
noncomputable section
open Polynomial Finset G103.Poly
namespace G104
variable {a : ℝ} {t m l : ℤ} {U V F R W H : ZP} {A B : RP} {p i j n D : ℕ}

def NN (A : RP) := ∀ i, 0≤A.coeff i
theorem cap (h : Bin A) (i : ℕ) : A.coeff i ≤ 1 := by rcases h i with h|h <;> linarith
theorem pair_le (ha : NN A) (hb : NN B) (i j : ℕ) :
    A.coeff i * B.coeff j ≤ (A*B).coeff (i+j) := by
  rw [coeff_mul]
  exact single_le_sum (f:=fun p : ℕ×ℕ => A.coeff p.1*B.coeff p.2)
    (fun p _ => mul_nonneg (ha _) (hb _)) (mem_antidiagonal.mpr rfl : (i,j)∈antidiagonal (i+j))

theorem saturated (ha : NN A) (hb : NN B) (bin : Bin (A*B))
    {x y s r : ℕ} (eq : x+y=s+r) (ne : x≠s)
    (hx : A.coeff x=1) (hy : B.coeff y=1) (hs : 0<A.coeff s) (hr : 0<B.coeff r) : False := by
  have n : (x,y)≠(s,r) := fun h => ne (congrArg Prod.fst h)
  have sub : ({(x,y),(s,r)} : Finset (ℕ×ℕ)) ⊆ antidiagonal (s+r) := by
    intro p h
    simp only [mem_insert,mem_singleton] at h
    rcases h with rfl|rfl <;> apply mem_antidiagonal.mpr <;> first | exact eq | rfl
  have l := sum_le_sum_of_subset_of_nonneg
    (f:=fun p : ℕ×ℕ => A.coeff p.1*B.coeff p.2) sub
    (fun p _ _ => mul_nonneg (ha _) (hb _))
  have c := cap bin (s+r)
  rw [coeff_mul] at c
  rw [sum_insert (by simpa using n),sum_singleton] at l
  simp only [hx,hy,one_mul] at l
  linarith only [l,c,mul_pos hs hr]

theorem bitNN (hu : Bits U) : NN (liftR U) := by
  intro i
  rw [lift_coeff]
  rcases hu i with x|x <;> simp [x]
theorem realAct (a : ℝ) (U V : ZP) (i : ℕ) :
    (act a U V).coeff i=(U.coeff i:ℝ)+a*V.coeff i := by
  rw [act,coeff_add,coeff_C_mul,lift_coeff,lift_coeff]
theorem actNN (pa : 0<a) (hu : Bits U) (hv : Bits V) : NN (act a U V) := by
  intro i
  rw [act,coeff_add,coeff_C_mul]
  exact add_nonneg (bitNN hu i) (mul_nonneg pa.le (bitNN hv i))

theorem actPos (pa : 0<a) (hu : Bits U) (hv : Bits V)
    (e : U.coeff i ≠ 0 ∨ V.coeff i ≠ 0) : 0<(act a U V).coeff i := by
  rw [realAct]
  rcases hu i with u|u <;> rcases hv i with v|v <;> simp [u,v] at * <;> linarith

structure Input (a : ℝ) (U V : ZP) (B : RP) : Prop where
  pos : 0<a
  lt : a<1
  hu : Bits U
  hv : Bits V
  nv : V≠0
  dv : V.natDegree < U.natDegree
  u : U.coeff 0=1
  v : V.coeff 0=0
  hb : NN B
  b : B.coeff 0=1
  bin : Bin (act a U V*B)

namespace Input
variable (c : Input a U V B)
include c
theorem am : NN (act a U V) := actNN c.pos c.hu c.hv
theorem a0 : (act a U V).coeff 0=1 := by simp [realAct,c.u,c.v]
theorem bound (i : ℕ) : B.coeff i≤1 := by
  have h := (pair_le c.am c.hb 0 i).trans (cap c.bin _)
  rwa [c.a0,one_mul] at h
theorem block (h : 0<B.coeff n) (ij : i≤n) (ip : 0<i) (e : B.coeff (n-i)=1) :
    U.coeff i=0 := by
  by_contra hi
  exact saturated c.am c.hb c.bin (show i+(n-i)=0+n by omega) ip.ne'
    (by rw [realAct,(c.hu _).resolve_left hi,Int.cast_one]
        have hh := (pair_le c.am c.hb i 0).trans (cap c.bin _)
        rw [c.b,mul_one,realAct,(c.hu _).resolve_left hi,Int.cast_one] at hh
        rcases c.hv i with e|e <;> simp [e] at hh ⊢ <;> linarith [c.pos])
    e (by rw [c.a0];exact one_pos) h

theorem opposite (d : Twin t m l a U V F B p)
    (h : 0<B.coeff n) (ij : i≤n) (ip : 0<i) (e : B.coeff (n-i)=1) :
    d.R.coeff i=0 ∧ d.W.coeff i=0 := by
  by_contra! ne
  have nz : d.R.coeff i≠0 ∨ d.W.coeff i≠0 := or_iff_not_imp_left.mpr (fun nn => ne (not_ne_iff.mp nn))
  have top : i≤U.natDegree := by
    rcases nz with z|z
    · exact (le_natDegree_of_ne_zero z).trans d.dr
    · exact (le_natDegree_of_ne_zero z).trans d.dw
  have br : Bits (reflect U.natDegree d.R) := fun j => by rw [coeff_reflect];apply d.br
  have bw : Bits (reflect U.natDegree d.W) := fun j => by rw [coeff_reflect];apply d.bw
  apply saturated (actNN c.pos br bw) c.hb d.flip
    (show U.natDegree+(n-i)=(U.natDegree-i)+n by omega) (by omega) _ e _ h
  · rw [realAct,coeff_reflect,coeff_reflect,revAt_le le_rfl,Nat.sub_self,d.r0,d.w0];norm_num
  · rw [realAct,coeff_reflect,coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self top,
        ← realAct]
    exact actPos c.pos d.br d.bw nz

theorem front (d : Twin t m l a U V F B p) (i : ℕ) (hi : i≤U.natDegree)
    (e : 0<B.coeff i) (pos : 0<i) : d.R.coeff i=0 ∧ d.W.coeff i=0 :=
  c.opposite d e le_rfl pos (by rw [Nat.sub_self];exact c.b)
end Input
end G104
