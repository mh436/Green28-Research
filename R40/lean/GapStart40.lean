import Read40

noncomputable section
open Green28R34 Green28R38
namespace Green28R40
variable {t : Row}

theorem trap {z d : ℤ} (bit : digit z) (twice : digit (2*d+z)) : d=0 := by
  unfold digit at *
  omega

theorem gap_one (t : Row) : Gap t [1] := by
  rintro (_|⟨y,_|⟨_,_⟩⟩) len <;> try simp at len
  intro past z d now ex
  simp only [Past,Now,Peek,dot,T,D,one_mul,sub_zero,zero_add,add_zero] at past now ex
  obtain ⟨ly,⟨yr,yq⟩,_⟩ := past
  obtain ⟨zr,zq⟩ := now
  apply trap (ly.zero yr yq)
  rw [zq,zr,yr,yq] at ex
  convert ex using 1
  ring

theorem gap_two {v : ℤ} (e : digit (1+2*v+t.k)) : Gap t [1,v] := by
  rintro (_|⟨y,_|⟨x,_|⟨_,_⟩⟩⟩) len <;> try simp at len
  intro past z d now ex
  simp only [Past,Now,Peek,dot,T,D,one_mul,zero_add,add_zero] at past now ex
  obtain ⟨ly,⟨yr,yq⟩,lx,⟨xr,xq⟩,_⟩ := past
  obtain ⟨zr,zq⟩ := now
  simp only [xr,xq,mul_zero,add_zero,sub_zero] at yr yq
  rw [zq,zr,yr,yq,xr,xq] at ex
  rcases lx.zero xr xq with x0|x1
  · rw [x0] at yq ex
    apply trap (ly.zero yr yq)
    convert ex using 1
    ring
  · rw [x1] at yq ex
    rw [ly.touch yr yq] at ex
    apply trap e
    convert ex using 1
    ring

end Green28R40
