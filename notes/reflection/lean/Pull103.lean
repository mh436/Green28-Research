import Forms103

namespace G103.Algebra
variable {a : ℝ}
def cross : Lin → Lin → Q
| [],_ => []
| _::_,[] => []
| v::vs,w::ws => ((K.ofZ 2).times (v.times w),comb v w ws vs) :: cross vs ws

theorem cross_eval (h : Root a) (vs ws : Lin) (xs : List ℝ) :
    qeval a (cross vs ws) xs = 2*lin a vs xs*lin a ws xs := by
  induction vs generalizing ws xs with
  | nil => simp [cross,qeval,lin]
  | cons v vs ih =>
    cases ws with
    | nil => simp [cross,qeval,lin]
    | cons w ws =>
      cases xs with
      | nil => simp
      | cons x xs =>
        rw [cross,qeval,lin,lin,ih ws xs,lin_comb h,K.v_times h,K.v_times h,K.v_ofZ]
        norm_num; ring

def pull : Q → List Lin → Q
| [],_ => []
| _::_,[] => []
| (d,r)::rs,u::us => add (sqform d u) (add (cross u (linMap r us)) (pull rs us))

theorem pull_eval (h : Root a) (M : Q) (us : List Lin) (xs : List ℝ) :
    qeval a (pull M us) xs = qeval a M (act a us xs) := by
  induction M generalizing us with
  | nil => rfl
  | cons v vs ih =>
    obtain ⟨d,r⟩ := v
    cases us with
    | nil => rfl
    | cons u us =>
      rw [pull,add_eval h,add_eval h,cross_eval h,lin_transform h,sq_eval h,ih us]
      simp only [act,List.map,qeval]
      ring

def lval : Lin → List ℤ → K
| [],_ => K.zero
| _::_,[] => K.zero
| v::vs,x::xs => (v.times (K.ofZ x)).plus (lval vs xs)

def zz : Q → List ℤ → K
| [],_ => K.zero
| _::_,[] => K.zero
| (d,r)::rs,x::xs =>
  let s := K.ofZ x
  let t := lval r xs
  ((s.times ((d.times s).plus (t.plus t))).plus (zz rs xs))

noncomputable def re (xs : List ℤ) := xs.map (fun (i : ℤ) => (i:ℝ))

theorem lval_spec (h : Root a) (vs : Lin) (xs : List ℤ) :
    (lval vs xs).val a = lin a vs (re xs) := by
  induction vs generalizing xs with
  | nil => exact K.v_zero
  | cons v vs ih =>
    cases xs with
    | nil => exact K.v_zero
    | cons x xs =>
      simp only [lval,K.v_plus,K.v_times h,K.v_ofZ,ih,re,List.map,lin]

theorem zz_spec (h : Root a) (M : Q) (xs : List ℤ) :
    (zz M xs).val a = qeval a M (re xs) := by
  induction M generalizing xs with
  | nil => exact K.v_zero
  | cons v vs ih =>
    obtain ⟨d,r⟩ := v
    cases xs with
    | nil => exact K.v_zero
    | cons x xs =>
      simp only [zz,K.v_plus,K.v_times h,K.v_ofZ,lval_spec h,ih,re,List.map,qeval];ring
end G103.Algebra
