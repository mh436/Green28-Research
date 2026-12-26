import IVoid112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem low_nonnegative (f : Side U V U W) (hs : First p V)
    (quiet : Low c (U-1)) (lo : Low n (err p U V))
    (early : t<c+p) (bound : t<n) (twice : t<2*p) : 0≤f.b.A.coeff t := by
  have u := in_balance f hs (show U=1+(U-1) by ring) quiet early
  rw [one_mul,show liftR 1=1 by simp [liftR],one_mul,f.k2 hs lo bound twice] at u
  have non : (0:ℝ)≤f.b.A.coeff t :=
    by linarith only [u,f.raw.hb t,(f.cost t).2.1]
  exact_mod_cast non

theorem cube_left (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) :
    (V^3*b.f.b.A).coeff (p+2*m)≤1 := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hlen := span_i b h
  have eq := cube_seven h.data.form b.f.raw.hv (by omega) ij (by omega)
    (show r+S<j+j by omega) (by omega) (by omega) b.f.b.A
  obtain ⟨a1,a2,a3,a4,a5⟩ := mask_void b h
  rw [show 3*p+(r+S)=p+2*m by omega,a1,
    read_at _ (show i≤r+S by omega),show r+S-i=r+d+l by omega,a2,
    read_at _ (show j≤r+S by omega),show r+S-j=r+d by omega,a3,
    read_at _ (show S≤r+S by omega),Nat.add_sub_cancel,a4,a5,
    read_lt _ (show r+S<i+j by omega)] at eq
  have := (small_mark b.f h.data.cut.hs (show r+S<3*i+p by omega)).2
  omega

theorem cube_right (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) :
    6≤(W^3*b.f.b.A).coeff (p+2*m) := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have hlen := span_i b h
  have eq := cube_seven (h.data.back b) b.h.raw.hv dp (by omega) (by omega)
    (show 2*d+l<S-i+(S-i) by omega) (by omega) (by omega) b.f.b.A
  rw [show 3*q+(2*d+l)=p+2*m by omega,read_lt _ (show 2*d+l<S by omega),
    read_at _ (show d+(S-i)≤2*d+l by omega),show 2*d+l-(d+(S-i))=0 by omega,b.f.a0] at eq
  have nn := low_nonnegative b.f hs (heavy_quiet h.hc b.f.raw.hu) lo
    (show 2*d+l<c+p by omega) (by omega) (by omega)
  have k1 := (small_mark b.f hs (show 2*d+l<d+p by omega)).1
  have k2 := (small_mark b.f hs (show 2*d+l<S-i+p by omega)).1
  have k3 := (small_mark b.f hs (show 2*d+l<2*d+p by omega)).1
  have k4 := (small_mark b.f hs (show 2*d+l<3*d+p by omega)).1
  omega
end G112Audit
#check G112Audit.low_nonnegative
#print axioms G112Audit.low_nonnegative
#check G112Audit.cube_left
#print axioms G112Audit.cube_left
#check G112Audit.cube_right
#print axioms G112Audit.cube_right
