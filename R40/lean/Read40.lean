import Book40

noncomputable section
open Polynomial Finset Green28R34 Green28R38
namespace Green28R40

variable {t : Row}

def RBits (b : Book t) : Prop := ∀ i, digit (b.L i).r

def Now (t : Row) (cs : List ℤ) (h : List Letter) (z : Letter) (d : ℤ) : Prop :=
  z.r = dot (T t) cs h ∧ z.q = d + dot (D t) cs h

def Peek (t : Row) (cs : List ℤ) (h : List Letter) (z : Letter) (d : ℤ) : Prop :=
  digit (d + dot (T t) cs (z::h))

def Past (t : Row) (cs : List ℤ) : List Letter → Prop
  | [] => True
  | z::h => Rule z ∧ Now t cs h z 0 ∧ Past t cs h

def Gap (t : Row) (cs : List ℤ) : Prop :=
  ∀ h : List Letter, h.length=cs.length → Past t cs h →
    ∀ z d, Now t cs h z d → Peek t cs h z d → d=0

theorem Book.observe (b : Book t) {r j : ℕ} (hr : r < b.p) (cs : List ℤ)
    (s : State b.b (mask b.p cs) (r+j*b.p)) :
    let h := history b.L b.p r j
    let z := b.L (r+j*b.p)
    let d := (b.b.V-mask b.p cs*b.b.U).coeff (r+j*b.p)
    d = delta cs h z ∧ Now t cs h z d ∧
      (b.L (r+j*b.p+b.p)).r = d + dot (T t) cs (z::h) := by
  dsimp only
  have tp : b.b.T.coeff b.p = 1 := by
    rw [b.tail,b.first]; simp [T,touch]
  have _hp := b.hp
  obtain ⟨hq,hl,hf⟩ := readings b.low tp s
  have hh := hl (r+j*b.p) (by omega)
  have hv : (b.b.V - mask b.p cs * b.b.U).coeff (r+j*b.p) =
      delta cs (history b.L b.p r j) (b.L (r+j*b.p)) := by
    rw [coeff_sub,b.v,dot_read b.u hr];rfl
  rw [coeff_sub,b.q,dot_read b.data hr,sub_eq_iff_eq_add] at hq
  rw [coeff_sub,b.r,dot_read b.tail hr,sub_eq_zero] at hh
  rw [coeff_sub,b.r,sub_eq_iff_eq_add] at hf
  refine ⟨hv,⟨hh,hq⟩,?_⟩
  have h := dot_read b.tail hr (j+1) cs
  rw [history,Nat.succ_mul,←add_assoc] at h
  rw [hf,h]

theorem Book.past (b : Book t) {r j : ℕ} (hr : r<b.p) (pos : 0<r)
    (cs : List ℤ) (s : State b.b (mask b.p cs) (r+j*b.p)) :
    Past t cs (history b.L b.p r j) := by
  induction j with
  | zero => exact True.intro
  | succ j ih =>
    have lt : r+j*b.p < r+(j+1)*b.p := by rw [Nat.succ_mul];have := b.hp;omega
    have old : State b.b (mask b.p cs) (r+j*b.p) := fun i h => s i (h.trans lt)
    have now := (b.observe (j:=j) hr cs old).2.1
    rw [s _ lt] at now
    exact ⟨b.legal _ (by omega),now,ih old⟩

theorem hist_length (b : Book t) (r j : ℕ) : (history b.L b.p r j).length=j := by
  induction j with
  | zero => rfl
  | succ j ih => simp only [history,List.length_cons,ih]

theorem Book.interval (b : Book t) (rb : RBits b) {cs : List ℤ}
    (s : State b.b (mask b.p cs) (cs.length*b.p+1)) (g : Gap t cs) :
    State b.b (mask b.p cs) ((cs.length+1)*b.p) := by
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro hi
    by_cases h : i < cs.length*b.p+1
    · exact s i h
    let _r := i-cs.length*b.p
    rw [Nat.succ_mul] at hi
    have hr : _r<b.p := by dsimp [_r];omega
    have pos : 0<_r := by dsimp [_r];omega
    have e : _r+cs.length*b.p = i := by dsimp [_r];omega
    have old : State b.b (mask b.p cs) (_r+cs.length*b.p) := by
      rw [e]
      exact fun j hj => ih j hj (lt_trans hj (by rw [Nat.succ_mul];exact hi))
    obtain ⟨_,now,peek⟩ := b.observe (j:=cs.length) hr cs old
    rw [←e]
    exact g _ (hist_length b _r _) (b.past hr pos cs old) _ _ now
      (by unfold Peek;rw [←peek];exact rb _)

theorem Book.probe (b : Book t) {cs : List ℤ}
    (s : State b.b (mask b.p cs) ((cs.length+1)*b.p)) :
    let j := cs.length+1
    let h := history b.L b.p 0 j
    let z := b.L (j*b.p)
    let d := delta cs h z
    Now t cs h z d ∧ (b.L ((j+1)*b.p)).r = d + dot (T t) cs (z::h) ∧
      State b.b (mask b.p (cs++[d])) ((cs++[d]).length*b.p+1) := by
  have st : State b.b (mask b.p cs) (0+(cs.length+1)*b.p) := by simpa only [zero_add] using s
  obtain ⟨e,n,p⟩ := b.observe (j:=cs.length+1) b.hp cs st
  simp only [zero_add] at e n p
  rw [e] at n p
  refine ⟨n,?_,?_⟩
  · dsimp only
    rw [Nat.succ_mul (cs.length+1)]
    exact p
  · simpa only [List.length_append,List.length_cons,List.length_nil] using
      (advance s rfl _ e.symm)

theorem Book.begin_read (b : Book t) : State b.b (mask b.p [1]) (b.p+1) := by
  have s : State b.b (mask b.p []) b.p := by
    unfold State
    simpa [mask] using b.quiet
  have e : (b.b.V - mask b.p [] * b.b.U).coeff b.p = 1 := by
    simp [mask,b.v,b.first,touch]
  exact advance s (by simp) 1 e.symm

end Green28R40
