import EDonor112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem e_error (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (A : ZP) (bd : t<2*m-c) :
    (err p U V*A).coeff (2*p+t)=read t j A+read t S A-read t m A := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have eq : err p U V=X^(2*p)*(X^j+X^S-X^m-X^(2*m-c)-X^(2*m)) := by
    rw [err,dev,emit h.data.form b.f.raw.hv (by omega) cj (by omega),
      heavy_emit h.hc b.f.raw.hu,two_mul]
    simp only [pow_add]
    ring
  rw [eq,mul_assoc,mul_comm (X^(2*p)),Nat.add_comm (2*p),coeff_mul_X_pow]
  simp only [add_mul,sub_mul,coeff_add,coeff_sub,
    show ∀ (k : ℕ) (P : ZP) (m : ℕ), (X^k*P).coeff m=read m k P from fun _ _ _ => rfl]
  rw [read_lt _ bd,read_lt _ (show t<2*m by omega)]
  omega


theorem e_triple (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jl : 2*q<c+j) (mg : q+d<2*c) :
    2≤(eqpay b.f).coeff (3*q) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨cd,nc,jq,jr,mp,cp,ch,xr,qp0,dp0,fl,lz⟩ := e_band b h jl mg
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨k3,k4,part⟩ := e_witness b h jl mg
  have y := b.f.frow hs ((d_low b h).mono (show p+q≤p+min j m by omega)) (show 3*q<p+q+(p+q) by omega) (by omega)
  have low : Low (2*p+min j m) (err p U V) := by
    rw [err,show 2*p+min j m=p+(p+min j m) by omega]
    exact (lowX p).prod (d_low b h)
  have fee := e_error b h b.f.b.A (show q+2*r<2*m-c by omega)
  rw [show 2*p+(q+2*r)=3*q by omega] at fee
  have z := no_unit_at b.f hs ((h.hc.2.2.2 m).mpr (by omega)) (by omega) part
  rw [real_cast b.f hs (by omega)] at z
  norm_cast at z
  have v := (small_mark b.f hs (show q+2*r<j+p by omega)).1
  have w := (small_mark b.f hs (show q+2*r<S+p by omega)).1
  rw [read_at _ (show 2*p≤3*q by omega), read_at _ (show 3*p≤3*q by omega),
    show 3*q-2*p=q+2*r by omega, show 3*q-3*p=3*r by omega,
    k3,k4, read_low (k:=p) (low.right _) (by omega)] at y
  rw [eqpay,coeff_sub]
  omega
end G112Audit
#check G112Audit.e_error
#print axioms G112Audit.e_error
#check G112Audit.e_triple
#print axioms G112Audit.e_triple
