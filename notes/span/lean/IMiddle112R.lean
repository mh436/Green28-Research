import ILock112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem at_mid (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) :
    1 ≤ b.f.b.A.coeff (m-p-2*r) + b.f.b.A.coeff (m-p-2*r-2*d) := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨w,lg,pc,sr,hc,_⟩ := i_lock b h
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_i b h
  obtain ⟨_,f,u,_⟩ := pivot_i b h
  have eq := at_cubic b.f hs ht (heavy_quiet h.hc b.f.raw.hu)
    (show p+m<3*p+c by omega) (by omega)
  have low := compare_gap b.f hs ht
  rw [min_eq_left (show 2*p≤2*q by omega)] at low
  rw [shift_inner h.hc b.f.raw.hu _ low (by omega),
    read_at _ (show c≤p+m by omega),f,u,
    show V^2-W^2= -(W^2-V^2) by ring,neg_mul,coeff_neg,
    (show (V^3*b.f.b.A).coeff (p+m)=0 from by
      rw [show V^3=V*V*V by ring]
      exact (((hs.low.prod hs.low).prod hs.low).right _) _ (by omega)),
    (show (W^3*b.f.b.A).coeff (p+m)=0 from by
      rw [show W^3=W*W*W by ring]
      exact (((ht.low.prod ht.low).prod ht.low).right _) _ (by omega))] at eq
  have s := shift_square b h b.f.b.A (show n≤p+m by omega)
  have free := limitA b.f ((h.hc.2.2.2 m).mpr (by omega)) vp (by omega)
  rw [show p+m-2*p=m-p by omega,free,
    show p+m-2*q=m-p-2*r by omega,
    read_at _ (show d≤p+m-n by omega),show p+m-n-d=m-p-2*r-2*d by omega,
    read_lt _ (show p+m-n<d+2*l by omega),read_lt _ (show p+m-n<d+2*j by omega)] at s
  have a := (small_mark b.f hs (show p+m-n<i+p by omega)).1
  have e := (small_mark b.f hs (show p+m-n<i+2*l+p by omega)).1
  have g := (small_mark b.f hs (show p+m-n<i+2*(l+d)+p by omega)).1
  omega

theorem mid_debit (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) :
    1≤b.f.K.coeff (p+2*d+r+l) + b.f.K.coeff (q+l) := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨w,lg,pc,sr,hc,_⟩ := i_lock b h
  have a := at_mid b h
  have x := b.f.k3 hs lo (show p+2*d+r+l<n by omega) (by omega)
  have y := b.f.k3 hs lo (show q+l<n by omega) (by omega)
  have um := (h.hc.2.2.2 m).mpr (by omega)
  rcases b.f.lowBit hs (show m-p-2*r<p by omega) with u|⟨_,u⟩
  · rcases b.f.lowBit hs (show m-p-2*r-2*d<p by omega) with v|⟨_,v⟩
    · omega
    have z := positiveB b.f um (show 0<b.f.B.coeff (m-p-2*r-2*d) by rw [v];norm_num)
    rw [show m-p-2*r-2*d+m=q+l by omega,
      ←b.f.k2 hs lo (by omega) (by omega)] at z
    omega
  have z := positiveB b.f um (show 0<b.f.B.coeff (m-p-2*r) by rw [u];norm_num)
  rw [show m-p-2*r+m=p+2*d+r+l by omega,
    ←b.f.k2 hs lo (by omega) (by omega)] at z
  omega
end G112Audit
#check G112Audit.at_mid
#print axioms G112Audit.at_mid
#check G112Audit.mid_debit
#print axioms G112Audit.mid_debit
