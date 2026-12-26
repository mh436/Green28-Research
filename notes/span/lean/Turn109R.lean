import FourGaps109R
import Witness109
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108

namespace G109Audit
variable {s t : ℕ} {U V R W : ZP} {a : ℝ} {B : RP}

theorem reflectedFour (d : Bridge U V R W)
    (hs : First s V) (ht : First t W) (st : s<t) (c : V.support.card=4) :
    W=reflect U.natDegree V ∧ R=reflect U.natDegree U := by
  obtain ⟨i,j,hi,hij,hj,f⟩ := fourPos hs d.f.raw.hv c
  obtain ⟨u,v,hu,huv,hv,g⟩ := fourPos ht d.h.raw.hv (d.size.trans c)
  obtain ⟨k,hpos,_,ne,kv,kw,_⟩ := d.rooted hs ht st
  have a1 := d.width ht
  have a2 := d.rev.width hs
  rw [d.deg] at a2
  have j1 : j<U.natDegree-t := by omega
  have v1 : v<U.natDegree-s := by omega
  rw [show V.natDegree=U.natDegree-t by omega] at f
  rw [show W.natDegree=U.natDegree-s by omega] at g
  have p := d.corr
  rw [f,g] at p
  have h := congrArg (lowMoment U.natDegree) p
  rw [moment4 hu huv v1,moment4 hi hij j1] at h
  have dif : v-u=j-i := by omega
  rw [product4 hu huv v1,product4 hi hij j1,dif,
      show U.natDegree-t-s=U.natDegree-s-t by omega,Nat.add_comm t s,add_right_inj] at p
  have nz : (1+(X:ZP)^(j-i))*(1+X^(U.natDegree-s-t))≠0 := by
    intro z
    have q := congrArg (Polynomial.eval 1) z
    norm_num at q
  have r := mul_left_cancel₀ nz p
  have e := congrArg (fun X : ZP => X.coeff (i+t)) r
  simp only [coeff_add,coeff_X_pow,if_pos rfl] at e
  have no : u+s≠i+t := by
    intro eq
    rw [f,g] at ne
    simp only [coeff_add,coeff_X_pow] at ne
    have e1 : (s+k=i) ↔ (t+k=u) := by omega
    have e2 : (s+k=j) ↔ (t+k=v) := by omega
    simp only [if_neg (show s+k≠s by omega),if_neg (show t+k≠t by omega),
      if_neg (show s+k≠U.natDegree-t by omega),if_neg (show t+k≠U.natDegree-s by omega),e1,e2] at ne
    exact ne rfl
  have z : u=U.natDegree-j ∧ v=U.natDegree-i := by split_ifs at e <;> omega
  have eq : W=reflect U.natDegree V := by
    rw [f,g,reflect_add,reflect_add,reflect_add,monoRef (by omega),monoRef (by omega),
      monoRef (by omega),monoRef (by omega),Nat.sub_sub_self (by omega),z.1,z.2]
    ring
  exact ⟨eq,d.transfer eq⟩

theorem shortFour (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3)
    (hs : First s V) (ht : First t (reflect U.natDegree V))
    (four : V.support.card=4)
    (bad : ¬ Bounds U.natDegree (V.natDegree-s) (min s t) (max s t)) :
    U=reflect U.natDegree U ∧ Disjoint (reflect U.natDegree V).support V.support := by
  let F := mask (act a U V*B).support
  have eq : act a U V*B=liftR F := as_int c.bin
  have root := ratio c deg
  obtain ⟨L,T,E,dt,el,et,ef,⟨d⟩⟩ := G107.factorBridge c
    (indep c.integral (c.degree deg)) root (mask_bits _) eq
  obtain ⟨i,hw⟩ := existsFirst d.h.raw.hv d.h.raw.v d.h.raw.nv
  have dd := d.width hw
  have de := gapTop c.hv c.nv c.dv.le ht
  have h : i=t := by omega
  subst i
  obtain ⟨ne,rel,_⟩ := G106Audit.marker c deg hs ht
  have s0 := hs.pos
  have t0 := ht.pos
  have small : U.natDegree < 4*max s t+5 := by
    by_contra! h
    exact bad ⟨by omega,by omega,rel,by omega,h,by omega⟩
  have pal : reflect L.natDegree L=L := by
    by_contra n
    obtain ⟨_,k,hk,_,low⟩ := align d hs hw
    have large := gap el c.u low n
    omega
  have same : GCDMonoid.gcd U V * reflect L.natDegree L=U := by rw [pal,←el]
  rw [same] at d
  have turn : GCDMonoid.gcd U V * reflect L.natDegree T=reflect U.natDegree V ∧
      U=reflect U.natDegree U := by
    rcases lt_or_gt_of_ne (d.different hs hw) with st|ts
    · exact reflectedFour d hs hw st four
    obtain ⟨w,u⟩ := reflectedFour d.rev hw hs ts (d.size.trans four)
    have w0 := congrArg (reflect U.natDegree) w
    rw [twice] at w0
    exact ⟨w0.symm,u⟩
  refine ⟨turn.2,Finset.disjoint_left.mpr ?_⟩
  rw [←turn.1]
  intro i w v
  have := G109.zone d hs hw v w
  omega

theorem parityFour (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3)
    (hs : First s V) (ht : First t (reflect U.natDegree V))
    (four : V.support.card=4) (five : U.support.card=5)
    (bad : ¬ Bounds U.natDegree (V.natDegree-s) (min s t) (max s t)) :
    2 ∣ U.natDegree := by
  have eq := G109.moment_reflect (le_refl U.natDegree)
  rw [←(shortFour c deg hs ht four bad).1,sum_bits c.hu,five] at eq
  omega

end G109Audit
#check G109Audit.reflectedFour
#print axioms G109Audit.reflectedFour
#check G109Audit.shortFour
#print axioms G109Audit.shortFour
#check G109Audit.parityFour
#print axioms G109Audit.parityFour
