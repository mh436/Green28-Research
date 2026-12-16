import Chain32
import Rigidity32

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29 Green28R30
open FiniteDimensional
namespace Green28R32

theorem rename_row {B : Poly} {k i j : ℕ} (e : B.coeff i=B.coeff j) :
    (band B k).coeff i=(band B k).coeff j := by
  rw [band,read_remap,read_remap,e]

theorem three_terms {A B U V J : Poly} {p l j k : ℕ}
    (H : Normalized A B) (L : Line A U V p) (tight : Tight B)
    (fl : Fresh B l) (fj : Fresh B j) (fk : Fresh B k)
    (dj : l+p=j) (dk : j+p=k) (last : ∀ i, Fresh B i → i≤k)
    (early : Below J l) (empty : ∀ i, B.coeff i=0 → J.coeff i=0)
    (const : ∀ i t, B.coeff i=B.coeff t → J.coeff i=J.coeff t) :
    J=C (J.coeff l)*band B l+C (J.coeff j)*band B j+C (J.coeff k)*band B k := by
  have pos:=L.pos
  have lj : B.coeff l≠B.coeff j:=fj.2 _ (by omega)
  have lk : B.coeff l≠B.coeff k:=fk.2 _ (by omega)
  have jk : B.coeff j≠B.coeff k:=fk.2 _ (by omega)
  ext i
  rw [coeff_add,coeff_add,coeff_C_mul,coeff_C_mul,coeff_C_mul]
  by_cases z : B.coeff i=0
  · rw [empty i z,band_read fl,band_read fj,band_read fk,z,
        if_neg fl.1.symm,if_neg fj.1.symm,if_neg fk.1.symm];ring
  obtain ⟨t,_,ft,e⟩:=first_index z
  rw [const _ _ e.symm,band_read fl,band_read fj,band_read fk,←e]
  by_cases he : t=k
  · subst t
    rw [if_neg lk.symm,if_neg jk.symm,if_pos rfl];ring
  have td:=(fresh_chain H L tight ft).1
  have le : t≤j:=by
    have :=consecutive td (fresh_chain H L tight fk).1 (lt_of_le_of_ne (last _ ft) he)
    omega
  rcases le.eq_or_lt with eq|lt
  · subst t
    rw [if_neg lj.symm,if_pos rfl,if_neg jk];ring
  have sub : t≤l:=by
    have :=consecutive td (fresh_chain H L tight fj).1 lt
    omega
  rcases sub.eq_or_lt with eq|lo
  · subst t
    rw [if_pos rfl,if_neg lj,if_neg lk];ring
  rw [early t lo,if_neg (fl.2 _ lo),if_neg (fj.2 _ lt),if_neg (fk.2 _ (by omega))];ring

theorem last_three {A B U V : Poly} {p : ℕ}
    (H : Normalized A B) (L : Line A U V p) (tight : Tight B)
    (many : 2≤(weightValues B).card) :
    Fresh B p ∧ ∃ l j k : ℕ, Fresh B l ∧ Fresh B j ∧ Fresh B k ∧ l+p=j ∧ j+p=k ∧
    ∃ u v w : ℝ, U*band B k=V*(band B j+C u*band B k) ∧
      U*band B j=V*(band B l+C v*band B j+C w*band B k) := by
  obtain ⟨k,fk,lt,last⟩:=latest H L tight many
  obtain ⟨_,fj,J,eJ,rJ⟩:=previous H L tight fk (by omega)
  obtain ⟨ple,fl,I,eI,rI⟩:=previous H L tight fj (by omega)
  let j:=k-p
  let l:=j-p
  have jl : l+p=j:=Nat.sub_add_cancel ple
  have kj : j+p=k:=Nat.sub_add_cancel lt.le
  have sub : l<j:=by have :=L.pos;omega
  have jform:=three_terms H L tight fl fj fk jl kj last
    (show Below J l from fun t h=>rJ.early _ (lt_trans h sub)) rJ.empty rJ.constant
  rw [rJ.early _ sub,rJ.top,map_zero,map_one,zero_mul,zero_add,one_mul] at jform
  have iform:=three_terms H L tight fl fj fk jl kj last rI.early rI.empty rI.constant
  rw [rI.top,map_one,one_mul] at iform
  exact ⟨(fresh_chain H L tight fk).2 (by omega),l,j,k,fl,fj,fk,jl,kj,
    J.coeff k,I.coeff j,I.coeff k,eJ.trans (congrArg (V*·) jform),eI.trans (congrArg (V*·) iform)⟩

theorem unshift {B : Poly} {k : ℕ} (fk : Fresh B k) :
    ∃ f : Poly, band B k=X^k*f ∧ f.coeff 0=1 ∧ Binary f := by
  obtain ⟨low,one,bits⟩:=band_first fk
  obtain ⟨f,eq⟩:=X_pow_dvd_iff.mpr low
  rw [eq,coeff_X_pow_mul',if_pos le_rfl,Nat.sub_self] at one
  refine ⟨f,eq,one,fun i=>?_⟩
  have b:=bits (k+i)
  rwa [eq,shift_read] at b

theorem pull_apart {B P Q : Poly} {i j p : ℕ} (fi : Fresh B i) (fj : Fresh B j)
    (pos : 0<p) (e : i+p=j) (a : band B i=X^i*P) (b : band B j=X^j*Q) :
    Apart P (X^p*Q) := by
  intro t
  have h:=separate_bands fi fj (by omega) (i+t)
  rw [a,b,←e,pow_add,mul_assoc,shift_read,shift_read] at h
  exact h

end Green28R32
