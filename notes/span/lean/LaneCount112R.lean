import Lanes112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem no_two (f : Side U V U W) (hs : First p V)
    (l1 : V.coeff (p+i)=1) (l2 : V.coeff (p+j)=1)
    (nt : n<p) (ne : i≠j) (a : flag f.b.A n i) (z : flag f.b.A n j) : False := by
  obtain ⟨ni,h1⟩ := a
  obtain ⟨nj,h2⟩ := z
  have w1 := ((f.lowBit hs (show n-i<p by omega)).resolve_left (h1.trans_ne one_ne_zero)).2
  have w2 := ((f.lowBit hs (show n-j<p by omega)).resolve_left (h2.trans_ne one_ne_zero)).2
  have m := twoCells f.raw.am f.raw.hb f.raw.bin
    (show p+i+(n-i)=p+j+(n-j) by omega) (show p+i≠p+j by omega)
  have v := f.raw.hu (p+i)
  have w := f.raw.hu (p+j)
  rw [w1,w2,mul_one,mul_one,realAct,realAct,l1,l2,Int.cast_one,mul_one] at m
  rcases v with v|v <;> rcases w with w|w <;> rw [v,w] at m <;>
    push_cast at m <;> linarith only [m,light f.a f.raw.pos f.cubic]

theorem lane_count (f : Side U V U W) (hs : First p V)
    (l1 : V.coeff (p+i)=1) (l2 : V.coeff (p+j)=1) (pi : 0<i) (ij : i<j) (nt : n<p) :
    f.b.A.coeff n+2*(read n i f.b.A+read n j f.b.A)≤2 ∧
    (2≤f.b.A.coeff n+2*(read n i f.b.A+read n j f.b.A) →
      flag f.b.A n i ∨ flag f.b.A n j) := by
  have u : V.coeff (p+0)=1 := hs.at_s
  have r1 := no_two f hs u l1 nt (by omega)
  have r2 := no_two f hs u l2 nt (by omega)
  have r3 := no_two f hs l1 l2 nt (by omega)
  have b0 : f.b.A.coeff n=0 ∨ (f.b.A.coeff n=1 ∧ flag f.b.A n 0) := by
    have := f.lowBit hs nt
    simp only [flag,Nat.sub_zero]
    omega
  rcases read_flag f hs (show n<p+i by omega) with z|⟨z,k⟩ <;>
    rcases read_flag f hs (show n<p+j by omega) with w|⟨w,t⟩
  · omega
  · have := b0.resolve_right (fun e => r2 e.2 t)
    exact ⟨by omega,fun _ => Or.inr t⟩
  · have := b0.resolve_right (fun e => r1 e.2 k)
    exact ⟨by omega,fun _ => Or.inl k⟩
  exact (r3 k t).elim

theorem lane_eq (b : Bridge U V U W) (h : Window b p q n d i j S e)
    (et : e≤t) (tq : t≤q) :
    b.h.F.coeff (2*p+t) = b.h.K.coeff (2*p+t)+
      (b.h.b.A.coeff (d+(t-e))+2*(read (d+(t-e)) d b.h.b.A+
        read (d+(t-e)) (S-i) b.h.b.A)) := by
  have ne := h.ne
  have a := h.data.at_n
  have st := h.data.cut.st
  have l := h.pe
  have ei := h.ei
  have di := h.data.di
  have ij := h.data.ij
  have sd := h.data.endpt
  have dp := h.data.pos
  have rd := h.rd
  have z := b.h.frow h.data.cut.ht (lows h.data.cut.g)
    (show 2*p+t<n-q+(n-q) by omega) (by omega)
  rw [read_lt _ (show 2*p+t<3*q by omega),read_at _ (show 2*q≤2*p+t by omega),
    read_at _ (show q≤2*p+t by omega),(h.data.cut.g.right _) (2*p+t-q) (by omega),
    show 2*p+t-2*q=d+(t-e) by omega] at z
  have v := lightVal b.h.b.A (h.data.back b) b.h.raw.hv h.gap dp (by omega)
    (by omega) (show d+(t-e)≤q by omega) (by omega)
  rw [show 2*q+(d+(t-e))=2*p+t by omega] at v
  rw [v] at z
  have coin : b.h.K.coeff (d+(t-e))=b.h.b.A.coeff (d+(t-e)) := quiet _ h.gap (by omega)
  omega
end G112Audit
#check G112Audit.no_two
#print axioms G112Audit.no_two
#check G112Audit.lane_count
#print axioms G112Audit.lane_count
#check G112Audit.lane_eq
#print axioms G112Audit.lane_eq
