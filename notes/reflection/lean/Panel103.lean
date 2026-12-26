import Cone103
import Pull103

namespace G103.Algebra
variable {a : ℝ}
def block (cap : Bool) (p d e : K) : Cone :=
  if cap then
    let t := (K.ofZ 4).times d
    let u := (K.ofZ 6).times (K.inv.times e)
    let l := (K.ofZ 9).times (K.inv.times (K.inv.times p))
    ⟨t,(t.plus t).plus u,(t.plus u).plus l⟩
  else ⟨d,e,p⟩

def panel (cap : Bool) (p l q z v u : K) : Strip :=
  let D := K.inv.times v
  let E := K.inv.times l
  let F := K.inv.times (K.inv.times q)
  let J := z.plus z
  ⟨block cap p u J,block cap p (u.plus D) (J.plus E),
   block cap p (((u.plus D).plus D).plus F) ((J.plus E).plus E)⟩

theorem block_bounded (h : Root a) (p d e : K) (t : ℝ) :
    (block true p d e).val a (1-t) t =
    4*(d.val a+(3*(1+a^2)*t/2)*e.val a+(3*(1+a^2)*t/2)^2*p.val a) := by
  simp [block,Cone.val,K.v_times h];ring

theorem block_free (p d e : K) (t : ℝ) :
    (block false p d e).val a 1 t = d.val a+t*e.val a+t^2*p.val a := by
  simp [block,Cone.val];ring

theorem panel_eq (h : Root a) {cap : Bool} (p l q z v u : K)
    (x y s w c : ℝ) (hb : ∀ i j, (block cap p i j).val a x y =
      c*(i.val a+w*j.val a+w^2*p.val a)) :
    (panel cap p l q z v u).val a x y s =
     c*(p.val a*w^2+2*w*(l.val a*((1+a^2)*s)+z.val a)+
       (q.val a*((1+a^2)*s)^2+2*((1+a^2)*s)*v.val a+u.val a)) := by
  simp only [panel,Strip.val,hb,K.v_plus,K.v_times h,K.v_inv]
  ring

theorem panel_ok (h : Root a) {cap : Bool} {p l q z v u : K} {n : ℕ}
    (hp : (panel cap p l q z v u).good n = true)
    {y w : ℝ} (hy : 0 ≤ y) (hy' : y ≤ 1+a^2) (hw : 0 ≤ w)
    (hw' : cap = true → 2*w ≤ 3*(1+a^2)) :
    0 ≤ p.val a*w^2+2*w*(l.val a*y+z.val a)+
      (q.val a*y^2+2*y*v.val a+u.val a) := by
  have b : 0 < 1+a^2 := by linarith only [sq_nonneg a]
  let s := y/(1+a^2)
  have hs := div_nonneg hy b.le
  have hs' := (div_le_one b).mpr hy'
  have e : (1+a^2)*s=y := mul_div_cancel₀ y b.ne'
  cases cap with
  | false =>
    have pr := Strip.safe h hp (show (0:ℝ) ≤ 1 by norm_num) hw hs hs'
    rw [panel_eq h p l q z v u 1 w s w 1 (by intros;rw [one_mul,block_free]),e,one_mul] at pr
    exact pr
  | true =>
    let t := 2*w/(3*(1+a^2))
    have ht : 0 ≤ t := div_nonneg (by linarith) (by linarith)
    have ht' : t ≤ 1 := (div_le_one (by linarith)).mpr (hw' rfl)
    have f : 3*(1+a^2)*t/2 = w := by
      rw [show 3*(1+a^2)*t = 2*w from mul_div_cancel₀ _ (by linarith)]
      ring
    have pr := Strip.safe h hp (sub_nonneg.mpr ht') ht hs hs'
    rw [panel_eq h p l q z v u (1-t) t s w 4 (by intros; rw [block_bounded h,f]),e] at pr
    linarith only [pr]

def tile (cap : Bool) (n : ℕ) (M : Q) (xs : List ℤ) : Bool :=
  match M with
  | (p,l::r)::(q,t)::S =>
    (panel cap p l q (lval r xs) (lval t xs) (zz S xs)).good n
  | _ => false

theorem tile_ok (h : Root a) {cap : Bool} {M : Q} {n : ℕ} {xs : List ℤ}
    (hp : tile cap n M xs = true)
    {y w : ℝ} (hy : 0 ≤ y) (hy' : y ≤ 1+a^2) (hw : 0 ≤ w)
    (hw' : cap = true → 2*w ≤ 3*(1+a^2)) :
    0 ≤ qeval a M (w::y::re xs) := by
  unfold tile at hp
  split at hp
  · rename_i p l r q t S
    have f := panel_ok h hp hy hy' hw hw'
    rw [lval_spec h,lval_spec h,zz_spec h] at f
    rw [qeval,qeval,lin]
    exact f
  · contradiction
end G103.Algebra
