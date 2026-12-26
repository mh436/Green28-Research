import Pair104
noncomputable section
open Polynomial Finset G103.Poly
namespace G104

variable {a : ℝ} {t m l : ℤ} {U V F R W H : ZP} {B : RP} {p : ℕ}

theorem agree (u : U.coeff 0=1) (r : R.coeff 0=1) (f : F.coeff 0=1)
    (bf : Bits F) (bh : Bits H) (low : Low p V) (low' : Low p W)
    (eq : nm t m l U V * H = F * nm t m l R W) : Low p (U-R) := by
  have tail (P T : ZP) (lo : Low p T) : Low p (nm t m l P T - P^3) := by
    rw [show nm t m l P T - P^3 = T*(C t*P^2+C m*P*T-C l*T^2) by unfold nm; ring]
    exact lo.right _
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro pn
    have z := n0 t m l u (low 0 (by omega))
    have h1 : Low n (U-R) := fun j hj => ih _ hj (by omega)
    let J := (U^2+U*R+R^2)*F
    have d : J.coeff 0=3 := by
      simp only [J,sq,coeff_mul_zero,coeff_add,u,r,f];norm_num
    let L := ((nm t m l U V - U^3)-(nm t m l R W - R^3))*F
    have hl : Low p L := ((tail U V low).minus (tail R W low')).right _
    have e : (F-H)*nm t m l U V=(U-R)*J+L := by
      dsimp only [J,L]
      linear_combination -eq
    have w : Low n (F-H) := by
      apply Low.strip _ z
      rw [e];exact (h1.right _).plus (hl.mono pn.le)
    have k := congrArg (fun P : ZP => P.coeff n) e
    simp only [w.head,h1.head,z,d,coeff_add,hl n pn,coeff_sub] at k
    rw [coeff_sub]
    have := bf n
    have := bh n
    omega

theorem expanded (b : Table t m l a U V F B) (u : U.coeff 0=1)
    (hp : 0<p) (lo : Low p V) (lw : Low (p+1) W) (dd : Low (p+1) (U-R))
    (eq : nm t m l U V * H = F * nm t m l R W) (i : ℕ) (hi : i≤p+p) :
    F.coeff i-H.coeff i=3*((U-R)*b.A).coeff i+t*((V-W)*b.A).coeff i+m*(V*b.P).coeff i := by
  let E := 3*((U-R)*b.A)+C t*((V-W)*b.A)+C m*(V*b.P)
  have ee : (F-H-E)*nm t m l U V =
      (((U-R)*(U-R))*(-(2*U+R)) + ((U-R)*W)*(C t*(U+R))
       - (W*W)*(C m*R) - ((V*V)*V)*C l + (W*W)*(W*C l))*F := by
    dsimp only [E]
    linear_combination (norm := (simp only [nm]; ring)) -eq - 3*(U-R)*b.aa - C t*(V-W)*b.aa - C m*V*b.pp

  have hh : Low (p+p+1) (F-H-E) := by
    apply Low.strip _ (n0 t m l u (lo 0 hp))
    rw [ee]
    have x := (dd.prod dd).mono (show p+p+1≤_ by omega)
    have y := (dd.prod lw).mono (show p+p+1≤_ by omega)
    have z := (lw.prod lw).mono (show p+p+1≤_ by omega)
    have v := ((lo.prod lo).prod lo).mono (show p+p+1≤_ by omega)
    exact (((((x.right _).plus (y.right _)).minus (z.right _)).minus (v.right _)).plus (z.right _)).right _
  have h := hh i (by omega)
  rw [coeff_sub,coeff_sub,sub_eq_zero] at h
  rw [h]
  simp only [E,coeff_add,coeff_C_mul,show (3:ZP)=C (3:ℤ) by norm_num]

end G104
