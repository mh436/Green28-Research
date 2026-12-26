import Shift109R
import Dice109R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109 G103.Algebra.Zones109
namespace G109Audit
variable {s t : ℕ} {U V W : ZP} {a : ℝ} {B : RP}

def Advance (U V W : ZP) (s : ℕ) : Prop :=
    (∀ i, V.coeff i=1 → W.coeff (i+s)=1 →
       2*s≤i ∧ i+3*s≤U.natDegree ∧ 5*s≤U.natDegree) ∧
    (∀ i, U.coeff i=1 ∨ V.coeff i=1 → U.coeff (i+s)=0) ∧
    (∀ i, U.coeff i=1 → W.coeff (i+s)=0)

theorem advance (d : Bridge U V U W) (hs : First s V) : Advance U V W s := by
  have b : 0<d.f.B.coeff s := by rw [(d.f.b0 hs).2.2];exact sub_pos.mpr d.f.raw.lt
  refine ⟨fun _ v w => gap_shift d hs v w,?_,?_⟩
  · intro i a
    have pos := actPos d.f.raw.pos d.f.raw.hu d.f.raw.hv (i:=i)
      (a.imp (fun z => z.trans_ne one_ne_zero) (fun z => z.trans_ne one_ne_zero))
    apply (d.f.raw.hu _).resolve_right
    intro u
    have h := G109.heavyOnly d.f.raw u
    have one : (act d.f.a U V).coeff (i+s)=1 := by rw [realAct,u,h];simp
    exact saturated d.f.raw.am d.f.raw.hb d.f.raw.bin
      (show i+s+0=i+s by omega) (show i+s≠i by have := hs.pos;omega) one d.f.raw.b pos b
  intro i u
  apply (d.h.raw.hv _).resolve_right
  intro w
  have q := pair_le (bitNN d.f.raw.hu) d.f.raw.hb i s
  rw [lift_coeff,u,Int.cast_one,one_mul,
      G109.void d.f.raw d.h.raw.hv d.h.raw.dv.le d.f.flip w] at q
  exact b.not_le q

/-- d is the first disagreement between the two translated light sets. -/
def Frontier (U V W : ZP) (s t : ℕ) : Prop :=
  s<t ∧ ∃ d, 0<d ∧ 2*t+d≤5*s ∧ U.coeff (2*t+d)=0 ∧
    V.coeff (s+d)≠W.coeff (t+d) ∧
    (∀ j, j<d+2*(t-s) → V.coeff (s+j)=U.coeff j) ∧
    (∀ j, j<d → W.coeff (t+j)=U.coeff j)

theorem frontier (x : Bridge U V U W) (hs : First s V) (ht : First t W) (st : s<t) :
    Frontier U V W s t := by
  obtain ⟨n,y⟩ := cut (U:=U) (R:=U) hs ht st
  have z := x.arrives y
  obtain ⟨e,l⟩ := errSign ht x.h.raw.hu x.h.raw.hv x.h.raw.u z
  have m := y.five
  let d := n-2*t
  have dn : 2*t+d=n := by dsimp [d];omega
  have eq (j : ℕ) (h : j<d+2*(t-s)) : V.coeff (s+j)=U.coeff j := by
    have f := y.f (2*s+j) (by omega)
    rw [errat (by omega),show 2*s+j-s=s+j by omega,show 2*s+j-2*s=j by omega,sub_eq_zero] at f
    exact f
  refine ⟨st,d,by omega,by omega,by rw [dn];exact (x.exactAt y).2.1,?_,eq,?_⟩
  · rw [eq d (by omega),show t+d=n-t by omega]
    dsimp only [d];omega
  intro j h
  have f := y.g (2*t+j) (by omega)
  rw [errat (by omega),show 2*t+j-t=t+j by omega,show 2*t+j-2*t=j by omega,sub_eq_zero] at f
  exact f

theorem candidates (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3)
    (hs : First s V) (ht : First t (reflect U.natDegree V))
    (bad : ¬ Bounds U.natDegree (V.natDegree-s) (min s t) (max s t)) :
    Remaining U.support.card V.support.card ∧
    Packed U V (min s t) ∧ ((U.support.card:ℤ) ∣ 2*V.support.card * moment U) ∧
    ∃ W, Compatible U V W s t ∧ Nonempty (Bridge U V U W) ∧
      Advance U V W s ∧ Advance U W V t ∧
      (Frontier U V W s t ∨ Frontier U W V t s) := by
  obtain ⟨pk,_,ar,W,ok,_⟩ := residual c deg hs ht bad
  have rem : Remaining U.support.card V.support.card := by
    have cnt : ¬Counts U.support.card V.support.card := by
      intro hyp
      rcases G108.alternative c deg hs ht with w|model
      · unfold Wide at w
        apply bad;unfold Bounds;omega
      exact G103.Algebra.Zones109.reject ⟨c.pos,ratio c deg⟩ (Classical.choice model) (positive_card c.nv) hyp
    unfold Remaining
    unfold Counts at cnt
    omega
  refine ⟨rem,pk,ar,W,ok,?_⟩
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
  have matchW := mul_left_cancel₀ (nz0 c.u) ((G109.link el et c.u dt.le pal).trans ok.link.symm)
  have eqW := congrArg (reflect U.natDegree) matchW
  rw [twice,twice] at eqW
  rw [eqW] at d
  refine ⟨⟨d⟩,advance d hs,advance d.rev ok.first,?_⟩
  rcases lt_or_gt_of_ne ne with st|ts
  · exact Or.inl (frontier d hs ok.first st)
  exact Or.inr (frontier d.rev ok.first hs ts)
end G109Audit
#check G109Audit.advance
#print axioms G109Audit.advance
#check G109Audit.frontier
#print axioms G109Audit.frontier
#check G109Audit.candidates
#print axioms G109Audit.candidates
