import FiveAlign109R
import Turn109R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108
namespace G109Audit
variable {s t : ℕ} {U V R W : ZP} {a : ℝ} {B : RP}

theorem translated_five {D i j l u v h k : ℕ} (st : s<t) (d' : h<D-s) (d : l<D-t)
    (p : i+t=u+s) (q : j+t=v+s) (r : l+t=h+s) :
    (X^s+X^i+X^j+X^l+X^(D-t) : ZP).coeff (s+k) =
    (X^t+X^u+X^v+X^h+X^(D-s) : ZP).coeff (t+k) := by
  simp only [coeff_add,coeff_X_pow,
    show (s+k=s)↔(t+k=t) by omega,show (s+k=i)↔(t+k=u) by omega,
    show (s+k=j)↔(t+k=v) by omega,show (s+k=l)↔(t+k=h) by omega,
    show (s+k=D-t)↔(t+k=D-s) by omega]

theorem reflectedFive (d : Bridge U V R W)
    (hs : First s V) (ht : First t W) (st : s<t) (c : V.support.card=5) :
    W=reflect U.natDegree V ∧ R=reflect U.natDegree U := by
  obtain ⟨i,j,l,hi,hij,hjl,hl,f⟩ := fivePos hs d.f.raw.hv c
  obtain ⟨u,v,h,hu,huv,hvh,hh,g⟩ := fivePos ht d.h.raw.hv (d.size.trans c)
  obtain ⟨k,_,_,ne,_⟩ := d.rooted hs ht st
  have a1 := d.width ht
  have a2 := d.rev.width hs
  rw [d.deg] at a2
  have l1 : l<U.natDegree-t := by omega
  have h1 : h<U.natDegree-s := by omega
  rw [show V.natDegree=U.natDegree-t by omega] at f
  rw [show W.natDegree=U.natDegree-s by omega] at g
  have p := d.corr
  rw [f,g] at p
  rcases five_align hi hij hjl l1 hu huv hvh h1 p with ⟨x,y,z⟩|⟨x,y,z⟩
  · rw [f,g] at ne
    exact False.elim (ne (translated_five st h1 l1 x y z))
  have w : W=reflect U.natDegree V := by
    rw [f,g,reflect_add,reflect_add,reflect_add,reflect_add,
      monoRef (show s≤U.natDegree by omega),monoRef (show i≤U.natDegree by omega),
      monoRef (show j≤U.natDegree by omega),monoRef (show l≤U.natDegree by omega),
      monoRef (Nat.sub_le _ _),Nat.sub_sub_self (show t≤U.natDegree by omega),x,y,z]
    ac_rfl
  exact ⟨w,d.transfer w⟩

theorem shortFive (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3)
    (hs : First s V) (ht : First t (reflect U.natDegree V))
    (five : V.support.card=5)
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
    · exact reflectedFive d hs hw st five
    obtain ⟨w,u⟩ := reflectedFive d.rev hw hs ts (d.size.trans five)
    have w0 := congrArg (reflect U.natDegree) w
    rw [twice] at w0
    exact ⟨w0.symm,u⟩
  refine ⟨turn.2,Finset.disjoint_left.mpr ?_⟩
  rw [←turn.1]
  intro i w v
  have := G109.zone d hs hw v w
  omega

end G109Audit
#check G109Audit.reflectedFive
#print axioms G109Audit.reflectedFive
#check G109Audit.shortFive
#print axioms G109Audit.shortFive
