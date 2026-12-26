import IOffset112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem void_plus (b : Bridge U V U W) (hs : First p V)
    (w : W.coeff k=1) (v : V.coeff i=1) (hit : b.f.B.coeff y=1)
    (tp : t<p) (eq : i+t=k+y) (early : k+y<3*p) : b.f.b.A.coeff t=0 := by
  apply low_bank_zero b.f hs tp
  intro z
  have a := open_cell b.f v (show 0<b.f.B.coeff t by rw [z];norm_num)
  have h := void_under b hs w hit early
  rw [eq,h] at a
  omega

theorem pin_rebate (b : Bridge U V U W) (hs : First p V)
    (lo : Low n (err p U V)) (w : W.coeff k=1) (tp : t<p)
    (eq : k+t=s) (lt : s<n) (lt' : s<3*p) :
    b.f.b.A.coeff t + b.f.K.coeff s ≤ 1 := by
  have := b.f.k3 hs lo lt lt'
  rcases b.f.lowBit hs tp with u|⟨u,v⟩
  · omega
  rw [←eq,kernel_zero b w v,u]
  norm_num

theorem offset_cubes (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) (one : b.f.B.coeff (l-r-c)=1) :
    3≤(V^3*b.f.b.A).coeff (p+2*m-c) ∧
    (W^3*b.f.b.A).coeff (p+2*m-c)=
      b.f.b.A.coeff (2*d+l-c)+read (l-c) d b.f.b.A := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨w,lg,pc,sr,hc,_⟩ := i_lock b h
  have v := cube_seven h.data.form b.f.raw.hv (by omega) ij (by omega)
    (show r+S-c<j+j by omega) (by omega) (by omega) b.f.b.A
  have u := cube_seven (h.data.back b) b.h.raw.hv dp (by omega) (by omega)
    (show 2*d+l-c<S-i+(S-i) by omega) (by omega) (by omega) b.f.b.A
  constructor
  · have h0 := low_bank_one b.f hs (show l-r-c<p by omega) one
    have h1 := (low_bit b.f hs (show r+S-c<p by omega)).1
    have h2 := (small_mark b.f hs (show r+S-c<i+p by omega)).1
    have h3 := (small_mark b.f hs (show r+S-c<3*i+p by omega)).1
    rw [show 3*p+(r+S-c)=p+2*m-c by omega,
      read_at _ (show 2*i≤r+S-c by omega),show r+S-c-2*i=l-r-c by omega,
      read_lt _ (show r+S-c<j by omega),read_lt _ (show r+S-c<S by omega),
      read_lt _ (show r+S-c<i+j by omega)] at v
    omega
  have z := void_plus b hs wq vp one (show l-c<p by omega) (by omega) (by omega)
  have t := void_plus b hs wd vp one (show d+l-c<p by omega) (by omega) (by omega)
  rw [show 3*q+(2*d+l-c)=p+2*m-c by omega,
    read_at _ (show d≤2*d+l-c by omega),show 2*d+l-c-d=d+l-c by omega,t,
    read_at _ (show 2*d≤2*d+l-c by omega),show 2*d+l-c-2*d=l-c by omega,z,
    read_lt _ (show 2*d+l-c<S-i by omega),read_lt _ (show 2*d+l-c<S by omega),
    read_lt _ (show 2*d+l-c<d+(S-i) by omega)] at u
  rw [read_change _ (y:=d) (j:=l-c) (show 2*d+l-c+d=l-c+3*d by omega)] at u
  omega
end G112Audit
#check G112Audit.void_plus
#print axioms G112Audit.void_plus
#check G112Audit.pin_rebate
#print axioms G112Audit.pin_rebate
#check G112Audit.offset_cubes
#print axioms G112Audit.offset_cubes
