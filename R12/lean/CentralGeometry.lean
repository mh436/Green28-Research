import CentralTable
import BandPacking
import WideEnd
import Batteries.Tactic.OpenPrivate

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R09

namespace Green28R12
open private actual_rows ends_positive reverse_member TightSum sum_rows_unique from BandPacking

def position (g i : Nat) : Nat := g*(i/11)+i%11

private theorem position_add (g i j : Nat) :
    position g i+position g j = g*(i/11+j/11)+(i%11+j%11) := by
  unfold position
  rw [Nat.mul_add]
  omega

private theorem slot_div (i e : Nat) (he : e<11) : (11*i+e)/11=i := by omega
private theorem slot_mod (i e : Nat) (he : e<11) : (11*i+e)%11=e := by omega

private theorem position_slot (g i e : Nat) (he : e<11) :
    position g (11*i+e)=g*i+e := by rw [position,slot_div i e he,slot_mod i e he]

abbrev ACell (p q r u i : Nat) := TightA 5 p q r u (i/11) (i%11)
abbrev BCell (p q r i : Nat) := TightB 5 p q r (i/11) (i%11)

private theorem coded_sums {g p q r u : Nat} (hg : 6≤g) (qu : q≤u) (room : u+p+r≤5)
    (i j k l : Nat) (ai : ACell p q r u i) (bj : BCell p q r j)
    (ak : ACell p q r u k) (bl : BCell p q r l) :
    (position g k+position g l=position g i+position g j ↔ k+l=i+j) := by
  have b1 := band_full_margin 5 p q r u _ _ _ _ (by omega) ai bj
  have b2 := band_full_margin 5 p q r u _ _ _ _ (by omega) ak bl
  rw [position_add,position_add]
  constructor
  · intro eq
    have uniq := sum_rows_unique (h:=5) qu room (stride:=g) (by
      intro m e v top bottom
      obtain ⟨a,b,x,y,ab,xy,ax,by'⟩ := top
      obtain ⟨c,d,z,w,cd,zw,cz,dw⟩ := bottom
      have bound := (band_adjacent_margin 5 p q r u a b c d x y z w qu room ax by' cz dw (by omega)).1
      omega)
    have row := uniq _ _ _ _
      ⟨_,_,_,_,rfl,rfl,ak,bl⟩ ⟨_,_,_,_,rfl,rfl,ai,bj⟩ eq
    rw [row] at eq
    omega
  · intro eq
    have row : k/11+l/11=i/11+j/11 := by omega
    have off : k%11+l%11=i%11+j%11 := by omega
    rw [row,off]

variable {A B : Poly} {g p s q sr r u : Nat}

def fifthTable (c : BandFrame A B g 5 p)
    (f : BandGeometry A B g 5 p s q) (v : BandGeometry A.reverse B.reverse g 5 p sr r)
    (hg : 6≤g) (qu : q≤u) (room : u+p+r≤5) (middle : B.coeff (g+u)≠0) : Table A B where
  idx := position g
  sa := ACell p q r u
  sb := BCell p q r
  coverA n nz := by
    obtain ⟨m,e,loc,eq⟩ := (actual_rows c f v (by omega) room middle).1 n nz
    have he : e<11 := by rcases loc with a|a|a|a <;> omega
    refine ⟨11*m+e,?_,(position_slot g m e he).trans eq⟩
    simpa only [ACell,slot_div m e he,slot_mod m e he] using loc
  coverB n nz := by
    obtain ⟨m,e,loc,eq⟩ := (actual_rows c f v (by omega) room middle).2 n nz
    have he : e<11 := by rcases loc with a|a|a <;> omega
    refine ⟨11*m+e,?_,(position_slot g m e he).trans eq⟩
    simpa only [BCell,slot_div m e he,slot_mod m e he] using loc
  injA k i ak ai eq := by
    have zero : BCell p q r 0 := Or.inl ⟨rfl,Nat.zero_le _⟩
    have same := (coded_sums hg qu room i 0 k 0 ai zero ak zero).1
      (congrArg (fun x => x+position g 0) eq)
    simpa using same
  sums := coded_sums hg qu room
  gap i j ai bj an bn lo hi := by
    have bound := band_full_margin 5 p q r u _ _ _ _ (by omega) ai bj
    have loc : (i/11+j/11=2 ∧ 5<i%11+j%11) ∨ (i/11+j/11=3 ∧ i%11+j%11<5) := by omega
    have hit := c.incl _ _ an bn
    rw [position_add] at hit
    rcases loc with ⟨row,off⟩ | ⟨row,off⟩ <;> rw [row] at hit <;> omega

/-- The finite root contains both actual supports, four genuine unit corners
and the three additionally required positive cells. -/
theorem geometry_realises (c : BandFrame A B g 5 p)
    (f : BandGeometry A B g 5 p s q) (v : BandGeometry A.reverse B.reverse g 5 p sr r)
    (hg : 6≤g) (qu : q≤u) (room : u+p+r≤5) (middle : B.coeff (g+u)≠0) :
    Realises ((fifthTable c f v hg qu room middle).model ⟨c.ma,c.mb,c.ha,c.hb,c.bf,c.a0,c.b0⟩)
      (initial p q r u) := by
  let t := fifthTable c f v hg qu room middle
  let norm : Normalized A B := ⟨c.ma,c.mb,c.ha,c.hb,c.bf,c.a0,c.b0⟩
  let m := t.model norm
  have da := c.da
  have db := c.db
  have sq := f.sq
  have srq := v.sq
  have actual1 := v.aS
  rw [coeff_reverse,revAt_le (by omega : sr≤A.natDegree),
      show A.natDegree-sr=g+(p+r) by omega] at actual1
  have actual2 : A.coeff (2*g+(5-q))≠0 := by
    rw [show 2*g+(5-q)=s by omega]
    exact f.aS
  have aSlot (row e : Nat) (loc : TightA 5 p q r u row e) :
      t.sa (11*row+e) ∧ t.idx (11*row+e)=g*row+e := by
    have he : e<11 := by rcases loc with h|h|h|h <;> omega
    change ACell p q r u (11*row+e) ∧ position g (11*row+e)=_
    exact ⟨by simpa only [ACell,slot_div row e he,slot_mod row e he] using loc,position_slot _ _ _ he⟩
  have bSlot (row e : Nat) (loc : TightB 5 p q r row e) :
      t.sb (11*row+e) ∧ t.idx (11*row+e)=g*row+e := by
    have he : e<11 := by rcases loc with h|h|h <;> omega
    change BCell p q r (11*row+e) ∧ position g (11*row+e)=_
    exact ⟨by simpa only [BCell,slot_div row e he,slot_mod row e he] using loc,position_slot _ _ _ he⟩
  have a0 := aSlot 0 0 (Or.inl ⟨rfl,Nat.zero_le _⟩)
  have a1 := aSlot 1 (p+r) (Or.inr (Or.inl ⟨rfl,le_rfl,by omega⟩))
  have a2 := aSlot 2 (5-q) (Or.inr (Or.inr (Or.inl ⟨rfl,by omega,by omega⟩)))
  have a3 := aSlot 3 (5+p) (Or.inr (Or.inr (Or.inr ⟨rfl,by omega,le_rfl⟩)))
  have b0 := bSlot 0 0 (Or.inl ⟨rfl,Nat.zero_le _⟩)
  have b1 := bSlot 1 u (Or.inr (Or.inl ⟨rfl,qu,by omega⟩))
  have b2 := bSlot 2 (5-p) (Or.inr (Or.inr ⟨rfl,by omega,by omega⟩))
  have az : m.ua 0 := ⟨a0.1, by rw [a0.2]; simpa using c.a0⟩
  have bz : m.ub 0 := ⟨b0.1, by rw [b0.2]; simpa using c.b0⟩
  have atp : m.ua (33+(5+p)) := ⟨a3.1,by rw [a3.2,show g*3+(5+p)=A.natDegree by omega]; exact c.ma.coeff_natDegree⟩
  have btp : m.ub (22+(5-p)) := ⟨b2.1,by rw [b2.2,show g*2+(5-p)=B.natDegree by omega]; exact c.bt⟩
  have al : m.a (11+(p+r)) := ⟨a1.1,by rw [a1.2,Nat.mul_one]; exact actual1⟩
  have ah : m.a (22+(5-q)) := ⟨a2.1,by rw [a2.2,show g*2+(5-q)=2*g+(5-q) by omega]; exact actual2⟩
  have bm : m.b (11+u) := ⟨b1.1,by rw [b1.2,Nat.mul_one]; exact middle⟩
  have real : Realises m (initial p q r u) := by
    refine ⟨fun _ h => mem_initial_a.mpr h.1,fun _ h => mem_initial_b.mpr h.1,?_,?_,?_,?_⟩
    · intro i hi
      change i ∈ [0,11+(p+r),22+(5-q),33+(5+p)] at hi
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hi
      rcases hi with rfl|rfl|rfl|rfl
      · exact ⟨az.1,az.2.trans_ne one_ne_zero⟩
      · exact al
      · exact ah
      · exact ⟨atp.1,atp.2.trans_ne one_ne_zero⟩
    · intro j hj
      change j ∈ [0,11+u,22+(5-p)] at hj
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hj
      rcases hj with rfl|rfl|rfl
      · exact ⟨bz.1,bz.2.trans_ne one_ne_zero⟩
      · exact bm
      · exact ⟨btp.1,btp.2.trans_ne one_ne_zero⟩
    · intro i hi
      change i ∈ [0,33+(5+p)] at hi
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hi
      rcases hi with rfl|rfl
      · exact az
      · exact atp
    · intro j hj
      change j ∈ [0,22+(5-p)] at hj
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hj
      rcases hj with rfl|rfl
      · exact bz
      · exact btp
  exact real

theorem geometry_single_sums (c : BandFrame A B g 5 p)
    (f : BandGeometry A B g 5 p s q) (v : BandGeometry A.reverse B.reverse g 5 p sr r)
    (hg : 6≤g) (qu : q≤u) (room : u+p+r≤5) (middle : B.coeff (g+u)≠0)
    (cert : Certified p q r u) : SingleSums A B := by
  obtain ⟨tr,pass⟩ := cert
  have real := geometry_realises c f v hg qu room middle
  exact (fifthTable c f v hg qu room middle).single_sums _ (check_sound tr _ _ real pass)

end Green28R12
