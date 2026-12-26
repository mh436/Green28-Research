import LateJ112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l : ℕ}

theorem no_lag_end (b : Bridge U V U W) (h : LateCase b p q n d i j S)
    (jl : j=i+l) : b.f.B.coeff (p-l)≠1 := by
  intro z
  have di := h.data.di
  have ij := h.data.ij
  have dp := h.data.pos
  have sd := h.data.endpt
  have ne := h.data.at_n
  have ni := h.align
  have max := h.budget
  have room := h.room
  have sub : ({p,p+i,p+j} : Finset ℕ) ⊆ cells V (2*p+i) := by
    intro k hk
    simp only [mem_insert,mem_singleton] at hk
    have := h.data.form k
    rw [cell]
    omega
  have sum := sum_le_sum_of_subset_of_nonneg (f:=fun k => b.f.B.coeff (2*p+i-k)) sub
    (fun k _ _ => b.f.raw.hb _)
  rw [sum_insert (by simp;omega),sum_insert (by simp;omega),sum_singleton,
      show 2*p+i-p=p+i by omega,show 2*p+i-(p+i)=p by omega,
      show 2*p+i-(p+j)=p-l by omega,z,(b.f.b0 h.data.cut.hs).2.2,(exact_lag b h (show i<p by omega) (.inl rfl)).2,
      ←G103.Poly.conv b.f.raw.hv] at sum
  have c := b.f.cost (2*p+i)
  have mass := b.f.mass (2*p+i)
  have over := G112.strongLight _ b.f.raw.pos b.f.raw.lt b.f.cubic
  linarith only [c.1,c.2.2,mass,over,mul_le_mul_of_nonneg_left sum b.f.raw.pos.le]

theorem square_s (b : Bridge U V U W) (h : LateCase b p q n d i j S)
    (jl : j=i+l) (pay : (lag b.f).coeff (p+(S-2*i))=1) :
    (six i j d*lag b.f).coeff (p+S-i)≤1 := by
  have di := h.data.di
  have ij := h.data.ij
  have dp := h.data.pos
  have sd := h.data.endpt
  have ne := h.data.at_n
  have ni := h.align
  have max := h.budget
  have st := h.data.cut.st
  have room := h.room
  have il := (firm_j b h jl).1
  have p1 := (range_lag b.f h.data.cut.hs h.data.cut.f (by omega) h.gap
    (show p+l<2*p by omega)).2.1
  have mo : read (p+S-i) (d+2*l) (lag b.f)=0 := by
    rcases lag_to_coin b h (show p+S-i<d+2*l+p by omega) with z|⟨_,t,v,k⟩
    · exact z
    exact (no_lag_end b h jl (by rw [show p-l=t by omega,k])).elim
  have cap (t k : ℕ) (r : t<k+p) : 0≤read t k (lag b.f) ∧ read t k (lag b.f)≤1 := by
    rcases lag_to_coin b h r with u|⟨u,_⟩ <;> rw [u] <;> norm_num
  have last := cap _ _ (show p+S-i<d+2*j+p by omega)
  have a := cap _ _ (show p+S-i<i+2*l+p by omega)
  have z := cap _ _ (show p+S-i<i+2*(l+d)+p by omega)
  rw [six_eval _ l (by omega),mo,read_at _ (show d≤p+S-i by omega),
    read_at _ (show i≤p+S-i by omega),show p+S-i-d=p+l by omega,
    show p+S-i-i=p+(S-2*i) by omega,pay]
  omega
end G112Audit
#check G112Audit.no_lag_end
#print axioms G112Audit.no_lag_end
#check G112Audit.square_s
#print axioms G112Audit.square_s
