import HAssets112R
import HCap112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem h_credits (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (l1 : p+2*m<3*p+2*q)
    (l2 : 2*m<p+c+2*q) (l3 : m<2*q)
    (pay : t+2*q≤p+2*m) : 0≤b.f.b.A.coeff t := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  exact h_asset b.f hs lo ((d_low b h).mono (by omega)) h.hc
    (by omega) (by omega) (by omega) (by omega)

theorem h_prop (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (mg : q+d<2*c)
    (pay : t+2*q≤p+2*m) : 0≤b.f.b.A.coeff t := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨ce,jq,jc,xr,xc,lp,lc,le,em,jm,pc,orq⟩ := h_band b h mg
  exact h_credits b h (by omega) (by omega) (by omega) pay

theorem h_square (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (mg : q+d<2*c) : 0≤(W^2*b.f.b.A).coeff (p+2*m) := by
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have nn (i : ℕ) : 0≤W.coeff i := by have := b.h.raw.hv i;omega
  have sqn (i : ℕ) : 0≤(W^2).coeff i := by
    rw [sq]
    exact nonneg_prod nn (fun k _ => nn k)
  have lt : Low (q+q) (W^2) := by
    rw [sq]
    exact ht.low.prod ht.low
  exact mul_nn_early sqn lt (fun j bd => h_prop b h mg (by omega))
end G112Audit
#check G112Audit.h_credits
#print axioms G112Audit.h_credits
#check G112Audit.h_prop
#print axioms G112Audit.h_prop
#check G112Audit.h_square
#print axioms G112Audit.h_square
