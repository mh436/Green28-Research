import Late41
import AtThree41
import LateMath41

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40
namespace Green28R41

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

theorem contradiction_late (v : Live u) (g : Shape u) (s : Quiet u.b) (lt : 3*u.b.p<g.s) :
    False := by
  obtain ⟨l,k,m,q⟩ := late_params v g s lt
  obtain ⟨lo,hi⟩ := range_late u k l m
  obtain ⟨h,d,y,h0,d0,y0,og,oc,ofe⟩ := late_counts v g s lt
  have pos := (v.strict (show (u.b.L g.s).r≠0 from fun e => g.exceptional (.inl e))).1
  have r := late_arith lo hi (show 0<((u.b.L g.s).w:ℝ)-a*(u.b.L g.s).q+a^2*(u.b.L g.s).r
    from pos) g.exceptional h0 d0 y0 og oc ofe
  have last : loss u.t 1 (u.b.L g.s)≤0 := by
    simp only [loss,k,m]
    linarith only [r]
  apply loss_gap u.b 1
  · intro i
    rcases v.full g i with ⟨a,b,_⟩|⟨a,b,_⟩|⟨a,b,c⟩|⟨a,b,c⟩
    · norm_num [loss,a,b,m,k]
    · norm_num [loss,a,b,m,k]
    · norm_num [loss,a,b,c,m,k,q,s.third.w2]
    simpa only [loss,a,b,c] using (show loss u.t 1 (u.b.L g.s)≤0 from last)
  norm_num [loss,s.third.r2,q,s.third.w2,k,m]

theorem not_quiet (v : Live u) (g : Shape u) : ¬ Quiet u.b := by
  intro s
  rcases (third_or_later v g s).eq_or_lt with e|e
  · exact contradiction_three v g s e.symm
  exact contradiction_late v g s e

theorem only_two (v : Live u) (g : Shape u) : (u.b.L g.s).r=2 := by
  by_contra h
  exact not_quiet v g (gap_second v g h)

end Green28R41
