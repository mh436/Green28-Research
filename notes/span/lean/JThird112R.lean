import JMargin112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem pay_third (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (pj : p≤j+l) (sp : p=j+s) :
    1+read p S b.f.b.A ≤ b.f.b.A.coeff (d+s)+2*read s l b.f.b.A := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have k := kshort b h (show p<2*j by omega) (by omega) (by omega)
  have hs := h.data.cut.hs
  rw [read_at _ le_rfl,Nat.sub_self,b.f.k0,b.f.k2 hs h.data.cut.f (by omega)
    (by omega),(b.f.act_hit hs.at_s).1,read_at _ (show j≤p by omega),show p-j=s by omega] at k
  have g := long_pair b h (gain_id b.f) (show d+s<m by omega) (by omega) (by omega)
  rw [read_low (k:=c) (gain_low b.f h.data.cut.ht) (show 2*q+(d+s)<2*q+c by omega),
    read_at _ (show d≤d+s by omega),Nat.add_sub_cancel_left,
    read_change _ (y:=l) (j:=s) (show d+s+l=s+(d+l) by omega),
    read_lt _ (show d+s<S by omega),
    read_change _ (y:=S) (j:=p) (show d+s+S=p+2*d by omega),
    read_lt _ (show d+s<2*d+l by omega),read_lt _ (show d+s<d+S by omega),
    read_lt _ (show d+s<2*d+2*l by omega),read_lt _ (show d+s<q by omega),
    show 2*q+(d+s)=2*p+p by omega] at g
  have := (enough_pay (t:=2*p+p) b.f).2.2
  omega

theorem zero_before_j (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (pj : p≤j+l) :
    read p j b.f.b.A=0 ∧ (p=j+l ∨ read p S b.f.b.A=0) := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  by_cases a : p<j
  · exact ⟨read_lt _ a,Or.inr (read_lt _ (by omega))⟩
  obtain ⟨s,sp⟩ := Nat.exists_eq_add_of_le (Nat.le_of_not_gt a)
  have x := pay_third b h lq pj sp
  have k := small_mark b.f hs (show p<S+p by omega)
  have z := low_bit b.f hs (show d+s<p by omega)
  rw [read_at _ (by omega),show p-j=s by omega]
  by_cases sl : s=l
  · rw [sl,(low_four b h lq).2.1]
    exact ⟨rfl,Or.inl (by omega)⟩
  rw [read_lt _ (show s<l by omega)] at x
  refine ⟨?_,Or.inr (by omega)⟩
  obtain ⟨_,_,vj,vs,_⟩ := light_zeros b h
  have dl : b.f.b.A.coeff (d+s)=1 := by omega
  apply low_bank_zero b.f hs (by omega)
  intro hit
  exact G112.avoid b vs vj (by omega) hit (k:=d+s) (by omega)
    ((b.f.lowBit hs (show d+s<p by omega)).resolve_left (by omega)).2
end G112Audit
#check G112Audit.pay_third
#print axioms G112Audit.pay_third
#check G112Audit.zero_before_j
#print axioms G112Audit.zero_before_j
