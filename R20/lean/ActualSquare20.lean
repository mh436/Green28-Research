import ThreeValues20
import SquareCover20
noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18 Green28R19
namespace Green28R20

def offsets (A : Poly) (t : ℕ) := (units A).image (fun i : ℕ=>(i:ℤ)-t)

structure SquareFrame (D E W : Finset ℤ) : Prop where
  sub : W⊆E
  cap : ∀y,(pred D E y).card≤2
  high : ∀y,2≤(pred D E y).card → y∈W
  rows : ∀y∈E,(pred D E y).card=1+(if y∈W then 1 else 0)

theorem word_square_frame {u w : ℝ} (Q : Word u w) {B : Poly} (hb : Q.β=zcoeff B)
    (F : Family.Matches u w (.second 2)) :
    SquareFrame (steps Q) (mark B u∪mark B w) (mark B w) := by
  let E:=mark B u∪mark B w
  have wm (y : ℤ) : y∈mark B w ↔ Q.β y=w:=by rw [hb];exact mem_mark Q.alpha.wp.ne'
  have rm (y : ℤ) : y∈mark B u ↔ Q.β y=u:=by rw [hb];exact mem_mark Q.alpha.up.ne'
  have count (y : ℤ) : (pred (steps Q) E y).card=Q.cnt y u+Q.cnt y w:=
    pred_pair Q hb Q.alpha.up.ne' Q.alpha.wp.ne' Q.alpha.wu.symm y
  have wval {y} (e : Q.β y=w) : (pred (steps Q) E y).card=2:=(count y).trans (second_w_degree Q F e).1
  have other {y} (e : Q.β y≠w) : (pred (steps Q) E y).card≤1:=by rw [count];exact second_else_rule Q F e
  refine ⟨subset_union_right,?_,?_,?_⟩
  · intro y
    by_cases wj : Q.β y=w
    · exact (wval wj).le
    · exact (other wj).trans (by decide)
  · intro y big
    by_contra no
    have lo:=other (fun e=>no ((wm _).mpr e))
    change 2≤(pred (steps Q) E y).card at big
    omega
  · intro y ye
    split_ifs with yes
    · exact wval ((wm _).mp yes)
    · have ctr:=(rm y).mp ((mem_union.mp ye).resolve_right yes)
      have live : Q.Live y:=Or.inl (by rw [ctr];exact Q.alpha.up)
      have eq:=(Q.second_coords F live (X:=0) (Y:=1) (by simpa using ctr)).2
      change (pred (steps Q) E y).card=1+0
      rw [count]
      omega

theorem transfer_pred {E E' D : Finset ℤ} {b : ℤ} (move : ∀n,n∈E' ↔ n-b∈E) (y : ℤ) :
    (pred D E' y).card=(pred D E (y-b)).card := by
  have eq : pred D E' y=(pred D E (y-b)).image (·+b) := by
    ext j
    simp only [pred,mem_filter,mem_image,move]
    constructor
    · rintro ⟨e,d⟩
      exact ⟨j-b,⟨e,by rwa [show y-b-(j-b)=y-j by omega]⟩,by omega⟩
    · rintro ⟨k,⟨e,d⟩,rfl⟩
      exact ⟨by simpa using e,by rwa [show y-(k+b)=y-b-k by omega]⟩
  rw [eq,card_image_of_injective _ (show Function.Injective (·+b) from fun i j e=>by change i+b=j+b at e;omega)]

theorem original_square_frame {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (sole : fracs A={t}) (three : (weightValues B).card=3) :
    let u:=A.coeff t
    let W:=mark B (u*(1-u))
    SquareFrame (offsets A t) (mark B u∪W) W := by
  obtain ⟨a,b,U,V,su,sv,N⟩:=split_lowest ma mb ha hb bits
  have inj : Function.Injective (a+·):=fun _ _ e=>Nat.add_left_cancel e
  have one : (fracs A).card=1:=by rw [sole,card_singleton]
  rw [←su,fracs_shift,card_image_of_injective _ inj] at one
  obtain ⟨k,ok⟩:=card_eq_one.mp one
  have P : Single U V k:=⟨N,ok⟩
  have et : a+k=t:=by simpa [←su,fracs_shift,ok] using sole
  have ct : A.coeff t=U.coeff k:=by rw [←su,←et,coeff_X_pow_mul',if_pos (by omega),show a+k-a=k by omega]
  rw [←sv,weightValues_shift] at three
  obtain ⟨w,al,wt,all⟩:=alphabet_of_three P three
  obtain ⟨q,co⟩:=normalized_golden P three al wt all
  obtain ⟨Q,eu,et',ew⟩:=actual_word P three al wt all
  have F : Family.Matches (U.coeff k) w (.second 2):=⟨by decide,by norm_num;linarith only [q],co⟩
  have frame:=word_square_frame Q ew F
  have ds : offsets A t=steps Q:=by
    rw [offsets,steps,eu,et',←su,units_shift,image_image]
    apply image_congr
    intro i _
    dsimp
    omega
  have transport {x : ℝ} (nz : x≠0) (n : ℤ) : n∈mark B x ↔ n-b∈mark V x:=by
    rw [mem_mark nz,mem_mark nz,←sv,zcoeff_shift]
  let E:=mark V (U.coeff k)∪mark V w
  let E':=mark B (U.coeff k)∪mark B w
  have move (n : ℤ) : n∈E' ↔ n-b∈E :=by
    simp only [E',E,mem_union,transport al.up.ne',transport al.wp.ne']
  have cnt:=transfer_pred (D:=steps Q) move
  dsimp only
  rw [ct,←co,ds]
  refine ⟨subset_union_right,?_,?_,?_⟩
  · intro y
    exact (cnt y).le.trans (frame.cap _)
  · intro y h
    apply (transport al.wp.ne' y).mpr
    exact frame.high _ (by rw [←cnt y];exact h)
  · intro y m
    change (pred (steps Q) E' y).card=_
    rw [cnt,frame.rows _ ((move _).mp m)]
    simp only [transport al.wp.ne']

theorem actual_square_duality {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (sole : fracs A={t}) (three : (weightValues B).card=3) :
    let u:=A.coeff t
    let D:=offsets A t
    let W:=mark B (u*(1-u))
    let E:=mark B u∪W
    (∀x,(succ D E x).card≤2 ∧ (2≤(succ D E x).card→x∈E)) ∧
    (∀x∈E,1≤(succ D E x).card) ∧ ∀y∈W,∃ x∈E,(succ D E x).card=2 ∧ top D E x=y := by
  let F:=original_square_frame ma mb ha hb bits sole three
  exact ⟨golden_square_dual F.sub F.cap F.high F.rows,golden_square_cover F.sub F.cap F.high F.rows⟩
end Green28R20
