import Columns103
import Balance103
noncomputable section
open Polynomial Finset G103.Algebra
namespace G103.Poly
variable {U V F : ZP}

theorem sum_bits (h : Bits F) : F.eval 1 = F.support.card := by
  rw [eval_eq_sum,sum_def]
  calc
    _ = ∑ _i ∈ F.support, (1:ℤ) := by
      refine Finset.sum_congr rfl ?_
      intro i hi
      rw [(h i).resolve_left (mem_support_iff.mp hi),one_pow,one_mul]
    _ = _ := by simp

theorem norm_flip {L T : ZP} (t : T.natDegree ≤ L.natDegree)
    (p : reflect L.natDegree L=L) :
    reflect (3*L.natDegree) (N L T) = N L (reflect L.natDegree T) := by
  have v : (T^2).natDegree ≤ 2*L.natDegree := by rw [natDegree_pow];exact Nat.mul_le_mul_left _ t
  have e : reflect (3*L.natDegree) (L*T^2) = L*(reflect L.natDegree T)^2 := by
    rw [show 3*L.natDegree=L.natDegree+2*L.natDegree by omega,
        reflect_mul _ _ le_rfl v,pow_flip _ t,p]
  rw [N,reflect_add,reflect_add,e,pow_flip _ le_rfl,pow_flip _ t,p];rfl

theorem norm_deg {L T : ZP} (t : T.natDegree ≤ L.natDegree) : (N L T).natDegree ≤ 3*L.natDegree := by
  have d := natDegree_mul_le (p:=L) (q:=T^2)
  rw [natDegree_pow] at d
  exact natDegree_add_le_of_degree_le
    (natDegree_add_le_of_degree_le (by rw [natDegree_pow]) (by omega)) (by rw [natDegree_pow];omega)

theorem factored (G L T R E : ZP) {p : Exp} (hp : p.1+p.2 ≤ 3) :
    N (G*L) (G*T) * (mono L T R 3 p * E) =
    (N L T * E) * mono (G*L) (G*T) (G*R) 3 p := by
  have t : G^(3-(p.1+p.2))*G^p.1*G^p.2 = G^3 := by
    rw [← pow_add,←pow_add, Nat.add_assoc,Nat.sub_add_cancel hp]
  have e : mono (G*L) (G*T) (G*R) 3 p = G^3*mono L T R 3 p := by
    rw [←t]
    simp only [mono,mul_pow];ring
  rw [e];unfold N;ring

namespace Split
variable (s : Split U V F)
theorem scaled {p : Exp} (hp : p ∈ exps) :
    N U V * s.column p = F * mono U V (W (U:=U) (V:=V)) 3 p := by
  have aux (U' V' W' F' : ZP) (u : U'=s.G*s.L) (v : V'=s.G*s.T) (w : W'=s.G*s.R)
      (f : F'=N s.L s.T*s.E) :
      N U' V' * s.column p = F' * mono U' V' W' 3 p := by
    rw [u,v,w,f]
    exact factored _ _ _ _ _ (valid_deg hp)
  exact aux U V _ F s.u s.v s.w_eq s.f

theorem row_c (i : ℕ) : (s.ten i).c = F.coeff i := by
  have e := s.f
  have z : s.column (0,0)+s.column (2,0)+s.column (3,0)=F := by
    refine Eq.trans ?_ e.symm
    norm_num [column,mono,N];ring
  have w := congrArg (fun P : ZP => P.coeff i) z
  simp only [coeff_add] at w
  exact w

theorem row_h (hf : Bits F) (i : ℕ) : (s.ten i).h=0 ∨ (s.ten i).h=1 := by
  have e : Bits (N s.L s.T*s.E) := s.f ▸ hf
  have bits := flip_bits (norm_deg s.degT) (le_refl s.E.natDegree) e
  rw [norm_flip s.degT s.palL] at bits
  have z : s.column (0,0)+s.column (0,2)+s.column (0,3)=N s.L s.R*s.E := by
    norm_num [column,mono,N];ring
  have h := bits i
  change (N s.L s.R*s.E).coeff i=0 ∨ (N s.L s.R*s.E).coeff i=1 at h
  rw [←z,coeff_add,coeff_add] at h
  exact h

def mass (U V F : ZP) : ℝ := ((F.eval 1:ℤ):ℝ) / ((N U V).eval 1:ℤ)

theorem sum_cols (hu : Bits U) (hv : Bits V) (dv : V.natDegree < U.natDegree)
    (hn : (((N U V).eval 1:ℤ):ℝ) ≠ 0) (p : Exp) (hp : p ∈ exps) :
    ∑ i ∈ range (s.width+1), s.entry i p =
      mass U V F * mon U.support.card V.support.card p := by
  have z := congrArg (fun P : ZP => P.eval 1) (s.scaled hp)
  change (N U V*s.column p).eval 1 = (F*mono U V (reflect U.natDegree V) 3 p).eval 1 at z
  rw [eval_mul,eval_mul,mono,eval_mul,eval_mul,eval_pow,eval_pow,eval_pow,eval_flip dv.le,
    sum_bits hu,sum_bits hv] at z
  unfold entry
  rw [←Int.cast_sum,sum_coeff (s.bounded hp),mass,div_mul_eq_mul_div,eq_div_iff hn,mul_comm]
  unfold mon
  rw [pow_add,← mul_assoc ((_ : ℝ) ^ (3 - (p.1+p.2))) _ _]
  exact_mod_cast z
end Split
end G103.Poly
