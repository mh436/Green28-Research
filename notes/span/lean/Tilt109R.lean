import Route109R
/- A nonnegative multiple of w is subtracted solely for bounding the
   search. Every remaining candidate is checked against the original score. -/
namespace G103.Algebra.Zones109
variable {a : ℝ}
def one6 : Lin := [K.zero,K.zero,K.zero,K.zero,K.zero,K.one]
def lowered (n : ℕ) (S : Q) : Q :=
  add S (qscale (K.ofZ (-(n:ℤ))) (cross gW one6))

def gapZone (n R : ℕ) (M : Q) (j : ℤ) (gate : Gate) : Bool :=
  let S := pull M (gap j)
  route gate R 5 (lowered n S) (gapFin false S)

theorem zone_ok (h : Root a) {M : Q} {j : ℤ} {n R : ℕ}
    (checked : Covered (gapZone n R M j)) (A P v t k : ℤ)
    (hw : 0 ≤ (v:ℝ)-a*t+(1+a^2)*k) :
    0 ≤ qeval a M [1,0,(j:ℝ),A,P,0,(v:ℝ)-a*t+(1+a^2)*k,
      (v:ℝ)-(a+(1+a^2))*((A:ℝ)-v-t)+(1+a^2)*j,-a*t+(1+a^2)*((P:ℝ)-t-k)] := by
  rw [← gap_act h,← pull_eval h]
  by_contra! bad
  let xs : List ℤ := [k,t,v,P,A,1]
  let S := pull M (gap j)
  have w : lin a gW (re xs) = (v:ℝ)-a*t+(1+a^2)*k := by
    simp [gW,xs,re,lin,hd];ring
  obtain ⟨gate,pick,ok⟩ := checked A
  have less : qeval a (lowered n S) (re xs) < 0 := by
    rw [lowered,add_eval h,scale_eval h,cross_eval h,w,K.v_ofZ]
    have eq : lin a one6 (re xs) = 1 := by simp [one6,lin,xs,re,hd]
    rw [eq,Int.cast_neg,Int.cast_natCast]
    apply add_neg_of_neg_of_nonpos bad
    exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (Nat.cast_nonneg _))
      (mul_nonneg (mul_nonneg (by norm_num) hw) zero_le_one)
  have ans : gapFin false S xs = true :=
    route_spec (gate:=gate) (R:=R) (M:=lowered n S) (post:=gapFin false S) h
      [k,t,v,P,A] rfl (fun _ => pick) ok less
  simp only [gapFin,Bool.or_eq_true,Bool.and_eq_true] at ans
  rcases ans with (yes|neg)|⟨hc,_⟩
  · have hh := K.cert h yes
    rw [zz_spec h] at hh
    exact (not_lt.mpr hh) bad
  · have hh := K.certPos h neg
    rw [K.v_neg,lval_spec h,w] at hh
    exact (not_lt.mpr hw) (neg_pos.mp hh)
  · contradiction

def litZone (n R depth : ℕ) (M : Q) (j : ℤ) (gate : Gate) : Bool :=
  let S := pull M (lit j)
  realSteps 2 S fun B =>
    realSteps 4 (add S (extra false n)) fun T =>
      route gate R 2 T (tile false depth B)

theorem litZone_ok (h : Root a) {M : Q} {j : ℤ} {n R depth : ℕ}
    (chk : Covered (litZone n R depth M j))
    (A P : ℤ) (y w η ω : ℝ)
    (hy : 0 ≤ y) (hy' : y ≤ 1+a^2) (hw : 0 ≤ w) :
    0 ≤ qeval a M [1,1,(j:ℝ),A,P,y,w,η,ω] := by
  rw [← lit_act,← pull_eval h]
  by_contra! bad
  let S := pull M (lit j)
  have less : qeval a (add S (extra false n)) [ω,η,w,y,P,A,1] < 0 := by
    rw [add_eval h]
    exact add_neg_of_neg_of_nonpos bad (extra_ok (cap:=false) h n A P y w η ω hy hy' hw (by simp))
  obtain ⟨gate,pick,chk⟩ := chk A
  unfold litZone at chk
  dsimp only at chk
  obtain ⟨B,chk',bad'⟩ := realSteps_spec (ys:=[w,y,P,A,1]) h [ω,η] rfl chk bad
  obtain ⟨T,chk'',bad''⟩ := realSteps_spec (ys:=re [P,A,1]) h [ω,η,w,y] rfl chk'
    (by simpa [re,S] using less)
  have pass := route_spec h [P,A] rfl (fun _ => pick) chk'' bad''
  have ok := tile_ok h pass hy hy' hw (by simp)
  apply (not_lt.mpr ok)
  simpa [re] using bad'

variable {M : Q}
theorem passZone {u v R S n m p t i j : ℕ} (ha : Root a)
    (gap0 : Covered (gapZone u R M 0)) (gap1 : Covered (gapZone v S M 1))
    (lit0 : Covered (litZone n p i M 0)) (lit1 : Covered (litZone m t j M 1)) :
    Pass a false M := by
  intro d g
  rw [pull_eval ha,project_spec]
  have yhi := g.Yhigh
  rcases g.Cbit with C|C
  · rw [C,Int.cast_zero,mul_zero] at yhi
    have y0 := le_antisymm yhi g.Ylow
    have rel : ((d.u+d.l:ℤ):ℝ)+(-d.s:ℤ)*a+d.l*a^2=0 := by
      push_cast;unfold Col.y at y0;linarith only [y0]
    obtain ⟨ul,ms,el⟩ := independent3 ha rel
    have es : d.s=0 := by omega
    have eu : d.u=0 := by omega
    have ez : d.z=0 := by unfold Col.c at C;omega
    have eη : d.η a = (d.v:ℝ)-(a+(1+a^2))*((d.A:ℝ)-d.v-d.t)+(1+a^2)*d.h := by
      simp [Col.η,Col.h,Col.A,eu,ez,es];ring
    have eω : d.ω a = -a*d.t+(1+a^2)*((d.P:ℝ)-d.t-d.k) := by
      simp [Col.ω,Col.P,eu,es,el];left;ring
    rw [C,Int.cast_zero,y0,eη,eω]
    rcases g.Hbit with H|H
    · rw [H]
      exact zone_ok ha gap0 d.A d.P d.v d.t d.k g.Wlow
    · rw [H]
      exact zone_ok ha gap1 d.A d.P d.v d.t d.k g.Wlow
  · rw [C,Int.cast_one,mul_one] at yhi
    rw [C,Int.cast_one]
    rcases g.Hbit with H|H
    · rw [H]
      exact litZone_ok ha lit0 _ _ _ _ _ _ g.Ylow yhi g.Wlow
    · rw [H]
      exact litZone_ok ha lit1 _ _ _ _ _ _ g.Ylow yhi g.Wlow

end G103.Algebra.Zones109
