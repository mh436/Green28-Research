import Coordinates19

noncomputable section
open Finset Green28R18 Green28R19
namespace Green28R20

def traceConstant (N a b : ℤ) := a*(a-1)-N*b^2
def traceSlope (T a b : ℤ) := (2*a-1)*b+T*b^2
def traceDefect (T N a b : ℤ) := 2*traceConstant N a b+T*traceSlope T a b

theorem twice_trace (T N a b : ℤ) :
    2*traceDefect T N a b=(2*a+T*b-1)^2+b^2*(T^2-4*N)-1 := by
  unfold traceDefect traceConstant traceSlope
  ring

theorem trace_scalar {T N : ℤ} (disc : 1<T^2-4*N) (a b : ℤ) :
    0≤traceDefect T N a b ∧ (traceDefect T N a b=0 → b=0 ∧ (a=0 ∨ a=1)) := by
  by_cases z : b=0
  · subst b
    have form : traceDefect T N a 0=2*(a*(a-1)) := by unfold traceDefect traceConstant traceSlope;ring
    have pos : 0≤a*(a-1):=by
      by_cases small : a≤0
      · exact mul_nonneg_of_nonpos_of_nonpos small (by omega)
      · exact mul_nonneg (by omega) (by omega)
    rw [form]
    refine ⟨by omega,?_⟩
    intro hz
    have zero : a*(a-1)=0:=by omega
    exact ⟨rfl,(mul_eq_zero.mp zero).imp_right (fun e=>by omega)⟩
  · have bs : 0<b^2:=sq_pos_of_ne_zero z
    have mul:=mul_le_mul_of_nonneg_left (show 2≤T^2-4*N by omega) bs.le
    have tr:=twice_trace T N a b
    have sq:=(sq_nonneg (2*a+T*b-1))
    have pf : 0<traceDefect T N a b:=by omega
    exact ⟨pf.le,fun zero=>(pf.ne' zero).elim⟩

theorem quadratic_trace_rigid {ι : Type*} (s : Finset ι) (g : ι→ℝ) {u : ℝ} (irr : NoRat u)
    {T N : ℤ} (quad : u^2=(T:ℝ)*u-N) (disc : 1<T^2-4*N)
    (intg : ∀ i∈s,∃ a b : ℤ,g i=(a:ℝ)+(b:ℝ)*u)
    (zero : (∑ i∈s,g i*(g i-1))=0) : ∀ i∈s,g i=0 ∨ g i=1 := by
  classical
  have total (i : ι) : ∃ a b : ℤ,i∈s → g i=(a:ℝ)+(b:ℝ)*u := by
    by_cases h : i∈s
    · obtain ⟨a,b,e⟩:=intg i h
      exact ⟨a,b,fun _=>e⟩
    · exact ⟨0,0,fun m=>(h m).elim⟩
  choose a b rep using total
  let p (i) := traceConstant N (a i) (b i)
  let d (i) := traceSlope T (a i) (b i)
  have coeff (i) (m : i∈s) : g i*(g i-1)=(p i:ℝ)+(d i:ℝ)*u := by
    rw [rep i m]
    dsimp [p,d,traceConstant,traceSlope]
    push_cast
    have sq:=congrArg (fun x:ℝ=>(b i:ℝ)^2*x) quad
    dsimp only at sq
    nlinarith only [sq]
  have sums : ((∑ i∈s,p i : ℤ):ℝ)+((∑ i∈s,d i : ℤ):ℝ)*u=0 := by
    push_cast
    rw [sum_mul,←sum_add_distrib,←sum_congr rfl coeff,zero]
  have both:=affine_int irr (a:=∑ i∈s,p i) (b:=∑ i∈s,d i) (d:=0) (e:=0) (by simpa using sums)
  have tr : (∑ i∈s,traceDefect T N (a i) (b i))=0 := by
    change (∑ i∈s,(2*p i+T*d i))=0
    rw [sum_add_distrib,←mul_sum,←mul_sum,both.1,both.2]
    simp
  have each:=(sum_eq_zero_iff_of_nonneg (fun i (_ : i∈s)=>(trace_scalar disc (a i) (b i)).1)).mp tr
  intro i hi
  obtain ⟨bz,az⟩:=(trace_scalar disc (a i) (b i)).2 (each i hi)
  rw [rep i hi,bz]
  rcases az with e|e <;> simp [e]

end Green28R20
