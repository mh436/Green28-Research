import Money111
import Gain111
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G111
variable {U V W : ZP} {p q n d i j S : ℕ}
theorem far (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (a : (err p U V).coeff n=1) : d≤p := by
  by_contra! gt
  have eq := x.at_n
  have pq := x.cut.st
  obtain ⟨k,hk,lk,w,z,off⟩ := excess b x.cut a x.beta (by omega)
  have w1 := (x.back b _).mp w
  have span := x.endpt
  have ij := x.ij
  have di := x.di
  have miss := x.form (n-p+k)
  have hv := (x.classify b a).1
  have ki : i+k=j := by omega
  have u : U.coeff i=1 := by omega
  have v := (x.form (p+j)).mpr (by omega)
  have l := twoCells b.f.raw.am b.f.raw.hb b.f.raw.bin
    (show i+2*p=p+j+(p-k) by omega) (show i≠p+j by omega)
  have uy := b.f.raw.hu (p+j)
  have vi := b.f.raw.hv i
  rw [realAct,realAct,u,v,Int.cast_one,z,mul_one] at l
  rcases uy with r|r <;> rcases vi with s|s <;> rw [r,s] at l <;> push_cast at l <;>
    linarith only [l,rich b x gt,b.f.raw.pos,mul_nonneg b.f.raw.pos.le (b.f.raw.hb (2*p))]
end G111
#check G111.far
#print axioms G111.far
