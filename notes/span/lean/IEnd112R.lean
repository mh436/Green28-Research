import IBlank112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem low_squares (f : Side U V U W) (hs : First p V)
    (lo : Low n (err p U V)) (lim : t<4*p) (ln : t<2*p+n) :
    0≤(V^2 * f.K).coeff t := by
  rw [coeff_mul]
  apply sum_nonneg
  rintro ⟨x,y⟩ h
  have xy : x+y=t := mem_antidiagonal.mp h
  change 0≤(V^2).coeff x * f.K.coeff y
  rcases lt_or_ge x (2*p) with l|l
  · rw [sq,(hs.low.prod hs.low) x (by omega),zero_mul]
  have k := f.k3 hs lo (show y<n by omega) (by omega)
  apply mul_nonneg _ (by omega)
  rw [sq,coeff_mul]
  apply sum_nonneg
  rintro ⟨a,b⟩ _
  have := f.raw.hv a
  have := f.raw.hv b
  change 0≤V.coeff a * V.coeff b
  exact mul_nonneg (by omega) (by omega)

theorem no_first (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) : False := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨_,_,_,sr,_⟩ := i_lock b h
  have a := blank_board b h
  rw [charge_eq,coeff_add,cube_pin b h,low_bank_one b.f hs (by omega) (i_pins b h).1] at a
  have z := low_squares b.f hs lo (show p+2*m<4*p by omega) (by omega)
  unfold Side.K at z
  omega
end G112Audit
#check G112Audit.low_squares
#print axioms G112Audit.low_squares
#check G112Audit.no_first
#print axioms G112Audit.no_first
