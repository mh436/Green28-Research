import Compression
import BandTight

noncomputable section
open Polynomial Finset Green28 Green28R03
open scoped Classical

namespace Green28R04

/-- The stride distinguishes occupied rows, with no uniform interval-width hypothesis. -/
def RowFaithful (P : Columns) (stride : ℕ) : Prop :=
  ∀ i r j t, (P.coeff i).coeff r ≠ 0 → (P.coeff j).coeff t ≠ 0 →
    stride*i+r=stride*j+t → i=j

private theorem occupied_pack_coeff (P : Columns) {s i r : ℕ} (faith : RowFaithful P s)
    (nz : (P.coeff i).coeff r ≠ 0) :
    (packColumns s P).coeff (s*i+r)=(P.coeff i).coeff r := by
  classical
  have pnz : P.coeff i≠0 := by intro z; simp [z] at nz
  have lim := le_natDegree_of_ne_zero pnz
  rw [packColumns,eval_eq_sum_range' (Nat.lt_succ_self P.natDegree),finset_sum_coeff]
  rw [Finset.sum_eq_single i]
  · simp only [← pow_mul,coeff_mul_X_pow',if_pos (Nat.le_add_right _ _),Nat.add_sub_cancel_left]
  · intro j _ ji
    simp only [← pow_mul,coeff_mul_X_pow']
    split
    · rename_i le
      by_contra nonzero
      exact ji (faith j _ i r nonzero nz (by omega))
    · rfl
  · intro outside
    exact False.elim (outside (Finset.mem_range.mpr (by omega)))

private theorem empty_pack_coeff (P : Columns) (s n : ℕ)
    (empty : ∀ i r, s*i+r=n → (P.coeff i).coeff r=0) :
    (packColumns s P).coeff n=0 := by
  classical
  rw [packColumns,eval_eq_sum_range' (Nat.lt_succ_self P.natDegree),finset_sum_coeff]
  apply Finset.sum_eq_zero
  intro i _
  simp only [← pow_mul,coeff_mul_X_pow']
  split
  · exact empty i _ (by omega)
  · rfl

theorem irregular_pack_property (P : Columns) (s : ℕ) (faith : RowFaithful P s)
    (S : ℝ → Prop) (zero : S 0) :
    (∀ n, S ((packColumns s P).coeff n)) ↔ ∀ i r, S ((P.coeff i).coeff r) := by
  classical
  constructor
  · intro all i r
    by_cases z : (P.coeff i).coeff r=0
    · exact z ▸ zero
    · rw [← occupied_pack_coeff P faith z]
      exact all _
  · intro all n
    by_cases hit : ∃ i r, (P.coeff i).coeff r ≠ 0 ∧ s*i+r=n
    · obtain ⟨i,r,nz,eq⟩ := hit
      rw [← eq,occupied_pack_coeff P faith nz]
      exact all i r
    · rw [empty_pack_coeff P s n (by
        intro i r eq
        by_contra nz
        exact hit ⟨i,r,nz,eq⟩)]
      exact zero

/-- A repacking that preserves every occupied scalar and product coefficient
    transfers a finite-degree input to the original factorization. -/
theorem irregular_pack_transfer (P Q : Columns) (g t K : ℕ)
    (gp : RowFaithful P g) (gq : RowFaithful Q g) (gf : RowFaithful (P*Q) g)
    (tp : RowFaithful P t) (tq : RowFaithful Q t) (tf : RowFaithful (P*Q) t)
    (size : ∀ i r, ((P*Q).coeff i).coeff r≠0 → t*i+r≤K)
    (base : Green28R02.FairThrough K)
    (ma : (packColumns g P).Monic) (mb : (packColumns g Q).Monic)
    (ha : Nonneg (packColumns g P)) (hb : Nonneg (packColumns g Q))
    (bf : Binary (packColumns g P*packColumns g Q)) :
    Binary (packColumns g P) ∧ Binary (packColumns g Q) := by
  have mul (s : ℕ) : packColumns s (P*Q)=packColumns s P*packColumns s Q := by simp [packColumns]
  have transfer (C : Columns) (ug : RowFaithful C g) (ut : RowFaithful C t) (S : ℝ → Prop) (z : S 0) :
      (∀ n, S ((packColumns g C).coeff n)) ↔ ∀ n, S ((packColumns t C).coeff n) :=
    (irregular_pack_property C g ug S z).trans (irregular_pack_property C t ut S z).symm
  have cf : Binary (packColumns t (P*Q)) := (transfer _ gf tf Bit (Or.inl rfl)).1 (mul g ▸ bf)
  have nnA := (transfer _ gp tp (0≤·) le_rfl).1 ha
  have nnB := (transfer _ gq tq (0≤·) le_rfl).1 hb
  have ua := (transfer _ gp tp (·≤1) zero_le_one).1 (coeff_bound _ _ mb ha hb bf)
  have ub := (transfer _ gq tq (·≤1) zero_le_one).1 (coeff_bound _ _ ma hb ha (by rwa [mul_comm]))
  have keep (C : Columns) (ug : RowFaithful C g) (ut : RowFaithful C t) (nz : packColumns g C≠0) :
      packColumns t C ≠ 0 := by
    intro z
    have all := (transfer C ug ut (·=0) rfl).2 (by simp [z])
    exact nz (by ext n; simpa using all n)
  have nA := keep _ gp tp ma.ne_zero
  have nB := keep _ gq tq mb.ne_zero
  have bit := cf ((packColumns t P).natDegree+(packColumns t Q).natDegree)
  rw [mul,coeff_mul_degree_add_degree] at bit
  have nonzero := mul_ne_zero (leadingCoeff_ne_zero.mpr nA) (leadingCoeff_ne_zero.mpr nB)
  have mon := one_pair (nnA _) (nnB _) (ua _) (ub _) (bit.resolve_left nonzero)
  have total : (packColumns t (P*Q)).natDegree≤K := by
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro n large
    apply empty_pack_coeff
    intro i r eq
    by_contra nz
    have bound := size i r nz
    omega
  have bins := base _ cf total _ _ mon.1 mon.2 nnA nnB (mul t).symm
  exact ⟨(transfer _ gp tp Bit (Or.inl rfl)).2 bins.1,(transfer _ gq tq Bit (Or.inl rfl)).2 bins.2⟩

private def sliceRows (F : Poly) (g m : ℕ) (R : ℕ → ℕ → Prop) : Columns :=
  ∑ i ∈ range (m+1), monomial i (cut (down F (g*i)) (R i))

private theorem slice_coeff (F : Poly) (g m i r : ℕ) (R : ℕ → ℕ → Prop) :
    ((sliceRows F g m R).coeff i).coeff r =
      if i≤m ∧ R i r then F.coeff (g*i+r) else 0 := by
  classical
  simp only [sliceRows,finset_sum_coeff,coeff_monomial,Finset.sum_ite_eq',Finset.mem_range,Nat.lt_succ_iff]
  by_cases im : i≤m <;> by_cases ok : R i r <;> simp [im,ok,Nat.add_comm]

private theorem self_slice (F : Poly) (g m : ℕ) (R : ℕ → ℕ → Prop)
    (covered : ∀ n, F.coeff n≠0 → ∃ i r, i≤m ∧ R i r ∧ g*i+r=n)
    (faith : RowFaithful (sliceRows F g m R) g) : packColumns g (sliceRows F g m R)=F := by
  classical
  ext n
  by_cases z : F.coeff n=0
  · rw [z]
    apply empty_pack_coeff
    intro i r eq
    simp [slice_coeff,eq,z]
  · obtain ⟨i,r,im,ok,eq⟩ := covered n z
    have same : ((sliceRows F g m R).coeff i).coeff r=F.coeff n := by
      simp [slice_coeff,im,ok,eq]
    have nz : ((sliceRows F g m R).coeff i).coeff r≠0 := same ▸ z
    rw [← eq,occupied_pack_coeff _ faith nz,same,eq]

private theorem row_product_witness (P Q : Columns) {m r : ℕ} (nz : ((P*Q).coeff m).coeff r≠0) :
    ∃ a b i j, a+b=m ∧ i+j=r ∧ (P.coeff a).coeff i≠0 ∧ (Q.coeff b).coeff j≠0 := by
  classical
  by_contra no
  apply nz
  rw [coeff_mul,finset_sum_coeff]
  apply Finset.sum_eq_zero
  rintro ⟨a,b⟩ ab
  rw [coeff_mul]
  apply Finset.sum_eq_zero
  rintro ⟨i,j⟩ ij
  by_cases z : (P.coeff a).coeff i=0
  · simp [z]
  · have v : (Q.coeff b).coeff j=0 := by
      by_contra nz'
      exact no ⟨a,b,i,j,Finset.mem_antidiagonal.mp ab,Finset.mem_antidiagonal.mp ij,z,nz'⟩
    simp [v]

private def TightSum (h p q qr u m r : ℕ) : Prop :=
  ∃ a b i j, a+b=m ∧ i+j=r ∧ TightA h p q qr u a i ∧ TightB h p q qr b j

private theorem sum_layer_bound {h p q qr u m r : ℕ} (shape : TightSum h p q qr u m r) :
    m≤5 := by
  obtain ⟨a,b,i,j,eq,_,ai,bj⟩ := shape
  rcases ai with ai|ai|ai|ai <;> rcases bj with bj|bj|bj <;> omega

private theorem sum_layer_exists {h p q qr u m : ℕ} (qu : q≤u) (room : u+p+qr≤h) (mm : m≤5) :
    ∃ r, TightSum h p q qr u m r := by
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 ∨ m=4 ∨ m=5 by omega) with rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨0,0,0,0,0,rfl,rfl,Or.inl ⟨rfl,Nat.zero_le _⟩,Or.inl ⟨rfl,Nat.zero_le _⟩⟩
  · exact ⟨p+qr,1,0,p+qr,0,rfl,by omega,Or.inr (Or.inl ⟨rfl,le_rfl,by omega⟩),Or.inl ⟨rfl,Nat.zero_le _⟩⟩
  · exact ⟨h-u,2,0,h-u,0,rfl,by omega,Or.inr (Or.inr (Or.inl ⟨rfl,by omega,by omega⟩)),Or.inl ⟨rfl,Nat.zero_le _⟩⟩
  · exact ⟨h,3,0,h,0,rfl,by omega,Or.inr (Or.inr (Or.inr ⟨rfl,le_rfl,by omega⟩)),Or.inl ⟨rfl,Nat.zero_le _⟩⟩
  · exact ⟨h+q,3,1,h,q,rfl,rfl,Or.inr (Or.inr (Or.inr ⟨rfl,le_rfl,by omega⟩)),Or.inr (Or.inl ⟨rfl,le_rfl,by omega⟩)⟩
  · exact ⟨h+(h-p),3,2,h,h-p,rfl,rfl,Or.inr (Or.inr (Or.inr ⟨rfl,le_rfl,by omega⟩)),Or.inr (Or.inr ⟨rfl,by omega,by omega⟩)⟩

private theorem sum_rows_unique {h p q qr u stride : ℕ} (qu : q≤u) (room : u+p+qr≤h)
    (margin : ∀ m i j, TightSum h p q qr u m i → TightSum h p q qr u (m+1) j → i<j+stride) :
    ∀ m i l j, TightSum h p q qr u m i → TightSum h p q qr u l j →
      stride*m+i=stride*l+j → m=l := by
  have ordered (l : ℕ) : ∀ m i j, m<l → TightSum h p q qr u m i →
      TightSum h p q qr u l j → stride*m+i<stride*l+j := by
    induction l with
    | zero => omega
    | succ l ih =>
      intro m i j ml mi lj
      by_cases next : m=l
      · subst m
        have := margin l i j mi lj
        rw [Nat.mul_succ]
        omega
      · obtain ⟨t,lt'⟩ := sum_layer_exists qu room (show l≤5 by have := sum_layer_bound lj; omega)
        have lt1 := ih m i t (by omega) mi lt'
        have lt2 := margin l t j lt' lj
        rw [Nat.mul_succ]
        omega
  intro m i l j mi lj eq
  rcases lt_trichotomy m l with lt|same|gt
  · exact False.elim ((ordered l m i j lt mi lj).ne eq)
  · exact same
  · exact False.elim ((ordered m l j i gt lj mi).ne eq.symm)

/-- The tight row table, with the two impossible equality corners removed,
    packs every real factor weight into a test of degree at most 7h. -/
theorem band_tight_packing (A B : Poly) (g h p q qr u : ℕ)
    (hg : h≤g) (qu : q≤u) (room : u+p+qr≤h) (pos : 0<p+q ∧ 0<p+qr)
    (no : ¬((q=0 ∧ p+qr=h ∧ u=0) ∨ (qr=0 ∧ p+q=h ∧ u=q)))
    (ac : ∀ n, A.coeff n≠0 → ∃ i r, TightA h p q qr u i r ∧ g*i+r=n)
    (bc : ∀ n, B.coeff n≠0 → ∃ i r, TightB h p q qr i r ∧ g*i+r=n)
    (base : Green28R02.FairThrough (7*h))
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B) (bf : Binary (A*B)) :
    Binary A ∧ Binary B := by
  let U := TightA h p q qr u
  let V := TightB h p q qr
  let P := sliceRows A g 3 U
  let Q := sliceRows B g 2 V
  have sp (i r : ℕ) (nz : (P.coeff i).coeff r≠0) : U i r := by
    by_contra bad
    simp [P,slice_coeff,bad] at nz
  have sq (i r : ℕ) (nz : (Q.coeff i).coeff r≠0) : V i r := by
    by_contra bad
    simp [Q,slice_coeff,bad] at nz
  have sf (m r : ℕ) (nz : ((P*Q).coeff m).coeff r ≠ 0) : TightSum h p q qr u m r := by
    obtain ⟨a,b,i,j,ab,ij,ai,bj⟩ := row_product_witness _ _ nz
    exact ⟨a,b,i,j,ab,ij,sp a i ai,sq b j bj⟩
  have margin (m i j : ℕ) (ai : TightSum h p q qr u m i) (bj : TightSum h p q qr u (m+1) j) :
      i<j+h := by
    obtain ⟨a,b,e,f,ab,ef,ae,bf'⟩ := ai
    obtain ⟨c,d,v,w,cd,vw,cv,dw⟩ := bj
    have bound := band_adjacent_margin h p q qr u a b c d e f v w qu room ae bf' cv dw (by omega)
    by_contra bad
    exact no (bound.2 ⟨pos.1,pos.2,by omega⟩)
  have encloseA (a i : ℕ) (v : U a i) : TightSum h p q qr u a i :=
    ⟨a,0,i,0,by omega,by omega,v,Or.inl ⟨rfl,Nat.zero_le _⟩⟩
  have encloseB (b j : ℕ) (v : V b j) : TightSum h p q qr u b j :=
    ⟨0,b,0,j,by omega,by omega,Or.inl ⟨rfl,Nat.zero_le _⟩,v⟩
  have faithful (t : ℕ) (ht : h≤t) : RowFaithful P t ∧ RowFaithful Q t ∧ RowFaithful (P*Q) t := by
    have inj := sum_rows_unique qu room (stride:=t) (by
      intro m i j ai bj
      have := margin m i j ai bj
      omega)
    exact ⟨fun a i b j ai bj => inj a i b j (encloseA _ _ (sp _ _ ai)) (encloseA _ _ (sp _ _ bj)),
      fun a i b j ai bj => inj a i b j (encloseB _ _ (sq _ _ ai)) (encloseB _ _ (sq _ _ bj)),
      fun a i b j ai bj => inj a i b j (sf _ _ ai) (sf _ _ bj)⟩
  obtain ⟨gp,gq,gf⟩ := faithful g hg
  obtain ⟨tp,tq,tf⟩ := faithful h le_rfl
  have aeq : packColumns g P=A := self_slice A g 3 U (by
    intro n nz
    obtain ⟨m,r,v,eq⟩ := ac n nz
    exact ⟨m,r,by rcases v with v|v|v|v <;> omega,v,eq⟩) gp
  have beq : packColumns g Q=B := self_slice B g 2 V (by
    intro n nz
    obtain ⟨m,r,v,eq⟩ := bc n nz
    exact ⟨m,r,by rcases v with v|v|v <;> omega,v,eq⟩) gq
  have size (m r : ℕ) (nz : ((P*Q).coeff m).coeff r ≠ 0) : h*m+r≤7*h := by
    have s := sf _ _ nz
    have l := Nat.mul_le_mul_left h (sum_layer_bound s)
    obtain ⟨a,b,i,j,_,eq,ai,bj⟩ := s
    have w := band_full_margin h p q qr u a b i j (by omega) ai bj
    omega
  simpa only [aeq,beq] using irregular_pack_transfer P Q g h (7*h) gp gq gf tp tq tf size base
    (aeq.symm ▸ ma) (beq.symm ▸ mb) (aeq.symm ▸ ha) (beq.symm ▸ hb) (by simpa only [aeq,beq] using bf)

private theorem reverse_member (F : Poly) {i : ℕ} (nz : F.coeff i≠0) :
    F.reverse.coeff (F.natDegree-i)≠0 := by
  have im := le_natDegree_of_ne_zero nz
  rwa [coeff_reverse,revAt_le (by omega),show F.natDegree-(F.natDegree-i)=i by omega]

private theorem reverse_unit_invol (F : Poly) (unit : F.coeff 0=1) : F.reverse.reverse=F := by
  have rd : F.reverse.natDegree=F.natDegree := degree_reflect_unit F _ le_rfl unit
  ext i
  simp only [coeff_reverse,rd,revAt_invol]

private theorem ends_positive {A B : Poly} {g h p s q : ℕ} (c : BandFrame A B g h p)
    (shape : BandGeometry A B g h p s q) (pos : 0<h) : 0<p+q := by
  by_contra zero
  have sq := shape.sq
  have db := c.db
  have eq := unit_pair_unique A B c.ha c.hb c.bf 0 B.natDegree s 0 c.a0 c.bt
    shape.aS (c.b0 ▸ one_ne_zero) (by omega)
  omega

private theorem actual_rows {A B : Poly} {g h p s q sr qr u : ℕ} (c : BandFrame A B g h p)
    (f : BandGeometry A B g h p s q) (v : BandGeometry A.reverse B.reverse g h p sr qr)
    (positiveGap : 0<g) (room : u+p+qr≤h) (middle : B.coeff (g+u)≠0) :
    (∀ n, A.coeff n≠0 → ∃ i r, TightA h p q qr u i r ∧ g*i+r=n) ∧
    (∀ n, B.coeff n≠0 → ∃ i r, TightB h p q qr i r ∧ g*i+r=n) := by
  have sq := f.sq
  have sqr := v.sq
  have da := c.da
  have db := c.db
  constructor
  · intro n nz
    have nd := le_natDegree_of_ne_zero nz
    have first := f.aBand _ nz
    have last := v.aBand _ (reverse_member A nz)
    have pairs := c.incl n (g+u) nz middle
    rcases first with l|mid|high
    · exact ⟨0,n,Or.inl ⟨rfl,l⟩,by omega⟩
    · rcases pairs with below|above
      · exact ⟨1,n-g,Or.inr (Or.inl ⟨rfl,by omega,by omega⟩),by omega⟩
      · exact ⟨2,n-2*g,Or.inr (Or.inr (Or.inl ⟨rfl,by omega,by omega⟩)),by omega⟩
    · exact ⟨3,n-3*g,Or.inr (Or.inr (Or.inr ⟨rfl,by omega,by omega⟩)),by omega⟩
  · intro n nz
    have nd := le_natDegree_of_ne_zero nz
    have first := f.bBand _ nz
    have last := v.bBand _ (reverse_member B nz)
    by_cases lo : n≤q
    · exact ⟨0,n,Or.inl ⟨rfl,lo⟩,by omega⟩
    by_cases hi : B.natDegree-n≤qr
    · exact ⟨2,n-2*g,Or.inr (Or.inr ⟨rfl,by omega,by omega⟩),by omega⟩
    · exact ⟨1,n-g,Or.inr (Or.inl ⟨rfl,by omega,by omega⟩),by omega⟩

private theorem lower_corner_impossible {A B : Poly} {g h p s q sr qr : ℕ}
    (c : BandFrame A B g h p) (f : BandGeometry A B g h p s q)
    (v : BandGeometry A.reverse B.reverse g h p sr qr) (hg : h<g) (pos : 0<h)
    (q0 : q=0) (edge : p+qr=h) (middle : B.coeff g≠0) : False := by
  obtain ⟨aa,bb⟩ := actual_rows c f v (u:=0) (by omega) (by omega) (by simpa using middle)
  have sq := f.sq
  have sqr := v.sq
  have da := c.da
  have back := v.aS
  have srle := (le_natDegree_of_ne_zero back).trans A.reverse_natDegree_le
  rw [coeff_reverse,revAt_le srle] at back
  apply band_middle_endpoint_impossible A B g h p hg pos (by omega) c.mb c.ha c.hb c.bf c.a0 c.b0 c.db
  · rwa [show g+h=A.natDegree-sr by omega]
  · rw [show 2*g+h=s by omega]
    exact f.aS
  · exact middle
  · intro n nz
    obtain ⟨m,r,v',eq⟩ := aa n nz
    rcases v' with ⟨rfl,x⟩|⟨rfl,x⟩|⟨rfl,x⟩|⟨rfl,x⟩ <;> omega
  · intro n nz
    obtain ⟨m,r,v',eq⟩ := bb n nz
    rcases v' with ⟨rfl,x⟩|⟨rfl,x⟩|⟨rfl,x⟩ <;> omega

/-- An occupied coefficient between the two end bands of a genuine crossing
    binary product admits a coefficient-preserving finite test of degree 7h. -/
theorem band_central_finite_seven {A B : Poly} {g h p s q sr qr : ℕ}
    (c : BandFrame A B g h p) (f : BandGeometry A B g h p s q)
    (v : BandGeometry A.reverse B.reverse g h p sr qr) (pos : 0<h)
    (j : ℕ) (middle : B.coeff j≠0) (offlow : q<j) (offhigh : qr<B.natDegree-j)
    (base : Green28R02.FairThrough (7*h)) : Binary A ∧ Binary B := by
  by_cases close : g≤h
  · exact base _ c.bf (by have := c.df; omega) _ _ c.ma c.mb c.ha c.hb rfl
  let u := j-g
  have bound := le_natDegree_of_ne_zero middle
  have lo := f.bBand _ middle
  have hi := v.bBand _ (reverse_member B middle)
  have db := c.db
  have idx : j=g+u := by dsimp [u]; omega
  have qu : q≤u := by omega
  have room : u+p+qr≤h := by omega
  have jnz : B.coeff (g+u)≠0 := idx ▸ middle
  have cr := c.reflected
  have positives := And.intro (ends_positive c f pos) (ends_positive cr v pos)
  have exc : ¬((q=0 ∧ p+qr=h ∧ u=0) ∨ (qr=0 ∧ p+q=h ∧ u=q)) := by
    rintro (⟨q0,e,u0⟩|⟨r0,e,_⟩)
    · exact lower_corner_impossible c f v (by omega) pos q0 e (by simpa only [u0,Nat.add_zero] using jnz)
    · have ff : BandGeometry A.reverse.reverse B.reverse.reverse g h p s q := by
        rwa [reverse_unit_invol A c.a0,reverse_unit_invol B c.b0]
      have revnz := reverse_member B middle
      rw [show B.natDegree-j=g by omega] at revnz
      exact lower_corner_impossible cr v ff (by omega) pos r0 e revnz
  obtain ⟨ac,bc⟩ := actual_rows c f v (by omega) room jnz
  exact band_tight_packing A B g h p q qr u (by omega) qu room positives exc ac bc base
    c.ma c.mb c.ha c.hb c.bf

end Green28R04
