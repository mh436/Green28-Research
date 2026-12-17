import Gaps41

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40
namespace Green28R41

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

structure Deviation (b : Book t) where
  j : ℕ
  lo : b.p < j
  hi : j < 3*b.p
  off : j≠2*b.p
  prev : State b.b (mask b.p [1]) (min j (2*b.p))
  vj : (b.L j).v=1
  wj : (b.L j).w=1
  qj : (b.L j).q=1
  rj : (b.L j).r=0
  hit : (b.L (b.p+j)).r=2

theorem Deviation.matches {b : Book t} (d : Deviation b)
    {x : ℕ} (h : x<b.p) (l : x+b.p<d.j) :
    (b.L (x+b.p)).v=(b.L x).u ∧ (b.L (x+b.p)).r=0 ∧
    (b.L (x+b.p)).q=(b.L x).w ∧ (b.L (x+2*b.p)).r=(b.L x).w := by
  have lt : x+b.p<min d.j (2*b.p) := by omega
  obtain ⟨e,r,q,k⟩ := read_one b h (fun i hi => d.prev i (hi.trans lt))
  rw [d.prev _ lt] at e q k
  exact ⟨by omega,r,by omega,by omega⟩

theorem defect {b : Book t} {cs : List ℤ} {lo hi : ℕ}
    (s : State b.b (mask b.p cs) lo) (bad : ¬State b.b (mask b.p cs) hi) :
    ∃ i, lo ≤ i ∧ i < hi ∧ State b.b (mask b.p cs) i ∧
      (b.b.V-mask b.p cs*b.b.U).coeff i≠0 := by
  classical
  unfold State Low at bad
  push_neg at bad
  let i := Nat.find bad
  obtain ⟨h,e⟩ := Nat.find_spec bad
  refine ⟨i,le_of_not_gt (fun l => e (s _ l)),h,?_,e⟩
  intro j lt
  by_contra n
  exact not_le.mpr lt (Nat.find_min' bad ⟨lt.trans h,n⟩)

theorem dev (v : Live u) (g : Shape u) (no : ¬Quiet u.b) : Nonempty (Deviation u.b) := by
  have ex := g.exceptional
  by_cases p : State u.b.b (mask u.b.p [1]) (2*u.b.p)
  · obtain ⟨q2,_,_,s⟩ := prefix_one u.b p
    obtain ⟨i,lo,hi,old,n⟩ := defect s (show ¬State u.b.b
      (mask u.b.p [1,(u.b.L (2*u.b.p)).v]) (3*u.b.p) from fun h => no ⟨p,h⟩)
    obtain ⟨x,h,rfl⟩ : ∃ x, x<u.b.p ∧ i=x+2*u.b.p := ⟨i-2*u.b.p,by omega,by omega⟩
    obtain ⟨_,_,w⟩ := before_p u.b h
    obtain ⟨yv,yr,yq,zr,yw⟩ := below_two p h
    obtain ⟨e,zq,kr⟩ := read_two h p _ old
    have zlab := labels g (x+2*u.b.p)
    have zv := (uv u.b (x+2*u.b.p)).2
    rcases w with x0|x1
    · rw [x0,mul_zero,add_zero] at zq kr
      have y : (u.b.L (x+u.b.p)).w=0 := by
        apply yw.resolve_right
        intro a
        obtain ⟨l,r⟩ := v.ban (show 0<x+u.b.p by omega) ⟨a,yq.trans x0,yr⟩
        rw [l,yv.symm.trans r,mul_zero] at e
        unfold digit at *
        omega
      have b := (uv u.b (x+u.b.p)).1
      have c := (uv u.b (2*u.b.p)).2
      have d := (uv u.b x).1
      have low : 0≤(u.b.L (x+u.b.p)).u + (u.b.L (2*u.b.p)).v * (u.b.L x).u := by
        unfold digit at b c d
        exact add_nonneg (by omega) (mul_nonneg (by omega) (by omega))
      rw [x0] at zr
      unfold digit at *
      have z : (u.b.L (x+2*u.b.p)).q=1 := by omega
      refine ⟨⟨x+2*u.b.p,by omega,hi,by omega,?_,by omega,?_,z,zr,?_⟩⟩
      · rw [min_eq_right (by omega)]
        exact p
      · exact (u.b.legal _ (by omega)).touch zr z
      rw [show u.b.p+(x+2*u.b.p)=x+3*u.b.p by omega]
      omega
    rw [x1,mul_one,(u.b.legal (x+u.b.p) (by omega)).touch yr (yq.trans x1)] at zq
    unfold digit at *
    omega
  obtain ⟨i,lo,hi,old,n⟩ := defect u.b.begin_read p
  obtain ⟨x,h,rfl⟩ : ∃ x, x<u.b.p ∧ i=x+u.b.p := ⟨i-u.b.p,by omega,by omega⟩
  obtain ⟨r,q,w⟩ := before_p u.b h
  obtain ⟨e,yr,yq,zr⟩ := read_one u.b h old
  have qbit := labels g (x+u.b.p)
  have ban : (u.b.L x).w=1 → (u.b.L x).u=0 :=
    fun a => (v.ban (show 0<x by omega) ⟨a,q,r⟩).1
  have yv := (uv u.b (x+u.b.p)).2
  have xu := (uv u.b x).1
  unfold digit at *
  have y : (u.b.L (x+u.b.p)).q=1 := by omega
  refine ⟨⟨x+u.b.p,by omega,by omega,by omega,?_,by omega,?_,y,yr,?_⟩⟩
  · rw [min_eq_left hi.le]
    exact old
  · exact (u.b.legal _ (by omega)).touch yr y
  rw [show u.b.p+(x+u.b.p)=x+2*u.b.p by omega]
  omega

end Green28R41
