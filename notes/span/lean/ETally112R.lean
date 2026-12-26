import EBand112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem e_near (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : 2*q<c+j) (mg : q+d<2*c) :
    (gain b.f).coeff (n+q-c) = read (q-c) d b.f.b.A := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := e_band b h jl mg
  obtain ⟨_,_,_,_,wq,wd,_⟩ := lite_d b h
  have dec (s : ℕ) (e : W.coeff s=1) (sc : c<s) (ll : s<c+p) :
      b.f.b.A.coeff (s-c)=0 := by
    apply low_bank_zero b.f hs (by omega)
    intro z
    have u := b.f.part ((h.hc.2.2.2 c).mpr (by omega)) sc.le
    have v := shifted_zero b e b.f.raw.b
    rw [add_zero] at v
    rw [z,v] at u
    norm_num at u
  have z := dec _ wd (by omega) (by omega)
  have v := dec _ wq (by omega) (by omega)
  have a := d_pair b h (gain_id b.f) (show q+d-c<m by omega) (by omega) (by omega)
  rw [read_low (k:=c) (gap_pay (gain_id b.f) b.f.raw.u ht.low)
      (show 2*q+(q+d-c)<2*q+c by omega),
    z,read_at _ (show d≤q+d-c by omega),show q+d-c-d=q-c by omega,v,
    read_lt _ (show q+d-c<d+l by omega),read_lt _ (show q+d-c<S by omega),
    read_change _ (y:=d) (j:=q-c) (show q+d-c+d=q-c+2*d by omega),
    read_lt _ (show q+d-c<2*d+l by omega),read_lt _ (show q+d-c<d+S by omega),
    read_lt _ (show q+d-c<2*d+2*l by omega),read_lt _ (show q+d-c<q by omega),
    show 2*q+(q+d-c)=n+q-c by omega] at a
  omega

theorem e_cube (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : 2*q<c+j) (mg : q+d<2*c) :
    (W^3*b.f.b.A).coeff (n+q)=3 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := e_band b h jl mg
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  have v := cube_seven (h.data.back b) b.h.raw.hv dp (by omega) (by omega)
    (show d<S-c+(S-c) by omega) (by omega) (by omega) b.f.b.A
  have vv : b.f.b.A.coeff d=0 := high_fill b hs vj (by rw [show p+j+d=p+S by omega];exact vs) (by omega) dp
  rw [vv,
    read_at _ le_rfl,Nat.sub_self,b.f.a0,read_lt _ (show d<S-c by omega),
    read_lt _ (show d<S by omega),read_lt _ (show d<2*d by omega),
    read_lt _ (show d<d+(S-c) by omega),read_lt _ (show d<3*d by omega),
    show 3*q+d=n+q by omega] at v
  omega

set_option maxHeartbeats 600000 in
theorem e_tally (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : 2*q<c+j) (mg : q+d<2*c) :
    (gain b.f).coeff (n+q)+2*read (q-c) d b.f.b.A =
      3+2*read q l b.f.K+b.f.K.coeff (q-d)+
      2*read q (d+l) b.f.K+read q (d+2*l) b.f.K := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := e_band b h jl mg
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  let R := 1+X^d+X^(d+l)+(X^S:ZP)
  have w : W=X^q*R := by
    rw [emit (h.data.back b) b.h.raw.hv dp (by omega) (by omega),show S-c=d+l by omega]
    dsimp only [R]
    simp only [pow_add]
    ring
  have u := congrArg (fun P : ZP => P.coeff (n+q)) (gain_id b.f)
  dsimp only at u
  have low := gap_pay (gain_id b.f) b.f.raw.u ht.low
  rw [heavy_square h.hc b.f.raw.hu low (by omega),read_at _ (show c≤n+q by omega),
    e_near b h jl mg,read_low low (show n+q<2*q+m by omega),
    read_low low (show n+q<2*q+(2*m-c) by omega),
    read_low low (show n+q<2*q+2*c by omega),read_low low (show n+q<2*q+(c+m) by omega),
    coeff_add,e_cube b h jl mg] at u
  have e : (W^2*b.f.K).coeff (n+q)=(R^2*b.f.K).coeff (q+d) := by
    refine (congrArg (fun Q : ZP => (Q^2*b.f.K).coeff (n+q)) w).trans ?_
    dsimp only
    rw [mul_pow,←pow_mul,mul_assoc,mul_comm (X^(q*2)),show n+q=q+d+q*2 by omega,
      coeff_mul_X_pow]
  have a := rho_square S d l (by omega) b.f.K (show q+d<d+l+S by omega)
  dsimp only at a
  rw [read_at _ (show d≤q+d by omega),Nat.add_sub_cancel,
    show b.f.K.coeff q=0 by simpa using kernel_zero b wq b.f.raw.b,
    show b.f.K.coeff (q+d)=0 by simpa using kernel_zero b wd b.f.raw.b,
    read_change _ (j:=q) (y:=l) (show q+d+l=q+(d+l) by omega),
    read_at _ (show 2*d≤q+d by omega),show q+d-2*d=q-d by omega,
    read_change _ (j:=q) (y:=d+l) (show q+d+(d+l)=q+(2*d+l) by omega),
    read_change _ (j:=q) (y:=d+2*l) (show q+d+(d+2*l)=q+(2*d+2*l) by omega),
    read_lt _ (show q+d<S by omega),read_lt _ (show q+d<d+S by omega)] at a
  change (R^2*b.f.K).coeff (q+d)=_ at a
  rw [e,a] at u
  omega
end G112Audit
#check G112Audit.e_near
#print axioms G112Audit.e_near
#check G112Audit.e_cube
#print axioms G112Audit.e_cube
#check G112Audit.e_tally
#print axioms G112Audit.e_tally
