import CapRows112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem third_off (b : Bridge U V U W) (h : Window b p q n d i j S e) :
    (V*(U*b.f.b.Q)).coeff (p+U.natDegree)=0 := by
  obtain ⟨top,sd,dist,lt,ei,ij,rd,span,st,rel,ne,an⟩ := wide_shape b h
  apply h.data.cut.hs.low.mul_zero
  intro k pk le nz
  by_cases ks : k=p
  · rw [ks,Nat.add_sub_cancel_left]
    by_contra no
    have one := b.f.part (rightHeavy b h.data) (le_refl _)
    rw [Nat.sub_self,b.f.raw.b] at one
    exact not_lt_of_ge one (b.f.hit no).2.2
  have vk := (b.f.raw.hv k).resolve_left nz
  have form := (h.data.form k).mp vk
  have wk : W.coeff (U.natDegree-k)=1 := (h.data.back b _).mpr (by omega)
  have z := (b.f.pre h.data.cut.hs h.data.cut.f (show p+U.natDegree-k<n by omega)).1
  rw [z,read_at _ (by omega)]
  let u := p+U.natDegree-k-2*p
  change (U*b.f.b.A).coeff u=0
  have small : u<p := by dsimp [u];omega
  rw [quiet _ h.gap (by omega)]
  rcases b.f.lowBit h.data.cut.hs small with v|v
  · exact v
  have o := G109Audit.shift b h.data.cut.hs h.data.cut.hs.at_s wk
    (show 0<b.f.B.coeff u by rw [v.2];norm_num) (by dsimp [u];omega)
  omega

theorem paid_upper (b : Bridge U V U W) (h : Window b p q n d i j S e) :
    (U*(b.f.F-b.f.K)).coeff (p+U.natDegree)≤3 := by
  obtain ⟨top,sd,dist,lt,ei,ij,rd,span,st,rel,ne,an⟩ := wide_shape b h
  have l := single_value b h ((h.data.form (p+i)).mpr (by omega)) le_rfl
  have m := single_value b h ((h.data.form (p+j)).mpr (by omega)) ij.le
  have r := single_value b h ((h.data.form (p+S)).mpr (by omega)) (by omega)
  rw [true_ledger,coeff_add,third_off b h,add_zero,sq,mul_assoc]
  have expand (P : ZP) :
      (V*P).coeff (p+U.natDegree) = P.coeff U.natDegree+
       P.coeff (U.natDegree-i)+P.coeff (U.natDegree-j)+P.coeff (U.natDegree-S) := by
    rw [G111.emit h.data.form b.f.raw.hv (by omega) ij (by omega)]
    simp only [add_mul,coeff_add,mul_comm (X^p) P,mul_comm (X^(p+i)) P,
      mul_comm (X^(p+j)) P,mul_comm (X^(p+S)) P,coeff_mul_X_pow',
      if_pos (show p≤p+U.natDegree by omega), if_pos (show p+i≤p+U.natDegree by omega),
      if_pos (show p+j≤p+U.natDegree by omega), if_pos (show p+S≤p+U.natDegree by omega),
      Nat.add_sub_cancel_left,Nat.add_sub_add_left]
  rw [expand,paid_end b h.data]
  omega
end G112Audit
#check G112Audit.third_off
#print axioms G112Audit.third_off
#check G112Audit.paid_upper
#print axioms G112Audit.paid_upper
