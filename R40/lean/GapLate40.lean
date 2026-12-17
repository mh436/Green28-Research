import GapStart40

noncomputable section
open Green28R34 Green28R38
namespace Green28R40
variable {t : Row}

theorem gap_three (mh : t.m=2 ∨ t.m=3) (kh : t.k= -1 ∨ t.k=0) :
    Gap t [1,0,1] := by
  rintro (_|⟨w,_|⟨y,_|⟨x,_|⟨_,_⟩⟩⟩⟩) len <;> try simp at len
  intro past z d now ex
  simp only [Past,Now,Peek,dot,T,D,one_mul,zero_mul,zero_add,add_zero] at past now ex
  obtain ⟨lw,⟨wr,wq⟩,ly,⟨yr,yq⟩,lx,⟨xr,xq⟩,_⟩ := past
  obtain ⟨zr,zq⟩ := now
  simp only [xr,xq,mul_zero,add_zero,sub_zero] at yr yq
  simp only [yr,yq,mul_zero,add_zero,sub_zero] at wr wq
  rw [zq,zr,wr,wq,yr,yq,xr,xq] at ex
  have h : digit (2*d+(w.w+(2-t.m)*x.w+t.k*(y.w+t.k*x.w))) := by
    convert ex using 1
    ring
  apply trap _ h
  rcases lx.zero xr xq with x0|x1
  · rw [x0] at h yq wr ⊢
    rcases ly.zero yr yq with y0|y1
    · rw [y0] at wq ⊢
      simpa using lw.zero wr wq
    · rw [y1] at wq ⊢
      rw [lw.touch wr wq]
      rcases kh with k|k <;> rw [k] <;> norm_num [digit]
  · rw [x1] at yq wr ⊢
    rw [ly.touch yr yq] at wq ⊢
    rw [lw.one wr wq]
    rcases kh with k|k <;> rcases mh with m|m <;> rw [k,m] <;> norm_num [digit]

theorem gap_four (mh : t.m=2) (kh : t.k= -1) : Gap t [1,0,1,0] := by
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
  have h : digit (2*d+(u.w-w.w+y.w)) := by
    convert ex using 1
    ring
  apply trap _ h
  rcases lx.zero xr xq with x0|x1
  · rw [x0] at yq wr ur uq
    rcases ly.zero yr yq with y0|y1
    · rw [y0] at wq ur ⊢
      rcases lw.zero wr wq with w0|w1
      · rw [w0] at uq ⊢
        norm_num at ur uq
        simpa using lu.zero ur uq
      · rw [w1] at uq ⊢
        norm_num at ur uq
        rw [lu.touch ur uq]
        norm_num [digit]
    · rw [y1] at wq ur ⊢
      rw [lw.touch wr wq] at uq ⊢
      norm_num at ur uq
      rw [lu.one ur uq]
      norm_num [digit]
  · rw [x1] at yq wr ur uq
    rw [ly.touch yr yq] at wq ur ⊢
    rw [lw.one wr wq] at uq ⊢
    norm_num at ur uq
    simpa using lu.zero ur uq

end Green28R40
