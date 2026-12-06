import DoubleRead25
import LayerCount25

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R24
namespace Green28R25

theorem first_extra {A B : Poly} {r a k : ℕ} {v : ℝ} {l t : ℤ} (S : Single A B r)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (kn : k+1<(minpoly ℤ (A.coeff r)).natDegree) (inB : v∈weightValues B)
    (left : PairRep (A.coeff r) k l ((-1:ℤ)^(k+1)) v)
    (right : PairRep (A.coeff r) k t ((-1:ℤ)^(k+1)) (B.coeff ((k+1)*r)))
    (unequal : l≠t) : Extra A B r a (k+1) := by
  have hi:=factor_integral S.ma S.mb S.bits r
  refine ⟨v,inB,_,pow_ne_zero _ (by decide),left.high,?_⟩
  intro s eq
  cases s
  · change v=B.coeff ((k+1)*r+0) at eq
    rw [Nat.add_zero] at eq
    exact unequal (left.compare hi kn right eq)
  · have rr:=tower_rep S au ap least (k+1) true
    rw [←eq] at rr
    have leads:=rep_unique hi kn left.high rr
    have b : false=true:=lead_injective (k+1) (by simpa only [towerLead,Bool.false_eq_true,if_false] using leads)
    contradiction

theorem Window.flat_first {A B : Poly} {r a N : ℕ} (W : Window A B r a N) (k : ℕ)
    (flat : r<2*a) (fit : (k+1)*r<N) :
    PairRep (A.coeff r) k ((-1:ℤ)^k) ((-1:ℤ)^(k+1)) (B.coeff ((k+1)*r)) := by
  have rf : r<N:=by rw [Nat.succ_mul] at fit;omega
  obtain ⟨g0,gr,fr⟩:=first_integer_rows W.S W.inv rf
  have one:=(lin_below_double (G:=W.G) W.inv W.mask W.flip rfl flat rf k)
  change W.G.coeff r=1 at gr
  rw [gr,fr] at one
  have row:=paired_row W.S W.inv k r (by have :=W.S.ends.1;omega) (by rwa [←Nat.succ_mul])
  change PairRep _ _ (_*(W.I^k*W.G).coeff r) (_*atZ (W.I^(k+1)*W.G) ((r:ℤ)-r)) _ at row
  have zero : atZ (W.I^(k+1)*W.G) 0=1:=by
    rw [show (0:ℤ)=(0:ℕ) by rfl,atZ_nat,mul_coeff_zero,zero_pow_coeff _ (W.inv.constant (mask_data W.S).2.2.1 (by omega)),g0,one_mul]
  simpa only [one,sub_self,mul_zero,add_zero,zero,mul_one,Nat.succ_mul] using row

theorem Window.touch_first {A B : Poly} {r a N : ℕ} (W : Window A B r a N) (k : ℕ)
    (touch : r=2*a) (fit : (k+1)*r<N) :
    PairRep (A.coeff r) k ((-1:ℤ)^k*(1+(k:ℤ)+(k.choose 2:ℤ))) ((-1:ℤ)^(k+1))
      (B.coeff ((k+1)*r)) := by
  have cap:2*a<N:=by rw [Nat.succ_mul,touch] at fit;omega
  have ap:=W.ap
  have er:a<r:=by omega
  have low:= (W.data er cap).1
  have v0:atZ B ((2*a:ℕ)-(r:ℤ))=1:=by rw [←touch,sub_self,show (0:ℤ)=(0:ℕ) by rfl,atZ_nat,W.S.b0]
  rw [v0] at low
  have e:atZ W.G ((2*a:ℕ)-(r:ℤ))=1:=by exact_mod_cast low
  obtain ⟨g,_,z⟩:=(W.data er cap).2.2.2.2.1 e
  have row:=W.double_pair er cap k (by rwa [←touch,←Nat.succ_mul])
  simp only [g,z,e,sub_zero,mul_one] at row
  simpa only [←touch,←Nat.succ_mul] using row

theorem empty_extra {A B : Poly} {r a k : ℕ} (S : Single A B r) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (early : a<r)
    (zero : atZ B ((2*a:ℕ)-(r:ℤ))=0)
    (enough : 3≤k ∨ (2≤k ∧ tailRead A B (2*a:ℕ)=0))
    (kn : k<(minpoly ℤ (A.coeff r)).natDegree) : Extra A B r a k := by
  let N:=k*r+2*a+1
  have cap:2*a<N:=by dsimp [N];omega
  obtain ⟨W⟩:=window_for S au ap least (N:=N) (by omega)
  obtain ⟨low,_,bit,weight,_,_⟩:=W.data early cap
  rw [zero] at low
  have e:atZ W.G ((2*a:ℕ)-(r:ℤ))=0:=by exact_mod_cast low
  have row:=W.double_pair early cap k (by dsimp [N];omega)
  rw [e,mul_zero] at row
  have raw:=double_inputs S early W.mask W.l0 W.flip W.k0 W.inv cap
  have g:0≤W.G.coeff (2*a):=by
    change _ ∧ atZ W.G ((2*a:ℕ)-(r:ℤ))≤W.G.coeff (2*a) ∧ _ at raw
    rw [e] at raw;exact raw.2.1
  have big:1<W.G.coeff (2*a)+(k:ℤ)*(1-W.z)+(k.choose 2:ℤ):=by
    rcases enough with kk|⟨kk,hole⟩
    · have three : 3≤k.choose 2:=(show (3:ℕ).choose 2=3 by decide) ▸ Nat.choose_le_choose 2 kk
      rcases bit with z|z <;> rw [z] <;> simp only [sub_zero,sub_self,mul_one,mul_zero] <;> omega
    · rw [hole] at weight
      have t : W.z=0:=by exact_mod_cast weight
      rw [t,sub_zero,mul_one];omega
  apply big_lead S au ap least (by rcases enough with h|⟨h,_⟩ <;> omega) kn big row.drop

theorem filled_extra {A B : Poly} {r a k : ℕ} (S : Single A B r) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (early : a<r) (below : r<2*a)
    (one : atZ B ((2*a:ℕ)-(r:ℤ))=1) (kp : 0<k) (kn : k+1<(minpoly ℤ (A.coeff r)).natDegree) :
    Extra A B r a (k+1) := by
  let N:=k*r+2*a+1
  have cap:2*a<N:=by dsimp [N];omega
  obtain ⟨W⟩:=window_for S au ap least (N:=N) (by omega)
  have info:=W.data early cap
  have low:=info.1
  rw [one] at low
  have e:atZ W.G ((2*a:ℕ)-(r:ℤ))=1:=by exact_mod_cast low
  obtain ⟨g,_,z⟩:=info.2.2.2.2.1 e
  have row:=W.double_pair early cap k (by dsimp [N];omega)
  rw [e,g,z,sub_zero,mul_one,mul_one] at row
  have f:=W.flat_first k below (by rw [Nat.succ_mul];dsimp [N];omega)
  have sign:(-1:ℤ)^k≠0:=pow_ne_zero _ (by decide)
  apply first_extra S au ap least kn (mem_image_of_mem _ (fractional_rep S (by omega) kn (pow_ne_zero _ (by decide)) row.high)) row f
  intro eq
  have x:1+(k:ℤ)+(k.choose 2:ℤ)=1:=mul_left_cancel₀ sign (by simpa using eq)
  omega

end Green28R25
