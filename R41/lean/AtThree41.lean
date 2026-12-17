import Arithmetic41
import Four41
import Gram41

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40
namespace Green28R41

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

theorem impossible4 {m k q f e : ℤ} (c : ℝ) (_lo : 0<c) (hi : c<1)
    (neg : 0≤(e:ℝ)-c*f+c^2*(-1:ℤ))
    (h : q=0 ∧ k= -2 ∧ 5≤m ∧ 2≤m-3)
    (hw : e=3-m) (hf : f=2-m+q) : False := by
  have z : (5:ℝ)≤m := by exact_mod_cast h.2.2.1
  rw [hw,hf,h.1] at neg
  push_cast at neg
  nlinarith [mul_pos (sub_pos.mpr hi) (show 0<(m:ℝ)-3-c by linarith)]

theorem loss_here (b : Book t) (j : ℤ) (i : ℕ) (r : (b.L i).r≠0)
    (neg : ∀ n, loss t j (b.L n)≤0) (h : loss t j (b.L i)<0) : False := by
  obtain ⟨N,_,m,g⟩ := gram b j
  have hn : i≤N := (le_natDegree_of_ne_zero (show b.b.R.coeff i≠0 by rw [b.r];exact r)).trans m
  have bad := sum_neg' (s:=range (N+1)) (f:=fun i => loss t j (b.L i))
    (fun i _ => neg i) ⟨i,mem_range_succ_iff.mpr hn,h⟩
  exact (not_lt.mpr g) bad

theorem end_four (v : Live u) (g : Shape u) (s : Quiet u.b)
    (e : (u.b.L (2*u.b.p)).v=1) (k : u.t.k= -4)
    (r : (u.b.L g.s).r= -1) (f : (u.b.L g.s).q=3-u.t.m)
    (w : (u.b.L g.s).w=5-u.t.m) (m : u.t.m=5 ∨ u.t.m=6) : False := by
  have q : (u.b.L (2*u.b.p)).q=2 := by rw [s.third.q2,e];decide
  have spec (i : ℕ) := v.full g i
  simp only [r,f,w,q,s.third.w2] at spec
  rcases m with m|m
  · apply loss_here u.b 2 g.s (by rw [r];decide)
    · intro i
      rcases spec i with ⟨a,b,_⟩|⟨a,b,_⟩|⟨a,b,c⟩|⟨a,b,c⟩ <;>
        norm_num [loss,a,b,k,m] <;> norm_num [c,m]
    norm_num [loss,r,f,w,k,m]
  have le : u.b.b.R.eval 1≤0 := by
    apply loss_r u.b 2
    intro i
    rcases spec i with ⟨a,b,_⟩|⟨a,b,_⟩|⟨a,b,c⟩|⟨a,b,c⟩ <;>
      norm_num [loss,a,b,k,m] <;> norm_num [c,m]
  have h := mass_r u.b k m (fun i => by have := spec i;unfold digit at *;omega)
  omega

theorem contradiction_three (v : Live u) (g : Shape u) (s : Quiet u.b)
    (eq : g.s=3*u.b.p) : False := by
  have d := s.third
  have q := d.q2
  have w := d.w2
  have r : (u.b.L g.s).r=1+2*(u.b.L (2*u.b.p)).v+u.t.k := by rw [eq,d.r3]
  have f : (u.b.L g.s).q=(u.b.L (3*u.b.p)).v+1-u.t.m+(u.b.L (2*u.b.p)).v := by rw [eq,d.q3]
  have z : (u.b.L g.s).w=1+u.t.l := by rw [eq,read_three v g s]
  have slot : ∃ x y : ℤ, digit x ∧ digit y ∧ (u.b.L (4*u.b.p)).r=x+(u.b.L g.s).r*y ∧
      1+u.t.l≤(u.b.L (4*u.b.p)).w ∧
      -(u.b.L (2*u.b.p)).v*x+(u.t.m+u.t.l-(u.b.L (3*u.b.p)).v-(u.b.L (2*u.b.p)).v)*y≤
      (u.b.L (4*u.b.p)).w-(u.b.L (4*u.b.p)).q := by
    have l := u.neg
    rcases v.full g (4*u.b.p) with ⟨a,b,c⟩|⟨a,b,c⟩|⟨a,b,c⟩|⟨a,b,c⟩
    · refine ⟨0,0,.inl rfl,.inl rfl,?_⟩
      simp only [mul_zero,add_zero]
      unfold digit at c;omega
    · refine ⟨0,0,.inl rfl,.inl rfl,?_⟩
      simp only [mul_zero,add_zero];omega
    · refine ⟨1,0,.inr rfl,.inl rfl,?_⟩
      simp only [mul_zero,mul_one,add_zero];omega
    refine ⟨0,1,.inl rfl,.inr rfl,?_⟩
    simp only [mul_zero,mul_one,zero_add];omega
  obtain ⟨x,y,hx,hy,hit,wlo,lo⟩ := slot
  obtain ⟨c4,w4⟩ := read_four v g s eq
  have p := d.r4
  rw [d.q3,q] at p
  rw [z] at w4
  obtain ⟨rr,cc,ll,h⟩ := arithmetic (m:=u.t.m) (k:=u.t.k) (L:= -u.t.l) (z:=(u.b.L (4*u.b.p)).r)
    (w:=(u.b.L (4*u.b.p)).w) (q:=(u.b.L (4*u.b.p)).q)
    (neg_pos.mpr u.neg) (signs u) g.exceptional (uv u.b (3*u.b.p)).2
    (uv u.b (2*u.b.p)).2 r (by rw [eq];exact p)
    (by linarith only [c4]) (by linarith only [w4]) hx hy hit
    (by omega) (by linarith only [lo])
  rcases h with ⟨e,k,_,m⟩|⟨e,k,_,m⟩
  · have ge := v.lo g.s
    rw [WeightB,rr] at ge
    unfold digit at hy
    exact impossible4 (m:=u.t.m) a u.pos u.lt ge ⟨e,k,by omega,by omega⟩ (by omega) (by omega)
  unfold digit at hx
  exact end_four v g s e k rr (by omega) (by omega) (by omega)

end Green28R41
