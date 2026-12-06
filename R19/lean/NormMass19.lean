import Coordinates19

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R18
namespace Green28R19

structure Counts (u w : ℝ) (h S : ℤ) where
  z : ℤ
  r : ℤ
  s : ℤ
  m : ℤ
  units : 2≤z
  copies_u : 2≤r
  copies_v : 2≤s
  copies_w : 2≤m
  mass : (S:ℝ)=((h:ℝ)+u)*((z:ℝ)+(r:ℝ)*u+(s:ℝ)*(1-u)+(m:ℝ)*w)

theorem actual_mass {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3)
    {w} (alpha : Alphabet (A.coeff t) w) (wt : w∈weightValues B)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w) :
    Nonempty (Counts (A.coeff t) w (units A).card (A*B).support.card) := by
  classical
  let u:=A.coeff t
  let S:=fracs B
  let n:=num S B.coeff
  have twice {x} (m : x∈weightValues B) : 2≤n x := by
    obtain ⟨j,jf,ej⟩:=mem_image.mp m
    have nx : x≠0 ∧ x≠1:=ej ▸ mem_fracs.mp jf
    obtain ⟨i,k,lt,ei,ek⟩:=three_values_repeat P three m
    exact one_lt_card.mpr ⟨i,mem_filter.mpr ⟨mem_fracs.mpr (ei ▸ nx),ei⟩,k,mem_filter.mpr ⟨mem_fracs.mpr (ek ▸ nx),ek⟩,lt.ne⟩
  obtain ⟨j,jf,ej⟩:=P.compensating
  have ru:=twice (mem_image.mpr ⟨j,jf,ej⟩)
  have rv:=twice (mem_image.mpr ⟨t,P.first_weight.1,P.first_weight.2.1⟩)
  have rw':=twice wt
  have big : 2≤(units B).card:=by
    have tpos:=P.ends.1
    have td:=le_natDegree_of_ne_zero (mem_fracs.mp P.first_weight.1).1
    exact one_lt_card.mpr ⟨0,mem_units.mpr P.b0,B.natDegree,mem_units.mpr P.mb.coeff_natDegree,by omega⟩
  have sc:=count_mass S B.coeff alpha (fun j hj=>Or.inr (Or.inr (all _ (mem_image_of_mem _ hj))))
  have no : n 1=0:=by
    by_contra nz
    obtain ⟨j,jm,eq⟩:=find_counted (Nat.pos_of_ne_zero nz)
    exact (mem_fracs.mp jm).2 eq
  change (∑ j∈S,B.coeff j)=(n 1:ℝ)+(n u:ℝ)*u+(n (1-u):ℝ)*(1-u)+(n w:ℝ)*w at sc
  rw [no,Nat.cast_zero,zero_add] at sc
  refine ⟨⟨(units B).card,n u,n (1-u),n w,by exact_mod_cast big,by exact_mod_cast ru,by exact_mod_cast rv,by exact_mod_cast rw',?_⟩⟩
  push_cast
  rw [binary_mass P.bits,eval_mul,eval_weights A,P.sole,sum_singleton,eval_weights B,sc]
  dsimp [u]
  ring

def Counts.J {u w h S} (C : Counts u w h S) (c : ℤ) := C.s-C.r-c*C.m

theorem norm_mass {u w h S} (C : Counts u w h S) (irr : NoRat u) {T N a c : ℤ}
    (q : u^2=(T:ℝ)*u-N) (co : w=(a:ℝ)+(c:ℝ)*u) :
    C.z+C.s+a*C.m=C.J c*(h+T) ∧ S=C.J c*(h^2+h*T+N) := by
  let D:=C.z+C.s+a*C.m
  let J:=C.J c
  have mass : (S:ℝ)=((h:ℝ)+u)*((D:ℝ)-(J:ℝ)*u) := by
    dsimp [D,J,Counts.J]
    rw [C.mass]
    congr 1
    have eq:=congrArg (fun x:ℝ=>(C.m:ℝ)*x) co
    dsimp only at eq
    push_cast
    nlinarith only [eq]
  have scaled:=congrArg (fun x:ℝ=>(J:ℝ)*x) q
  dsimp only at scaled
  have both:=affine_int irr (a:=h*D+J*N) (b:=D-J*(h+T)) (d:=S) (e:=0)
    (by push_cast;nlinarith only [mass,scaled])
  have d : D=J*(h+T):=by linarith only [both.2]
  refine ⟨d,?_⟩
  have ec:=both.1
  rw [d] at ec
  change S=J*_
  nlinarith only [ec]

