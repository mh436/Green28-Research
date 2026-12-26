import IField112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem i_lock (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) :
    p+c+2*r≤m ∧ c+5*r≤l ∧ 2*c<p ∧ S+r<p ∧
    b.f.B.coeff (c-2*i)=1 ∧ b.f.F.coeff (p+m-c)=0 := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have room := span_i b h
  obtain ⟨w,f,_,_⟩ := pivot_i b h
  rw [coeff_sub] at f
  have := b.f.bf (p+m-c)
  have := b.f.bh (p+m-c)
  have ft : b.f.F.coeff (p+m-c)=0 := by omega
  have long : p+c+2*r≤m := by
    by_contra! bad
    have t := b.f.frow hs (lows lo) (show p+m-c<n-p+(n-p) by omega) (by omega)
    rw [read_at _ (show 2*p≤p+m-c by omega),
      read_lt _ (show p+m-c<3*p by omega),(lo.right _) _ (by omega),
      read_low (lo.right _) (by omega)] at t
    have g := gain_low b.f ht (p+m-c) (by omega)
    rw [gain,coeff_sub] at g
    have := b.f.k3 hs lo (show p+m-c-2*p<n by omega) (by omega)
    omega
  refine ⟨long,by omega,by omega,by omega,?_,ft⟩
  rcases contact b h.data nj cp ((h.hc.2.2.2 c).mpr (by omega)) h.hc.1
    (heavy_quiet h.hc b.f.raw.hu) with a|⟨v,_⟩|⟨v,_⟩
  · exact a.2
  · omega
  omega
end G112Audit
#check G112Audit.i_lock
#print axioms G112Audit.i_lock
