import JMarks112R
import JSquare112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem high_floor (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (pj : p≤j+l) :
    6+2*read p d b.f.b.A+2*read p S b.f.b.A+read p (S+d) b.f.b.A ≤
      (eqpay b.f).coeff (n+p) := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  have eq := second_order b.f.b.aa.symm b.f.raw.u (heavy_quiet h.hc b.f.raw.hu)
    (lows lo) hs (show n+p<n-p+(n-p)+c by omega) cp.le
  have low := paid b.f hs lo h.alpha (by omega)
  rw [show n-p=p+j by omega,show n-2*p=j by omega] at low
  have qj := j_error b h b.f.b.A (show p+j<2*m-c by omega)
  rw [show 2*p+(p+j)=n+p by omega,read_at _ (show j≤p+j by omega),Nat.add_sub_cancel,
    (at_first b h).2,read_change _ (j:=p) (y:=d) (show p+j+d=p+S by omega),mark_middle b h] at qj
  rw [read_at _ (show 2*p≤n+p by omega),show n+p-2*p=p+j by omega,
    read_at _ (show 3*p≤n+p by omega),show n+p-3*p=j by omega,
    read_at _ (show p≤n+p by omega),Nat.add_sub_cancel,lo.head,h.alpha,b.f.a0,
    qj,dev_square b h,(zero_before_j b h lq pj).1] at eq
  rw [eqpay,coeff_sub]
  unfold Side.K at *
  omega

theorem high_sum (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (pj : p≤j+l) :
    (gain b.f).coeff (n+p)+(gain b.f).coeff (n+p-c) + b.f.b.A.coeff (p-c+d) =
    b.f.K.coeff (p+d)+read (p+d) q b.f.b.A+2+read p d b.f.b.A+
      read p (d+2*l) b.f.b.A+2*read p S b.f.b.A := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have g := long_pair b h (gain_id b.f) (show p+d<m by omega) (by omega) (by omega)
  rw [show 2*q+(p+d)=n+p by omega,read_at _ (show c≤n+p by omega),
    read_at _ (show d≤p+d by omega),Nat.add_sub_cancel,(at_first b h).2,
    read_change _ (j:=p) (y:=l) (show p+d+l=p+(d+l) by omega),(no_two_marks b h lq pj).1,
    read_change _ (j:=p) (y:=j) (show p+d+j=p+S by omega),(zero_before_j b h lq pj).1,
    read_change _ (j:=p) (y:=d) (show p+d+d=p+2*d by omega),
    read_change _ (j:=p) (y:=d+l) (show p+d+(d+l)=p+(2*d+l) by omega),(no_two_marks b h lq pj).2,
    read_change _ (j:=p) (y:=S) (show p+d+S=p+(d+S) by omega),
    read_change _ (j:=p) (y:=d+2*l) (show p+d+(d+2*l)=p+(2*d+2*l) by omega)] at g
  rw [Side.K,inner_k h.hc b.f.raw.hu _ (by omega),read_at _ (show c≤p+d by omega),
    show p+d-c=p-c+d by omega]
  omega
end G112Audit
#check G112Audit.high_floor
#print axioms G112Audit.high_floor
#check G112Audit.high_sum
#print axioms G112Audit.high_sum
