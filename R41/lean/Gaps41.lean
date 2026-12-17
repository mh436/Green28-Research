import Prefix41

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40
namespace Green28R41

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

theorem read_two {b : Book t} {x : ℕ} (h : x<b.p)
    (p : State b.b (mask b.p [1]) (2*b.p)) (e : ℤ)
    (s : State b.b (mask b.p [1,e]) (x+2*b.p)) :
    let d := (b.b.V-mask b.p [1,e]*b.b.U).coeff (x+2*b.p)
    d=(b.L (x+2*b.p)).v-((b.L (x+b.p)).u+e*(b.L x).u) ∧
    (b.L (x+2*b.p)).q=d+((b.L (x+b.p)).w+e*(b.L x).w) ∧
    (b.L (x+3*b.p)).r=2*d+(b.L (x+b.p)).w+(2*e+t.k)*(b.L x).w := by
  obtain ⟨r,q,_⟩ := before_p b h
  obtain ⟨_,yr,yq,zr,_⟩ := below_two p h
  obtain ⟨eq,now,peek⟩ := b.observe (j:=2) h [1,e] s
  simp [history,delta,dot,Now,D,T,r,q,yr,yq] at eq now peek
  rw [zr,now.2] at peek
  rw [show x+3*b.p=x+2*b.p+b.p by omega]
  simp only [coeff_sub]
  exact ⟨eq,now.2,by linarith only [peek]⟩

theorem gap_first (v : Live u) (g : Shape u) (no : (u.b.L g.s).r≠2) :
    State u.b.b (mask u.b.p [1]) (2*u.b.p) := by
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro hi
    by_cases sm : i < u.b.p+1
    · exact u.b.begin_read i sm
    let x := i-u.b.p
    have h : x<u.b.p := by dsimp [x];omega
    have pos : 0<x := by dsimp [x];omega
    have eq : x+u.b.p=i := by dsimp [x];omega
    have old : State u.b.b (mask u.b.p [1]) (x+u.b.p) := by
      rw [eq];exact fun j hj => ih j hj (hj.trans hi)
    obtain ⟨r,q,w⟩ := before_p u.b h
    obtain ⟨e,yr,yq,zr⟩ := read_one u.b h old
    have qbit := labels g (x+u.b.p)
    have rbit := labels g (x+2*u.b.p)
    have ban : (u.b.L x).w=1 → (u.b.L x).u=0 :=
      fun a => (v.ban pos ⟨a,q,r⟩).1
    have yv := (uv u.b (x+u.b.p)).2
    have ex := g.exceptional
    rw [←eq]
    unfold digit at *
    omega

theorem gap_second (v : Live u) (g : Shape u) (no : (u.b.L g.s).r≠2) :
    Quiet u.b := by
  have p := gap_first v g no
  obtain ⟨q2,_,_,s⟩ := prefix_one u.b p
  refine ⟨p,?_⟩
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro hi
    by_cases sm : i < 2*u.b.p+1
    · exact s i sm
    let x := i-2*u.b.p
    have h : x<u.b.p := by dsimp [x];omega
    have eq : x+2*u.b.p=i := by dsimp [x];omega
    have old : State u.b.b (mask u.b.p [1,(u.b.L (2*u.b.p)).v]) (x+2*u.b.p) := by
      rw [eq];exact fun j hj => ih j hj (hj.trans hi)
    obtain ⟨_,_,w⟩ := before_p u.b h
    obtain ⟨yv,yr,yq,zr,yw⟩ := below_two p h
    obtain ⟨e,zq,kr⟩ := read_two h p _ old
    have zlab := labels g (x+2*u.b.p)
    have ex := g.exceptional
    rw [←eq]
    rcases w with x0|x1
    · have rbit := labels g (x+3*u.b.p)
      rw [x0,mul_zero,add_zero] at zq kr
      have ban : (u.b.L (x+u.b.p)).w=1 →
          (u.b.L (x+u.b.p)).u=0 ∧ (u.b.L x).u=0 := by
        intro a
        obtain ⟨l,r⟩ := v.ban (show 0<x+u.b.p by omega) ⟨a,yq.trans x0,yr⟩
        exact ⟨l,yv.symm.trans r⟩
      have zv := (uv u.b (x+2*u.b.p)).2
      by_cases y : (u.b.L (x+u.b.p)).w=1
      · obtain ⟨l,r⟩ := ban y
        rw [l,r,mul_zero] at e
        unfold digit at *
        omega
      unfold digit at *
      omega
    rw [x1,mul_one,(u.b.legal (x+u.b.p) (by omega)).touch yr (yq.trans x1)] at zq
    unfold digit at *
    omega

end Green28R41
