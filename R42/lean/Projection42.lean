import ProjectionEnds42
import IntegerNorm42
import Final41

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40 Green28R41
namespace Green28R42

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

theorem projection_impossible {U V D Q R P : ZP} {k b : ℤ}
    (u0 : U.coeff 0=1) (ud : U.coeff U.natDegree=1)
    (v0 : V.coeff 0=0) (vn : V≠0) (bv : BitsZ V)
    (vd : V.natDegree<U.natDegree)
    (rn : R≠0) (dn : D≠0) (dr : D*R=Q*Q) (r : (U-C k*V)*R=V*Q)
    (hp : P=D+C (k-1)*Q+C b*R) (pb : BitsZ P) (disc : (k-1)^2<4*b) : False := by
  obtain ⟨f,g,h,t,d,q,w,e⟩ := split_int dn dr
  have hn : h≠0 := by intro z;apply rn;rw [e,z,zero_mul]
  have tn : t≠0 := by intro z;apply rn;rw [e,z,mul_zero]
  have vf : V*f=t*(U-C k*V) := by
    apply mul_right_cancel₀ hn
    rw [e,q] at r
    convert r.symm using 1 <;> ring
  have vg : V*g=h*(U-C k*V) := by
    apply mul_right_cancel₀ tn
    rw [e,w] at r
    convert r.symm using 1 <;> ring
  have eq : f*h=t*g := q.symm.trans (w.trans (mul_comm _ _))
  rw [d,q,e,mul_comm h t] at hp
  let m := f.natDegree+g.natDegree+h.natDegree+t.natDegree
  have hf : f.natDegree≤m := by dsimp [m];omega
  have hg : g.natDegree≤m := by dsimp [m];omega
  have hh : h.natDegree≤m := by dsimp [m];omega
  have ht : t.natDegree≤m := by dsimp [m];omega
  obtain ⟨hx,hy,en,at1⟩ := projection_patch (k-1) b f g h t hf hg hh ht eq hp pb
  exact projection_ends b u0 ud v0 vn bv vd hg hh tn hn vf vg
    (integerNorm_columns (P:=P) disc (patchX b m f g h t) (patchY (k-1) m f g h t)
      hx hy en at1)

def projected (b : Book t) : ZP :=
  b.b.D-C t.k*b.b.Q+C (t.k-1)*b.b.Q+C (t.m+1)*b.b.R

theorem projected_coeff (b : Book t) (i : ℕ) :
    (projected b).coeff i=(b.L i).w-(b.L i).q+(b.L i).r := by
  simp only [projected,coeff_add,coeff_sub,coeff_C_mul,b.data,b.q,b.r,D]
  ring

theorem degrees (u : Input a A B) (ma : A.Monic) :
    u.b.b.U.coeff u.b.b.U.natDegree=1 ∧ u.b.b.V.natDegree<u.b.b.U.natDegree := by
  let d := A.natDegree-A.natTrailingDegree
  have h : A.natTrailingDegree≤A.natDegree :=
    le_natDegree_of_ne_zero (coeff_natTrailingDegree_ne_zero.mpr ma.ne_zero)
  have ad : A.coeff (d+A.natTrailingDegree)=1 := by
    rw [show d+A.natTrailingDegree=A.natDegree from Nat.sub_add_cancel h]
    exact ma
  have hit : (u.b.L d).u=1 ∧ (u.b.L d).v=0 := by
    rw [u.left,WeightA] at ad
    obtain ⟨x,y⟩ := uv u.b d
    rcases x with x|x <;> rcases y with y|y <;> rw [x,y] at ad ⊢ <;>
      push_cast at ad <;> first | exact ⟨rfl,rfl⟩ | linarith [u.pos,u.lt]
  have quiet (i : ℕ) (lt : d<i) : u.b.b.U.coeff i=0 ∧ u.b.b.V.coeff i=0 := by
    have z := coeff_eq_zero_of_natDegree_lt (p:=A)
      (show A.natDegree<i+A.natTrailingDegree by dsimp [d] at lt;omega)
    rw [u.left,WeightA] at z
    rw [u.b.u,u.b.v]
    obtain ⟨x,y⟩ := uv u.b i
    rcases x with x|x <;> rcases y with y|y <;> rw [x,y] at z ⊢ <;>
      push_cast at z <;> first | exact ⟨rfl,rfl⟩ | linarith [u.pos]
  have ud : u.b.b.U.coeff d=1 := (u.b.u d).trans hit.1
  have top : u.b.b.U.natDegree=d :=
    le_antisymm (natDegree_le_iff_coeff_eq_zero.mpr (fun i hi => (quiet i hi).1))
      (le_natDegree_of_ne_zero (by rw [ud];decide))
  rw [top]
  refine ⟨ud,?_⟩
  by_contra hv
  have nz : u.b.b.V.coeff u.b.b.V.natDegree≠0 := leadingCoeff_ne_zero.mpr (v_nonzero u.b)
  rcases (not_lt.mp hv).eq_or_lt with e|e
  · exact nz (by rw [←e,u.b.v,hit.2])
  exact nz (quiet _ e).2

theorem block (u : Input a A B) (ma : A.Monic)
    (pb : BitsZ (projected u.b)) (disc : (u.t.k-1)^2<4*(u.t.m+1)) : False := by
  obtain ⟨ud,vd⟩ := degrees u ma
  have v0 : u.b.b.V.coeff 0=0 := by rw [u.b.v,u.b.start];rfl
  have rn : u.b.b.R≠0 := by
    intro e
    have h := u.b.second.2
    rw [←u.b.r,e,coeff_zero] at h
    contradiction
  have dn : u.b.b.D-C u.t.k*u.b.b.Q≠0 := by
    intro e
    have h := congrArg (fun p : ZP => p.coeff 0) e
    simp [u.b.b.d,u.b.q,u.b.start,origin] at h
  have r : (u.b.b.U-C u.t.k*u.b.b.V)*u.b.b.R=u.b.b.V*u.b.b.Q := by
    rw [sub_mul,u.b.b.r,Green28R41.tail]
    ring
  exact projection_impossible u.b.b.u ud v0 (v_nonzero u.b)
    (fun i => by rw [u.b.v];exact (uv u.b i).2) vd rn dn (square u.b) r rfl pb disc

end Green28R42
