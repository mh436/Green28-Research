import FifthInterior24
import NormSide22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

def norm3 (P V D : ℤ[X]) (c : ℤ) := P^4*D+V*(P^3*D)+V^2*(P^2*D)+C c*(V^3*(P*D))

theorem norm_form {m P D : ℤ[X]} (t : ℕ) (top : m.coeff 4=1) (tr : m.coeff 3= -1) (sec : m.coeff 2=1) :
    word m P D 0 t=norm3 P (X^t) D (-m.coeff 1)+X^(4*t)*(C (m.coeff 0)*D) := by
  rw [word,third_expansion (k:=0) _ _ _ _ top]
  simp only [norm3,Nat.zero_add,mix,tr,sec,neg_neg,C_1,one_mul,pow_one,show 2*t=t*2 by omega,show 3*t=t*3 by omega,pow_mul]
  ring

theorem read_approx {P I F Q E : ℤ[X]} {N e : ℕ} (v : InverseAt P I N) (k : ℕ)
    (approx : F=P^k*Q+X^e*E) {i : ℤ} (fit : i<N) (low : i<e) :
    atZ (I^k*F) i=atZ Q i := by
  obtain ⟨T,w⟩:=v
  have e' : I^k*F=(P*I)^k*Q+X^e*(I^k*E):=by rw [approx,mul_pow];ring
  rw [e',atZ_add,atZ_shift,atZ_neg _ (show i-(e:ℤ)<0 by omega),add_zero,pow_early_int w _ _ fit]

theorem norm_flip_row {m P D I : ℤ[X]} {t s : ℕ} (v : InverseAt P I (4*t)) (ts : t≤s)
    (top : m.coeff 4=1) (tr : m.coeff 3= -1) (sec : m.coeff 2=1) {i : ℤ} (low : i<4*(t:ℤ)) :
    let F:=word m P D 0 t
    let c:= -m.coeff 1
    let q:=fun (k:ℕ) j=>atZ (I^k*F) j
    atZ (word m P D 0 s) i=atZ F i+q 1 (i-s)-q 1 (i-t)+q 2 (i-2*s)-q 2 (i-t-s)+
      (1-c)*q 3 (i-3*t)-q 3 (i-t-2*s)+c*q 3 (i-3*s) := by
  let F:=word m P D 0 t
  let c:= -m.coeff 1
  let U:ℤ[X]:=X^t
  let V:ℤ[X]:=X^s
  let N:=C (m.coeff 0)*D
  let Q:=P^3*D+U*(P^2*D)+U^2*(P*D)
  let J:=P^2*D+U*(P*D)
  let K:=P*D
  have shifts (j n : ℕ) : (X:ℤ[X])^(j*n)=(X^n)^j:=by rw [Nat.mul_comm,pow_mul]
  have f : F=norm3 P U D c+U^4*N:=by simpa only [F,U,N,c,←shifts] using (norm_form (P:=P) (D:=D) t top tr sec)
  have q (j:ℤ) (lt : j<3*(t:ℤ)) : atZ (I^1*F) j=atZ Q j:=by
    apply read_approx v 1 (E:=C c*P*D+U*N) _ (by push_cast;omega) (by exact_mod_cast lt)
    rw [f,shifts];dsimp only [norm3,Q,U];ring
  have j' (j:ℤ) (lt : j<2*(t:ℤ)) : atZ (I^2*F) j=atZ J j:=by
    apply read_approx v 2 (E:=P^2*D+U*(C c*P*D)+U^2*N) _ (by push_cast;omega) (by exact_mod_cast lt)
    rw [f,shifts];dsimp only [norm3,J,U];ring
  have k' (j:ℤ) (lt : j<(t:ℤ)) : atZ (I^3*F) j=atZ K j:=by
    apply read_approx v 3 (e:=t) (E:=P^3*D+U*(P^2*D)+U^2*(C c*P*D)+U^3*N) _ (by push_cast;omega) lt
    rw [f];dsimp only [norm3,K,U];ring
  have high (v:ℕ) (le : t≤v) : atZ (word m P D 0 v) i=atZ (norm3 P (X^v) D c) i:=by
    rw [norm_form _ top tr sec,atZ_add,atZ_shift,atZ_neg _ (show i-((4*v:ℕ):ℤ)<0 by omega),add_zero]
  have diff : norm3 P V D c=norm3 P U D c+
      X^s*Q-X^t*Q+X^(2*s)*J-X^(t+s)*J+
      C (1-c)*(X^(3*t)*K)-X^(t+2*s)*K+C c*(X^(3*s)*K):=by
    dsimp only [norm3,Q,J,K,U,V]
    simp only [shifts 2,shifts 3,pow_add,map_sub,map_one];ring
  dsimp only
  change atZ (word m P D 0 s) i=atZ F i+atZ (I^1*F) _-atZ (I^1*F) _+atZ (I^2*F) _-atZ (I^2*F) _+
    (1-c)*atZ (I^3*F) _-atZ (I^3*F) _+c*atZ (I^3*F) _
  rw [high s ts,show atZ F i=_ from high t le_rfl,diff,q _ (by omega),q _ (by omega),
    j' _ (by omega),j' _ (by omega),k' _ (by omega),k' _ (by omega),k' _ (by omega)]
  simp only [atZ_add,atZ_sub,atZ_shift,atZ_scalar,Nat.cast_mul,Nat.cast_add,Nat.cast_ofNat]
  rw [show i-((t:ℤ)+s)=i-t-s by ring,show i-((t:ℤ)+2*s)=i-t-2*s by ring]

end Green28R24
