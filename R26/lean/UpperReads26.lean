import LowerReads26

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26.Reads
variable {A B : Poly} {t a : ℕ} (H : Reads A B t a)

theorem v_measure {k : ℤ} (early : k<t) (band : k<3*(a:ℤ)) :
    ∃T:ℤ,-1≤T ∧ T≤1 ∧ (T=1 → atZ B (k+a)=1) ∧
    (H.V (k+a):ℝ)=T+2*tailRead A B k-atZ B (k-a)-atZ B (k-2*a) := by
  let y:ℤ:=k+a
  have deep:=H.deep
  have tiny : y-t<a:=by dsimp [y];omega
  have q:=H.first (i:=y) (by dsimp [y];omega)
  rw [H.early 1 tiny] at q
  have row:=mass_row H.S y
  have ⟨f,fb,fe⟩ : ∃f:ℤ,(f=0 ∨ f=1) ∧ (f:ℝ)=atZ (A*B) y:=by
    rcases zread_binary H.S.bits y with z|o
    · exact ⟨0,Or.inl rfl,by simpa only [Int.cast_zero] using z.symm⟩
    · exact ⟨1,Or.inr rfl,by simpa only [Int.cast_one] using o.symm⟩
  have ⟨b,bb,be⟩ : ∃b:ℤ,(b=0 ∨ b=1) ∧ (b:ℝ)=atZ B (y-t):=by
    rcases zread_low H.S (show y-t<t by omega) with z|o
    · exact ⟨0,Or.inl rfl,by simpa only [Int.cast_zero] using z.symm⟩
    · exact ⟨1,Or.inr rfl,by simpa only [Int.cast_one] using o.symm⟩
  have zint : ((f-H.Q 1 y:ℤ):ℝ)=tailRead A B y:=by push_cast;linarith only [fe,q,row]
  have nn : 0≤f-H.Q 1 y:=by exact_mod_cast (show (0:ℝ)≤((f-H.Q 1 y:ℤ):ℝ) by rw [zint];exact (mass_bounds H.S y).1)
  have le : f-H.Q 1 y≤1:=by exact_mod_cast (show ((f-H.Q 1 y:ℤ):ℝ)≤1 by rw [zint];exact H.tail_upper y)
  have floor : b≤H.Q 1 y:=by
    rcases bb with rfl|rfl
    · exact_mod_cast (show (0:ℝ)≤H.Q 1 y by rw [q];exact add_nonneg (zread_nonneg H.S.hb _) (mul_nonneg H.S.positive.le (zread_nonneg H.S.hb _)))
    · have pos : (0:ℝ)<H.Q 1 y:=by rw [q,←be,Int.cast_one,mul_one];linarith only [zread_nonneg H.S.hb y,H.S.positive]
      have zz : 0<H.Q 1 y:=by exact_mod_cast pos
      omega
  let T:=H.Q 1 y-(f-H.Q 1 y)-b
  have Tform : (T:ℝ)=(H.Q 1 y:ℝ)-tailRead A B y-atZ B (y-t):=by dsimp only [T];push_cast at zint ⊢;rw [←zint,←be]
  refine ⟨T,by dsimp only [T];omega,by dsimp only [T];omega,?_,?_⟩
  · intro one
    have b0 : b=0:=by dsimp only [T] at one;omega
    have q1 : H.Q 1 y=1:=by dsimp only [T] at one;omega
    rw [q1,←be,b0,Int.cast_zero,Int.cast_one,mul_zero,add_zero] at q
    exact q.symm
  · have q2:=H.q2_front tiny (by dsimp [y];omega)
    have q3:=H.lowQ 2 tiny
    have e:=H.small4 (i:=y) (by dsimp [y];omega)
    rw [show y-a=k by dsimp [y];ring,show y-2*a=k-a by dsimp [y];ring,show y-3*a=k-2*a by dsimp [y];ring] at e
    change ((H.Q 2 y-H.Q 3 (y-t):ℤ):ℝ)=_
    rw [Int.cast_sub]
    linarith only [q2,q3,e,Tform,q]

theorem v_bounds {k : ℤ} (early : k<t) (band : k<3*(a:ℤ)) : -2≤H.V (k+a) ∧
    (H.Q 2 k= -1 → (1:ℝ)/2<A.coeff t → H.V (k+a)≤1) := by
  obtain ⟨T,lo,up,at1,eq⟩:=H.v_measure early band
  have adj:=H.adjacent (k-a)
  rw [show k-(a:ℤ)-a=k-2*a by ring] at adj
  have low : (-2:ℝ)≤H.V (k+a):=by
    linarith only [eq,(mass_bounds H.S k).1,adj,(show (-1:ℝ)≤T by exact_mod_cast lo)]
  refine ⟨by exact_mod_cast low,?_⟩
  intro neg half
  obtain ⟨hit,empty,copy⟩:=(H.early_j early band).2 neg
  obtain ⟨p,pu,pp,bp⟩:=tail_hit H.S early hit
  have pa : p=a:=by
    by_contra neq
    have start:=H.least _ pu pp
    have large : 2*a≤p:=by by_contra! lt;exact no_unit_between H.S H.pal H.au H.ap.ne' H.least (by omega) lt pu
    have hole:=H.reflected_hole (e:=k-p) (by omega) bp pu pp neq
    rw [show (t:ℤ)+(k-p)+p=t+k by ring,copy] at hole
    exact H.S.fraction.1 hole
  subst p
  have no : atZ B (k+a)≠1:=by
    intro one
    have bound:=(mass_bounds H.S ((t:ℤ)+(k+a))).2
    have read:=tail_slot H.S H.au H.ap.ne' ((t:ℤ)+(k+a))
    rw [show (t:ℤ)+(k+a)-a=t+k by ring,copy] at read
    rw [show (t:ℤ)+(k+a)-t=k+a by ring,one,mul_one] at bound
    linarith only [read,bound,half,zread_nonneg H.S.hb ((t:ℤ)+(k+a))]
  have high : T≤0:=by have nT : T≠1:=fun e=>no (at1 e);omega
  rw [bp,empty,hit] at eq
  exact_mod_cast (show (H.V (k+a):ℝ)≤1 by linarith only [eq,(show (T:ℝ)≤0 by exact_mod_cast high)])

end Green28R26.Reads
