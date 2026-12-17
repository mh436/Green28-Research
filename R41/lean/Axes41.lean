import Shape41
import Rows41

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40
namespace Green28R41

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

theorem early_ban (v : Live u) (g : Shape u) {i j : ℕ}
    (h : i+j=u.b.p ∨ i+j=2*u.b.p ∨ i+j=3*u.b.p)
    (z : Z (u.b.L j)) : (u.b.L i).u=0 := by
  rcases h with h|h|h
  · exact v.no_uz (n:=0) (by omega) (by simp [u.b.start,WeightB,origin]) z
  · exact v.no_uz (n:=u.b.p) (by omega)
      (by simp [u.b.first,WeightB,touch];linarith [u.lt]) z
  exact v.no_uz (n:=2*u.b.p) (by omega) (v.strict (by rw [g.second];decide)).1 z

theorem read_three (v : Live u) (g : Shape u) (s : Quiet u.b) :
    (u.b.L (3*u.b.p)).w=1+u.t.l := by
  let p := u.b.p
  have hp : 0<p := u.b.hp
  have hm : line u.b cw (3*p)=1 := by
    rw [show 3*p=p+2*p by omega]
    exact v.hit (v.strict (by rw [g.second];decide)).1
  let S : Finset (ℕ×ℕ) := {(0,3*p),(p,2*p)}
  have sub : S⊆antidiagonal (3*p) := by
    intro z hz
    simp only [S,mem_insert,mem_singleton] at hz
    rcases hz with rfl|rfl <;> rw [mem_antidiagonal] <;> dsimp <;> omega
  have small : ∑ z∈S, wr u.b cw z = line u.b cw (3*p) := by
    apply sum_subset sub
    rintro ⟨i,j⟩ h out
    have eq : i+j=3*p := mem_antidiagonal.mp h
    simp only [S,mem_insert,mem_singleton,Prod.mk.injEq] at out
    have lt : j<3*p := by omega
    obtain ⟨_,w,key⟩ := before_three v g s lt
    have left : (u.b.L i).u*(u.b.L j).w=0 := by
      rcases w with w|w
      · rw [w,mul_zero]
      obtain ⟨k,z,hk⟩ := key w
      rw [early_ban v g (i:=i) (by change i+k=p ∨ i+k=2*p ∨ i+k=3*p;omega) z,zero_mul]
    have right : u.t.l*(u.b.L i).v*(u.b.L j).r=0 := by
      by_cases hi : i<p
      · rw [←u.b.v,u.b.quiet i hi,mul_zero,zero_mul]
      rw [←u.b.r,u.b.second.1 j (show j<2*p by omega),mul_zero]
    exact sub_eq_zero.mpr (left.trans right.symm)
  have ne : (0,3*p)≠(p,2*p) := by simp [hp.ne]
  rw [hm] at small
  simp only [S,sum_insert (by simpa using ne : (0,3*p)∉({(p,2*p)}:Finset (ℕ×ℕ))),
    sum_singleton,wr,cw,p,u.b.start,u.b.first,g.second,origin,touch] at small
  linarith

theorem away_u (v : Live u) (g : Shape u) (s : Quiet u.b) (eq : g.s=3*u.b.p)
    {i j : ℕ} (e : i+j=4*u.b.p) (hi : 0<i) (x : (u.b.L i).u=1) : (u.b.L j).r=0 := by
  rcases before_four g s eq (i:=j) (by omega) with h|⟨_,k,z,h⟩|⟨_,k,z,h⟩
  · exact h
  · have := early_ban v g (i:=i) (by omega) z
    omega
  have := early_ban v g (i:=i) (by omega) z
  omega

theorem away_v (v : Live u) (g : Shape u) (s : Quiet u.b) (eq : g.s=3*u.b.p)
    {i j : ℕ} (e : i+j=4*u.b.p) (n1 : i≠u.b.p) (n2 : i≠2*u.b.p)
    (x : (u.b.L i).v=1) : (u.b.L j).r=0 := by
  have hi : u.b.p<i := by
    by_contra h
    rw [←u.b.v,u.b.quiet _ (by omega)] at x
    contradiction
  rcases before_four g s eq (i:=j) (by omega) with h|⟨_,k,z,h⟩|⟨_,k,_,h⟩
  · exact h
  · obtain ⟨y,hy,rfl⟩ : ∃ y, y<u.b.p ∧ i=y+u.b.p := ⟨i-u.b.p,by omega,by omega⟩
    have h0 := (below_two s.1 hy).1
    have := early_ban v g (i:=y) (by omega) z
    omega
  omega

theorem away (v : Live u) (g : Shape u) (s : Quiet u.b) (eq : g.s=3*u.b.p)
    {i j : ℕ} (e : i+j=4*u.b.p) (hi : 0<i) (n1 : i≠u.b.p) (n2 : i≠2*u.b.p) :
    0 ≤ cw u.t (u.b.L i) (u.b.L j) ∧ 0 ≤ sw u.t (u.b.L i) (u.b.L j) := by
  have h : (u.b.L j).r=0 → 0≤(u.b.L j).w ∧ 0≤(u.b.L j).w-(u.b.L j).q := by
    have := v.full g j
    have := g.exceptional
    unfold digit at *
    omega
  obtain ⟨u1,v1⟩ := uv u.b i
  unfold cw sw
  by_cases r : (u.b.L j).r=0
  · obtain ⟨w,q⟩ := h r
    rcases u1 with u1|u1 <;> rcases v1 with v1|v1 <;> simp [u1,v1,r] <;> omega
  have u0 := u1.resolve_right (fun x => r (away_u v g s eq e hi x))
  have v0 := v1.resolve_right (fun x => r (away_v v g s eq e n1 n2 x))
  simp [u0,v0]

end Green28R41
