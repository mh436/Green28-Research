import Cube103

/- Multiplication by p+q a+r a^2 has odd determinant mod 2 unless all
   three inputs are even. This gives independence by descent. -/
namespace G103
def det3 (p q r : ℤ) : ℤ :=
  p*((p-r)^2+q^2-q*r) + r*(r^2-p*q) + q*(q^2-p*r+r^2)
theorem parity (p : ℤ) : ∃ x : ℤ, p=2*x ∨ p=2*x+1 := by
  exact ⟨p/2,by omega⟩

theorem det3_even (p q r : ℤ) (h : det3 p q r = 0) :
    ∃ x y z : ℤ, p=2*x ∧ q=2*y ∧ r=2*z := by
  obtain ⟨x,hx⟩ := parity p
  obtain ⟨y,hy⟩ := parity q
  obtain ⟨z,hz⟩ := parity r
  refine ⟨x,y,z,?_⟩
  rcases hx with rfl|rfl <;> rcases hy with rfl|rfl <;> rcases hz with rfl|rfl
  · exact ⟨rfl,rfl,rfl⟩
  all_goals
    unfold det3 at h
    ring_nf at h
    omega

theorem det3_zero (p q r : ℤ) (h : det3 p q r = 0) :
    p=0 ∧ q=0 ∧ r=0 := by
  by_cases t : p=0 ∧ q=0 ∧ r=0
  · exact t
  obtain ⟨x,y,z,hx,hy,hz⟩ := det3_even p q r h
  subst p q r
  have hh : 8*det3 x y z = 0 := by
    rw [← h]; unfold det3; ring
  obtain ⟨e,f,g⟩ := det3_zero x y z (by omega)
  omega
termination_by p.natAbs + q.natAbs + r.natAbs
decreasing_by omega

theorem independent3 {a : ℝ} (h : Root a) {p q r : ℤ}
    (e : (p:ℝ)+q*a+r*a^2 = 0) : p=0 ∧ q=0 ∧ r=0 := by
  let x : K := ⟨p,q,r⟩
  let y : K := ⟨(p-r)^2+q^2-q*r,r^2-p*q,q^2-p*r+r^2⟩
  have g : x.times y = K.ofZ (det3 p q r) := by
    simp only [x,y,K.times,K.ofZ,det3,K.mk.injEq]
    exact ⟨by ring,by ring,by ring⟩
  have e' : x.val a=0 := e
  have vanish := K.v_times h x y
  rw [g,K.v_ofZ,e',zero_mul] at vanish
  exact det3_zero _ _ _ (by exact_mod_cast vanish)

end G103
