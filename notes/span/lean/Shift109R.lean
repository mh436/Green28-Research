import Overlap109
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108
namespace G109Audit
variable {a : ℝ} {U V W : ZP} {B : RP} {s t i e r : ℕ}

theorem shadow (c : Input a U V B) (ind : Indep a) (root : a^3+a=1)
    (hs : First s V) (bw : Bits W) (dw : W.natDegree ≤ U.natDegree)
    (opp : Bin (act a (reflect U.natDegree U) (reflect U.natDegree W)*B))
    (v : V.coeff e=1) (w : W.coeff i=1) (b : 0<B.coeff r) (sum : e+r=i) :
    3*s ≤ i := by
  by_contra! lt
  have pc := pair_le c.am c.hb e r
  rw [sum] at pc
  have h := (c.bin i).resolve_left (ne_of_gt ((mul_pos (actPos c.pos c.hu c.hv
    (Or.inr (v.trans_ne one_ne_zero))) b).trans_le pc))
  exact (G109.early c ind root hs lt h).ne (G109.void c bw dw opp w).symm

theorem shift (d : Bridge U V U W) (hs : First s V)
    (v : V.coeff e=1) (w : W.coeff i=1) (b : 0<d.f.B.coeff r) (sum : e+r=i) :
    3*s≤i ∧ e+3*s≤U.natDegree ∧ 6*s≤U.natDegree+r := by
  have h1 := shadow d.f.raw d.f.ind d.f.cubic hs d.h.raw.hv d.h.raw.dv.le d.f.flip v w b sum
  let D := U.natDegree
  have iw : i≤D := (le_natDegree_of_ne_zero (w.trans_ne one_ne_zero)).trans d.h.raw.dv.le
  have ev : e≤D := (le_natDegree_of_ne_zero (v.trans_ne one_ne_zero)).trans d.f.raw.dv.le
  obtain ⟨dr,or',ow,dw'⟩ := ends d.h.raw.hu d.h.raw.u d.h.raw.dv d.h.raw.v
  have l : Input d.f.a (reflect D U) (reflect D W) d.f.B :=
    ⟨d.f.raw.pos,d.f.raw.lt,revbits d.h.raw.hu _,revbits d.h.raw.hv _,
      nonzero_reverse d.h.raw.nv _,dw',or',ow,d.f.raw.hb,d.f.raw.b,d.f.flip⟩
  obtain ⟨j,hj⟩ := existsFirst l.hv l.v l.nv
  have f := gapTop d.h.raw.hv d.h.raw.nv d.h.raw.dv.le hj
  have k := d.rev.width hs
  have j0 : j=s := by omega
  subst j
  have flip : Bin (act d.f.a (reflect (reflect D U).natDegree (reflect D U))
       (reflect (reflect D U).natDegree (reflect D V))*d.f.B) := by
    dsimp only [D];rw [dr,twice,twice];exact d.f.raw.bin
  have bv : (reflect D V).natDegree ≤ (reflect D U).natDegree :=
    (ends d.f.raw.hu d.f.raw.u d.f.raw.dv d.f.raw.v).2.2.2.le
  have h2 := shadow (i:=D-e) (e:=D-i) l d.f.ind d.f.cubic hj (revbits d.f.raw.hv D) bv flip
    (by rw [coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self iw,w])
    (by rw [coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self ev,v]) b (by omega)
  dsimp only [D] at *
  omega

theorem gap_shift (d : Bridge U V U W) (hs : First s V)
    (v : V.coeff e=1) (w : W.coeff (e+s)=1) :
    2*s≤e ∧ e+3*s≤U.natDegree ∧ 5*s≤U.natDegree := by
  have b : 0<d.f.B.coeff s := by rw [(d.f.b0 hs).2.2];exact sub_pos.mpr d.f.raw.lt
  have := shift d hs v w b rfl
  omega

theorem long_shift (d : Bridge U V U W) (hs : First s V) (ht : First t W)
    (st : s<t) (big : 5≤t) (small : U.natDegree < 4*t+5) :
    ∀ e ∈ W.support, e+t ∉ V.support := by
  intro j w v
  have h := gap_shift d.rev ht ((d.h.raw.hv _).resolve_left (mem_support_iff.mp w))
    ((d.f.raw.hv _).resolve_left (mem_support_iff.mp v))
  omega
end G109Audit
#check G109Audit.shift
#print axioms G109Audit.shift
#check G109Audit.gap_shift
#print axioms G109Audit.gap_shift
#check G109Audit.long_shift
#print axioms G109Audit.long_shift
