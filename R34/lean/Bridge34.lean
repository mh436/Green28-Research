import Coordinates34
import Walk34

noncomputable section
open Polynomial Green28
namespace Green28R34

variable {t : Row} {a : ℝ} {A B : Poly}

theorem Fits.trace (c : Fits t a A B) (rel : Cubic t a) (ind : Independent3 a) :
    ∃ tr : Trace t, (∀ i, A.coeff i = WeightA a (tr.L i)) ∧
      (∀ i, B.coeff i = WeightB a (tr.L i)) := by
  classical
  obtain ⟨L,st,leg,la,lb,N,fin⟩ := c.letters
  obtain ⟨U,u⟩ := realize (fun i => (L i).u) (N:=N) (by intro i h; simp [fin i h,zeroL])
  obtain ⟨V,v⟩ := realize (fun i => (L i).v) (N:=N) (by intro i h; simp [fin i h,zeroL])
  obtain ⟨P,w⟩ := realize (fun i => (L i).w) (N:=N) (by intro i h; simp [fin i h,zeroL])
  obtain ⟨Q,q⟩ := realize (fun i => (L i).q) (N:=N) (by intro i h; simp [fin i h,zeroL])
  obtain ⟨R,r⟩ := realize (fun i => (L i).r) (N:=N) (by intro i h; simp [fin i h,zeroL])
  obtain ⟨D',d⟩ := realize (fun i => D t (L i)) (N:=N) (by intro i h; simp [fin i h,D,zeroL])
  obtain ⟨T',e⟩ := realize (fun i => T t (L i)) (N:=N) (by intro i h; simp [fin i h,T,zeroL])
  obtain ⟨uq,ur⟩ := productEntries rel ind c.bits la lb u v w q r d e
  have u0 : U.coeff 0 = 1 := by rw [u,st]; rfl
  have d0 : D'.coeff 0 = 1 := by simp [d,st,D,origin]
  have t0 : T'.coeff 0 = 0 := by simp [e,st,T,origin]
  have ex : ∃ i, V.coeff i ≠ 0 := by
    obtain ⟨i,x⟩ := c.used
    have hi : 0 < i := Nat.pos_of_ne_zero (by
      intro he
      rw [he,c.a0] at x
      exact c.lt.ne x.symm)
    rcases vFlag a t (L i) (leg i hi) with ⟨_,g|g⟩ | ⟨g,_⟩
    · exact False.elim (c.pos.ne (g.symm.trans ((la i).symm.trans x)))
    · exact False.elim (c.lt.ne (x.symm.trans ((la i).trans g)))
    · exact ⟨i,by rw [v,g]; decide⟩
  let p := Nat.find ex
  have nz : V.coeff p ≠ 0 := Nat.find_spec ex
  have hp : 0 < p := by
    by_contra h
    apply nz
    rw [show p = 0 by omega,v,st]; rfl
  have quiet : Low V p := fun i hi => by
    by_contra h
    exact (Nat.not_le_of_lt hi) (Nat.find_min' ex h)
  have pv : (L p).v = 1 ∧ (L p).u = 0 :=
    (vFlag a t (L p) (leg p hp)).resolve_left (fun h => nz ((v p).trans h.1))
  obtain ⟨lq,eq⟩ := transmit u0 uq quiet (s:=0) (fun i hi => by omega)
  obtain ⟨lr,er⟩ := transmit u0 ur quiet (s:=0) (fun i hi => by omega)
  have low : Low T' p := by
    intro i hi
    rw [e,T,← q,← r, lq i hi, lr i hi, mul_zero,add_zero]
  rw [Nat.add_zero,q,d0,mul_one,v,pv.1] at eq
  rw [Nat.add_zero,r,t0,mul_zero] at er
  have hh : 0 ≤ WeightB a (L p) := (lb p) ▸ c.hb p
  have hj : WeightB a (L p) ≤ 1 := by
    rw [← lb]
    exact (le_add_of_nonneg_left (c.ha p)).trans (c.ends hp)
  have first := startingLetter a (L p) c.pos c.lt hh hj pv.2 pv.1 eq er
  exact ⟨⟨p,hp,⟨U,V,Q,R,D',T',u0,d0,uq,ur⟩,L,st,first,leg,quiet,low,u,v,q,r,d,e⟩,la,lb⟩

theorem impossible_of_screen (c : Fits t a A B) (rel : Cubic t a)
    (ind : Independent3 a) {depth : ℕ} (h : screen t depth = true) : False := by
  obtain ⟨tr,_,_⟩ := c.trace rel ind
  exact screen_sound tr depth h

end Green28R34
