import Bounds112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem owe (b : Bridge U V U W) (h : Window b p q n d i j S e)
    (whereT : t=i ∨ t=j) :
    b.f.K.coeff (2*p+t)<0 := by
  obtain ⟨top,sd,dist,lt,ei,ij,rd,span,st,rel,ne,an⟩ := wide_shape b h
  have pay := b.f.frow h.data.cut.hs (lows h.data.cut.f)
     (show 2*p+t<n-p+(n-p) by omega) (by omega)
  rw [read_at _ (show 2*p≤2*p+t by omega),read_at _ (show 3*p≤2*p+t by omega),
    read_at _ (show p≤2*p+t by omega),(h.data.cut.f.right _) (2*p+t-p) (by omega),
    show 2*p+t-2*p=t by omega,show 2*p+t-3*p=t-p by omega,
    lightVal _ h.data.form b.f.raw.hv h.gap (by omega) ij (by omega) (by omega) (by omega)] at pay
  have p1 := b.f.k3 h.data.cut.hs h.data.cut.f (show t<n by omega) (by omega)
  have p2 := b.f.k3 h.data.cut.hs h.data.cut.f (show t-p<n by omega) (by omega)
  have bit := b.f.bf (2*p+t)
  have cost : 1≤read t i b.f.b.A+read t j b.f.b.A := by
    have r1 := read_flag b.f h.data.cut.hs (show t<p+i by omega)
    have r2 := read_flag b.f h.data.cut.hs (show t<p+j by omega)
    rcases whereT with m|m <;> subst t
    · rw [read_at _ (le_refl i),Nat.sub_self,b.f.a0];omega
    rw [read_at _ (le_refl j),Nat.sub_self,b.f.a0];omega
  omega

theorem array_due (b : Bridge U V U W) (h : Window b p q n d i j S e)
    (whereT : t=i ∨ t=j) :
    1 ≤ b.f.b.A.coeff (d+(t-e)) + b.f.b.A.coeff (t-e) + read (t-e) (j-i) b.f.b.A := by
  obtain ⟨top,sd,dist,lt,ei,ij,rd,span,st,rel,ne,an⟩ := wide_shape b h
  have neg := owe b h whereT
  have z := b.f.hrow h.data.cut.ht (lows h.data.cut.g) (same U (n+q)) (by omega)
    (show 2*p+t<n-q+(n-q) by omega) (by omega) (by omega)
  rw [sub_self,zero_mul,coeff_zero,read_lt _ (show 2*p+t<3*q by omega),
    read_at _ (show 2*q≤2*p+t by omega),read_at _ (show q≤2*p+t by omega),
    (h.data.cut.g.right _) (2*p+t-q) (by omega),show 2*p+t-2*q=d+(t-e) by omega] at z
  have w := lightVal b.f.b.A (h.data.back b) b.h.raw.hv h.gap (by omega)
    (by omega) (by omega) (show d+(t-e)≤q by omega) (by omega)
  rw [show 2*q+(d+(t-e))=2*p+t by omega,read_at _ (show d≤d+(t-e) by omega),
    show d+(t-e)-d=t-e by omega] at w
  have matchRead : read (d+(t-e)) (S-i) b.f.b.A=read (t-e) (j-i) b.f.b.A := by
    rcases le_or_gt (j-i) (t-e) with g|g
    · rw [read_at _ (by omega),read_at _ g,show d+(t-e)-(S-i)=t-e-(j-i) by omega]
    rw [read_lt _ (by omega),read_lt _ g]
  have tt : b.f.K.coeff (d+(t-e))=b.f.b.A.coeff (d+(t-e)) := quiet _ h.gap (by omega)
  have hi := b.f.bh (2*p+t)
  have u := b.f.lowBit h.data.cut.hs (show d+(t-e)<p by omega)
  omega
end G112Audit
#check G112Audit.owe
#print axioms G112Audit.owe
#check G112Audit.array_due
#print axioms G112Audit.array_due