private theorem integer_bound (h S J D : ℤ) (h6 : 6≤h) (d4 : 4≤D)
    (twice : h+2≤2*D) (budget : 6≤J*D) (large : J=1 → 8≤h)
    (Smin : J*(h*D-1)≤S) : h*(h+2)≤2*(S+1) ∧ 46≤S := by
  have pos : 1≤J:=by
    by_contra! non
    have bad:=mul_nonpos_of_nonpos_of_nonneg (show J≤0 by omega) (show 0≤D by omega)
    omega
  have hd:=mul_le_mul_of_nonneg_right h6 (show 0≤D by omega)
  have value : 23≤h*D-1:=by linarith only [hd,d4]
  have low:=mul_le_mul_of_nonneg_right pos (show 0≤h*D-1 by omega)
  have hge:=mul_le_mul_of_nonneg_left twice (show 0≤h by omega)
  constructor
  · nlinarith only [hge,Smin,low]
  · by_cases one : J=1
    · have largeh:=large one
      rw [one,one_mul] at budget Smin
      have mult:=mul_le_mul_of_nonneg_right largeh (show 0≤D by omega)
      linarith only [mult,budget,Smin]
    · have double:=mul_le_mul_of_nonneg_right (show 2≤J by omega) (show 0≤h*D-1 by omega)
      nlinarith only [value,double,Smin]

theorem support_estimates {u w h S} (C : Counts u w h S) (alpha : Alphabet u w) (f : Family)
    (match_ : Family.Matches u w f) (two : 2*(f.width:ℤ)≤h) : h*(h+2)≤2*(S+1) ∧ 46≤S := by
  have zz:=C.units;have rr:=C.copies_u;have ss:=C.copies_v;have mm:=C.copies_w
  cases f with
  | first K =>
    obtain ⟨k2,q,co⟩:=match_
    obtain ⟨mass,size⟩:=norm_mass C alpha.irr (T:=-(K:ℤ)) (N:=-1) (a:=1) (c:=-(K:ℤ))
      (by push_cast;nlinarith only [q]) (by push_cast;nlinarith only [q,co])
    let D:=h-(K:ℤ);let J:=C.J (-(K:ℤ))
    have mf : J*D=C.z+C.s+C.m:=by dsimp [J,D];nlinarith only [mass]
    have eq : S=J*(h*D-1):=by dsimp [J,D];nlinarith only [size]
    simp only [Family.width,Nat.cast_add,Nat.cast_one] at two
    have hd : h=D+K:=by dsimp [D];ring
    apply integer_bound h S J D (by omega) (by omega) (by omega) (by omega) ?_ eq.ge
    intro one;rw [one,one_mul] at mf;omega
  | second K =>
    obtain ⟨k2,q,co⟩:=match_
    obtain ⟨mass,size⟩:=norm_mass C alpha.irr (T:=1-(K:ℤ)) (N:=1-(K:ℤ)) (a:=1-(K:ℤ)) (c:=(K:ℤ))
      (by push_cast;nlinarith only [q]) (by push_cast;nlinarith only [q,co])
    let D:=h-(K:ℤ);let J:=C.J (K:ℤ)
    have jdef : J=C.s-C.r-(K:ℤ)*C.m:=rfl
    change C.z+C.s+_ = J*_ at mass
    have mf : J*D=C.z+C.r+C.m:=by dsimp only [D];nlinarith only [mass,jdef]
    have eq : S=J*((h+1)*D+1):=by dsimp [J,D];nlinarith only [size]
    simp only [Family.width,Nat.cast_add,Nat.cast_one] at two
    have hd : h=D+K:=by dsimp [D];ring
    have jp : 0≤J:=by
      by_contra! neg
      have bad:=mul_nonpos_of_nonpos_of_nonneg neg.le (show 0≤D by omega)
      omega
    apply integer_bound h S J D (by omega) (by omega) (by omega) (by omega) ?_ ?_
    · intro one;rw [one,one_mul] at mf;omega
    · rw [eq];apply mul_le_mul_of_nonneg_left _ jp;nlinarith only [show 0≤D by omega]
  | golden =>
    obtain ⟨q,co⟩:=match_
    obtain ⟨mass,size⟩:=norm_mass C alpha.irr (T:=-1) (N:=-1) (a:=2) (c:=-3)
      (by push_cast;nlinarith only [q]) (by push_cast;nlinarith only [q,co])
    change (2:ℤ)*3≤h at two
    let J:=C.J (-3)
    have mf : J*(h-1)=C.z+C.s+2*C.m:=by dsimp [J];nlinarith only [mass]
    have eq : S=J*(h*(h-1)-1):=by dsimp [J];nlinarith only [size]
    apply integer_bound h S J (h-1) (by omega) (by omega) (by omega) (by omega) ?_ eq.ge
    intro one;rw [one,one_mul] at mf;omega
end Green28R19
