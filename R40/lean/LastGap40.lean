import GapLate40

noncomputable section
open Green28R34 Green28R38
namespace Green28R40
variable {t : Row}

theorem gap_four_three (mh : t.m=3) (kh : t.k= -1) : Gap t [1,0,1,0] := by
  rintro (_|⟨u,_|⟨w,_|⟨y,_|⟨x,_|⟨_,_⟩⟩⟩⟩⟩) len <;> try simp at len
  intro past z d now ex
  simp only [Past,Now,Peek,dot,T,D,one_mul,zero_mul,zero_add,add_zero] at past now ex
  obtain ⟨lu,⟨ur,uq⟩,lw,⟨wr,wq⟩,ly,⟨yr,yq⟩,lx,⟨xr,xq⟩,_⟩ := past
  obtain ⟨zr,zq⟩ := now
  simp only [xr,xq,mul_zero,add_zero,sub_zero] at yr yq
  simp only [yr,yq,mul_zero,add_zero,sub_zero] at wr wq
  rw [wr,wq,xr,xq,kh] at ur
  rw [wr,xr,mh] at uq
  rw [zq,zr,ur,uq,wr,wq,yr,yq,kh,mh] at ex
  have h : digit (2*d+(u.w-w.w+2*x.w)) := by
    convert ex using 1
    ring
  apply trap _ h
  rcases lx.zero xr xq with x0|x1
  · rw [x0] at yq wr ur uq ⊢
    rcases ly.zero yr yq with y0|y1
    · rw [y0] at wq ur
      rcases lw.zero wr wq with w0|w1
      · rw [w0] at uq ⊢
        norm_num at ur uq
        simpa using lu.zero ur uq
      · rw [w1] at uq ⊢
        norm_num at ur uq
        rw [lu.touch ur uq]
        norm_num [digit]
    · rw [y1] at wq ur
      rw [lw.touch wr wq] at uq ⊢
      norm_num at ur uq
      rw [lu.one ur uq]
      norm_num [digit]
  · rw [x1] at yq wr ur uq ⊢
    rw [ly.touch yr yq] at wq ur
    rw [lw.one wr wq] at uq ⊢
    norm_num at ur uq
    rw [lu.neg ur uq]
    norm_num [digit]

def HalfStop (b : Book t) : Prop :=
  t.m=2 → t.k= -1 → ∀ i, 0<i → (b.L i).r=0 → (b.L i).q= -1 → (b.L i).v=0


theorem halfStop {a : ℝ} {A B : Green28.Poly} (b : Book t) (rel : Cubic t a) (neg : t.l<0)
    (pos : 0<a) (lt : a<1)
    (la : ∀ i,A.coeff i=WeightA a (b.L i)) (lb : ∀ i,B.coeff i=WeightB a (b.L i))
    (a0 : A.coeff 0=1) (b0 : B.coeff 0=1) (ha : Green28.Nonneg A) (hb : Green28.Nonneg B)
    (bits : Green28.Binary (A*B)) : HalfStop b := by
  intro m k i hi r q
  have big : 1<2*a := by
    unfold Cubic at rel
    rw [m,k] at rel
    push_cast at rel
    have ll : (t.l:ℝ)≤-1 := by exact_mod_cast (show t.l≤-1 by omega)
    linarith [mul_pos (sq_pos_of_pos pos) (sub_pos.mpr lt)]
  have z := b.legal i hi
  have bound := real_ends a0 b0 ha hb bits hi
  rw [la,lb,WeightA,WeightB,z.neg r q,r,q,z.occupied (.inr (by omega))] at bound
  rcases z.v with v|v
  · exact v
  rw [v] at bound
  push_cast at bound
  linarith

end Green28R40
