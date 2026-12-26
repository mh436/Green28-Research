import Cube103

/- Triangular quadratic forms. An entry (d,r) encodes d*x^2 + 2*x*(r·tail). -/
namespace G103
abbrev Lin := List K
abbrev Q := List (K × Lin)
namespace Algebra

variable {a : ℝ}

def hd : Lin → K
| [] => K.zero
| x::_ => x

def zhd : List ℤ → ℤ
| [] => 0
| x::_ => x

def ax (u : K) : Lin → Lin
| [] => []
| x::xs => u.times x :: ax u xs

def comb (p q : K) : Lin → Lin → Lin
| [], ys => ax q ys
| x::xs, ys => ((p.times x).plus (q.times (hd ys)))::comb p q xs ys.tail

noncomputable def lin (a : ℝ) : Lin → List ℝ → ℝ
| [],_ => 0
| _::_, [] => 0
| v::vs,x::xs => v.val a * x + lin a vs xs

@[simp] theorem lin_nil (vs : Lin) : lin a vs [] = 0 := by cases vs <;> rfl
@[simp] theorem lin_cons (vs : Lin) (x : ℝ) (xs : List ℝ) :
    lin a vs (x::xs) = (hd vs).val a * x + lin a vs.tail xs := by
  cases vs <;> simp [hd,lin]

theorem lin_ax (h : Root a) (v : K) (vs : Lin) (xs : List ℝ) :
    lin a (ax v vs) xs = v.val a * lin a vs xs := by
  induction vs generalizing xs with
  | nil => simp [ax,lin]
  | cons w ws ih =>
    cases xs with
    | nil => simp
    | cons x xs =>
      simp only [ax,lin,ih,K.v_times h]; ring

theorem lin_comb (h : Root a) (p q : K) (us vs : Lin) (xs : List ℝ) :
    lin a (comb p q us vs) xs = p.val a * lin a us xs + q.val a * lin a vs xs := by
  induction us generalizing vs xs with
  | nil => simp only [comb,lin_ax h,lin,mul_zero,zero_add]
  | cons v l ih =>
    cases xs with
    | nil => simp
    | cons x xs =>
      rw [lin_cons vs]
      simp only [comb,lin,ih,K.v_plus,K.v_times h];ring

noncomputable def qeval (a : ℝ) : Q → List ℝ → ℝ
| [], _ => 0
| _::_, [] => 0
| (d,r)::rs, x::xs => d.val a * x^2 + 2*x*lin a r xs + qeval a rs xs

@[simp] theorem qnil (M : Q) : qeval a M [] = 0 := by cases M <;> rfl

def sqform (p : K) : Lin → Q
| [] => []
| v::vs => ((p.times v).times v,ax (p.times v) vs) :: sqform p vs

theorem sq_eval (h : Root a) (p : K) (us : Lin) (xs : List ℝ) :
    qeval a (sqform p us) xs = p.val a * (lin a us xs)^2 := by
  induction us generalizing xs with
  | nil => simp [sqform,lin,qeval]
  | cons v l ih =>
    cases xs with
    | nil => simp
    | cons x xs =>
      simp only [sqform,qeval,lin,ih,K.v_times h,lin_ax h]; ring

def schur (p : K) : Q → Lin → Q
| [], ys => sqform K.one.neg ys
| (d,r)::rs, ys =>
  let s := hd ys
  ((p.times d).sub (s.times s),comb p s.neg r ys.tail)::schur p rs ys.tail

theorem schur_eval (h : Root a) (d : K) (rs : Q) (v : Lin) (xs : List ℝ) :
    qeval a (schur d rs v) xs = d.val a * qeval a rs xs - (lin a v xs)^2 := by
  induction rs generalizing v xs with
  | nil => simp [schur,sq_eval h,qeval]
  | cons t ts ih =>
    obtain ⟨p,r⟩ := t
    cases xs with
    | nil => simp
    | cons x xs =>
      rw [lin_cons v]
      simp only [schur,qeval,ih,lin_comb h,K.v_neg,K.v_sub,K.v_times h];ring

theorem eliminate (h : Root a) {d : K} {r : Lin} {rs : Q} {x : ℝ} {xs : List ℝ}
    (hp : d.pos = true) (bad : qeval a ((d,r)::rs) (x::xs) < 0) :
    qeval a (schur d rs r) xs < 0 := by
  have s := mul_neg_of_pos_of_neg (K.certPos h hp) bad
  rw [qeval] at s
  rw [schur_eval h]
  linarith only [s,sq_nonneg (d.val a*x+lin a r xs)]

def qscale (p : K) : Q → Q
| [] => []
| (d,r)::rs => (p.times d,ax p r)::qscale p rs

def add : Q → Q → Q
| [],n => n
| m,[] => m
| (d,r)::rs,(e,s)::ss => (d.plus e,comb K.one K.one r s):: add rs ss

theorem scale_eval (h : Root a) (p : K) (rs : Q) (xs : List ℝ) :
    qeval a (qscale p rs) xs = p.val a*qeval a rs xs := by
  induction rs generalizing xs with
  | nil => simp [qscale,qeval]
  | cons t ts ih =>
    obtain ⟨d,r⟩ := t
    cases xs with
    | nil => simp
    | cons x xs => simp only [qscale,qeval,lin_ax h,K.v_times h,ih];ring

theorem add_eval (h : Root a) (rs ss : Q) (xs : List ℝ) :
    qeval a (add rs ss) xs = qeval a rs xs + qeval a ss xs := by
  induction rs generalizing ss xs with
  | nil => simp [add,qeval]
  | cons t ts ih =>
    obtain ⟨d,r⟩ := t
    cases ss with
    | nil => simp [add,qeval]
    | cons w ws =>
      obtain ⟨f,s⟩ := w
      cases xs with
      | nil => simp
      | cons x xs => simp only [add,qeval,K.v_plus,lin_comb h,K.v_one,ih];ring

def linMap : Lin → List Lin → Lin
| [],_ => []
| _::_,[] => []
| v::vs, w::ws => comb v K.one w (linMap vs ws)
noncomputable def act (a : ℝ) (ws : List Lin) (xs : List ℝ) := ws.map (fun t => lin a t xs)
theorem lin_transform (h : Root a) (vs : Lin) (ws : List Lin) (xs : List ℝ) :
    lin a (linMap vs ws) xs = lin a vs (act a ws xs) := by
  induction vs generalizing ws with
  | nil => rfl
  | cons v vs ih =>
    cases ws with
    | nil => rfl
    | cons w ws => simp only [linMap,lin_comb h,K.v_one,one_mul,ih,act,List.map,lin]

end Algebra
end G103
