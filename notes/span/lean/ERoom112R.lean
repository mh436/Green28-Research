import ETriple112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

set_option maxHeartbeats 620000 in
theorem e_shifted (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : 2*q<c+j) (mg : q+d<2*c) :
    read q (2*d+l) b.f.K=1 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := e_band b h jl mg
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  have fc : (W^3*b.f.b.A).coeff (3*q)=1 := by
    have v := cube_seven (h.data.back b) b.h.raw.hv dp (by omega) (by omega)
      (show 0<S-c+(S-c) by omega) (by omega) (by omega) b.f.b.A
    rw [b.f.a0,read_lt _ dp,read_lt _ (show 0<S-c by omega),read_lt _ (show 0<S by omega),
      read_lt _ (show 0<2*d by omega),read_lt _ (show 0<d+(S-c) by omega),
      read_lt _ (show 0<3*d by omega),add_zero] at v
    omega
  let R := 1+X^d+X^(d+l)+(X^S:ZP)
  have w : W=X^q*R := by
    rw [emit (h.data.back b) b.h.raw.hv dp (by omega) (by omega),show S-c=d+l by omega]
    dsimp only [R]
    simp only [pow_add]
    ring
  have u := congrArg (fun P : ZP => P.coeff (3*q)) (gain_id b.f)
  dsimp only at u
  have low := gap_pay (gain_id b.f) b.f.raw.u ht.low
  rw [heavy_square h.hc b.f.raw.hu low (by omega),read_at _ (show c≤3*q by omega),
    e_two b h jl mg,read_low low (show 3*q<2*q+m by omega),
    read_low low (show 3*q<2*q+(2*m-c) by omega),
    read_low low (show 3*q<2*q+2*c by omega),read_low low (show 3*q<2*q+(c+m) by omega),
    coeff_add,fc] at u
  have e : (W^2*b.f.K).coeff (3*q)=(R^2*b.f.K).coeff (q) := by
    refine (congrArg (fun Q : ZP => (Q^2*b.f.K).coeff (3*q)) w).trans ?_
    dsimp only
    rw [mul_pow,←pow_mul,mul_assoc,mul_comm (X^(q*2)),show 3*q=q+q*2 by omega,
      coeff_mul_X_pow]
  have a := rho_square S d l (by omega) b.f.K (show q<d+l+S by omega)
  dsimp only at a
  obtain ⟨_,k,o⟩ := e_coin b h jl mg
  rw [read_at _ (show d≤q by omega),k,o,read_lt _ (show q<S by omega),
    read_lt _ (show q<d+S by omega),read_lt _ (show q<2*d+2*l by omega),
    show b.f.K.coeff q=0 by simpa using kernel_zero b wq b.f.raw.b] at a
  change (R^2*b.f.K).coeff q=_ at a
  rw [e,a] at u
  have w1 := e_triple b h jl mg
  have w2 := (enough_pay b.f (t:=3*q)).2.2
  have w3 := (board_bits b.f hs lo (show q<2*d+n by omega) (by omega)).2
  have w4 := (board_bits b.f hs lo (show q<2*d+l+n by omega) (by omega)).2
  omega

theorem e_room (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : 2*q<c+j) (mg : q+d<2*c) :
    2*d+l≤q ∧ b.f.B.coeff (q-(2*d+l))=1 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := e_band b h jl mg
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have w := e_shifted b h jl mg
  have le : 2*d+l≤q := le_of_not_gt (fun z => by rw [read_lt _ z] at w;omega)
  rw [read_at _ le,Side.K,inner_k h.hc b.f.raw.hu _ (by omega),
    read_lt _ (show q-(2*d+l)<c by omega)] at w
  exact ⟨le,((b.f.lowBit hs (show q-(2*d+l)<p by omega)).resolve_left (by omega)).2⟩
end G112Audit
#check G112Audit.e_shifted
#print axioms G112Audit.e_shifted
#check G112Audit.e_room
#print axioms G112Audit.e_room
