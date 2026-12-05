import SparseNormalize
import SupportWeights

noncomputable section
open Polynomial Green28 Green28R03 Green28R06

namespace Green28R16

/-- Natural-number indexing, used only inside the displayed cardinality. -/
def position (S : Finset ℕ) (i : Nat) : Nat :=
  if h : i<S.card then S.orderEmbOfFin rfl ⟨i,h⟩ else 0

theorem position_mem (S : Finset ℕ) {i : Nat} (hi : i<S.card) : position S i∈S := by
  simpa only [position,dif_pos hi] using S.orderEmbOfFin_mem rfl ⟨i,hi⟩

theorem position_strict (S : Finset ℕ) {i j : Nat} (ij : i<j) (hj : j<S.card) :
    position S i<position S j := by
  have hi : i<S.card := lt_trans ij hj
  simp only [position,dif_pos hi,dif_pos hj]
  exact (S.orderEmbOfFin rfl).strictMono (show (⟨i,hi⟩ : Fin S.card)<⟨j,hj⟩ from ij)

def rankOf (S : Finset ℕ) (n : Nat) : Nat :=
  if h : n∈S then ((S.orderIsoOfFin rfl).symm ⟨n,h⟩).val else 0

theorem rankOf_lt (S : Finset ℕ) {n : Nat} (hn : n∈S) : rankOf S n<S.card := by
  simpa only [rankOf,dif_pos hn] using ((S.orderIsoOfFin rfl).symm ⟨n,hn⟩).isLt

theorem position_rank (S : Finset ℕ) {n : Nat} (hn : n∈S) : position S (rankOf S n)=n := by
  unfold position
  rw [dif_pos (rankOf_lt S hn)]
  simp only [rankOf,dif_pos hn]
  exact congrArg Subtype.val ((S.orderIsoOfFin rfl).apply_symm_apply ⟨n,hn⟩)

theorem rankOf_strict (S : Finset ℕ) {a b : Nat} (ha : a∈S) (hb : b∈S) (ab : a<b) :
    rankOf S a<rankOf S b := by
  simp only [rankOf,dif_pos ha,dif_pos hb]
  exact (S.orderIsoOfFin rfl).symm.strictMono (show (⟨a,ha⟩ : S)<⟨b,hb⟩ from ab)

theorem position_initial {S : Finset ℕ} (h : 0∈S) : position S 0=0 := by
  have hm := position_rank S h
  by_cases e : rankOf S 0=0
  · simpa only [e] using hm
  have := position_strict S (Nat.pos_of_ne_zero e) (rankOf_lt S h)
  omega

theorem position_terminal {A : Poly} (ma : A.Monic) :
    position A.support (A.support.card-1)=A.natDegree := by
  have ht : A.natDegree∈A.support := mem_support_iff.mpr (ma.coeff_natDegree ▸ one_ne_zero)
  have bound := rankOf_lt _ ht
  have h := position_rank _ ht
  by_cases e : rankOf A.support A.natDegree=A.support.card-1
  · simpa only [e] using h
  have last : A.support.card-1<A.support.card := by omega
  have hi := position_strict A.support (show rankOf A.support A.natDegree<A.support.card-1 by omega) last
  have lo := le_natDegree_of_ne_zero (mem_support_iff.mp (position_mem A.support last))
  omega

/-- Only sums of occupied pairs have ranks. Zero and unit factors are handled before this model. -/
structure Grid (r c s : Nat) where
  x : Nat → Nat
  y : Nat → Nat
  a : Nat → ℝ
  b : Nat → ℝ
  rank : Nat → Nat
  xStrict : ∀ {i j}, i<j → j<r → x i<x j
  yStrict : ∀ {i j}, i<j → j<c → y i<y j
  xZero : x 0=0
  yZero : y 0=0
  aZero : a 0=1
  bZero : b 0=1
  aLast : a (r-1)=1
  bLast : b (c-1)=1
  aPos : ∀ {i}, i<r → 0<a i
  bPos : ∀ {j}, j<c → 0<b j
  aLe : ∀ i, a i≤1
  bLe : ∀ j, b j≤1
  aFrac : ∃ i, i<r ∧ a i≠1
  bFrac : ∃ j, j<c ∧ b j≠1
  bound : ∀ {i j}, i<r → j<c → rank (x i+y j)<s
  strict : ∀ {i j k l}, i<r → j<c → k<r → l<c → x i+y j<x k+y l →
    rank (x i+y j)<rank (x k+y l)
  unique : ∀ {i j k l}, i<r → j<c → k<r → l<c → a i=1 → b j=1 →
    x k+y l=x i+y j → k=i ∧ l=j
  mate : ∀ {i j}, i<r → j<c → (a i≠1 ∨ b j≠1) →
    ∃ k l, k<r ∧ l<c ∧ k≠i ∧ x k+y l=x i+y j
  two : ∀ {i j k l u v}, i<r → j<c → k<r → l<c → u<r → v<c →
    a k=1 → b l=1 → a u≠1 → b v≠1 → i≠k → i≠u →
    x k+y j=x i+y l → x u+y j=x i+y v →
    (∀ m n, m<r → n<c → x m+y n=x i+y l → m=i ∨ m=k) →
    (∀ m n, m<r → n<c → x m+y n=x i+y v → m=i ∨ m=u) → False

private theorem pos_inj (S : Finset ℕ) {i j : Nat} (hi : i<S.card) (hj : j<S.card)
    (e : position S i=position S j) : i=j := by
  rcases lt_trichotomy i j with h|h|h
  · exact ((position_strict S h hj).ne e).elim
  · exact h
  · exact ((position_strict S h hi).ne e.symm).elim

private theorem frac_index (P : Poly) (h : ¬Binary P) :
    ∃ i, i<P.support.card ∧ P.coeff (position P.support i)≠1 := by
  unfold Binary at h
  push_neg at h
  obtain ⟨n,hz,hu⟩ := h
  have hs := mem_support_iff.mpr hz
  exact ⟨_,rankOf_lt _ hs,by rwa [position_rank _ hs]⟩

/-- Every normalized counterexample supplies a grid. No bound on the exponents is used. -/
def gridOf (A B : Poly) (c : Normalized A B) (na : ¬Binary A) (nb : ¬Binary B) :
    Grid A.support.card B.support.card (A*B).support.card := by
  let x := position A.support
  let y := position B.support
  have ax {i} (hi : i<A.support.card) : A.coeff (x i)≠0 := mem_support_iff.mp (position_mem _ hi)
  have byj {j} (hj : j<B.support.card) : B.coeff (y j)≠0 := mem_support_iff.mp (position_mem _ hj)
  have occ {i j} (hi : i<A.support.card) (hj : j<B.support.card) : x i+y j∈(A*B).support :=
    mem_support_iff.mpr (nonzero_sum A B c.ha c.hb (ax hi) (byj hj))
  have zx : x 0=0 := position_initial (mem_support_iff.mpr (c.a0 ▸ one_ne_zero))
  have zy : y 0=0 := position_initial (mem_support_iff.mpr (c.b0 ▸ one_ne_zero))
  refine ⟨x,y,fun i=>A.coeff (x i),fun j=>B.coeff (y j),rankOf (A*B).support,
    fun h k=>position_strict _ h k,fun h k=>position_strict _ h k,zx,zy,
    (congrArg A.coeff zx).trans c.a0,(congrArg B.coeff zy).trans c.b0,?_,?_,fun h=>lt_of_le_of_ne (c.ha _) (ax h).symm,
    fun h=>lt_of_le_of_ne (c.hb _) (byj h).symm,fun _=>c.ua _,fun _=>c.ub _,
    frac_index A na,frac_index B nb,fun hi hj=>rankOf_lt _ (occ hi hj),
    fun hi hj hk hl=>rankOf_strict _ (occ hi hj) (occ hk hl),?_,?_,?_⟩
  · change A.coeff (position A.support _)=1
    rw [position_terminal c.ma,c.ma.coeff_natDegree]
  · change B.coeff (position B.support _)=1
    rw [position_terminal c.mb,c.mb.coeff_natDegree]
  · intro i j k l hi hj hk hl ai bj e
    have ex := unit_pair_unique A B c.ha c.hb c.bits _ _ _ _ ai bj (ax hk) (byj hl) e
    have ey : y l=y j := Nat.add_left_cancel (ex ▸ e)
    exact ⟨pos_inj _ hk hi ex,pos_inj _ hl hj ey⟩
  · intro i j hi hj frac
    by_contra! none
    have single := coeff_single_pair A B (x i) (y j) (by
      intro u v eq au bv
      let k := rankOf A.support u
      let l := rankOf B.support v
      have kx : x k=u := position_rank _ (mem_support_iff.mpr au)
      have ly : y l=v := position_rank _ (mem_support_iff.mpr bv)
      by_contra neq
      have ki : k≠i := fun h=>neq (kx.symm.trans (congrArg x h))
      apply none k l (rankOf_lt _ (mem_support_iff.mpr au)) (rankOf_lt _ (mem_support_iff.mpr bv)) ki
      rwa [kx,ly])
    have unit := (c.bits (x i+y j)).resolve_left (mem_support_iff.mp (occ hi hj))
    have ab := one_pair (c.ha _) (c.hb _) (c.ua _) (c.ub _) (single.symm.trans unit)
    exact frac.elim (fun h=>h ab.1) (fun h=>h ab.2)
  · intro i j k l u v hi hj hk _ hu hv ak bl au bv ik iu e1 e2 h1 h2
    have transport {d t w : Nat} (rule : ∀ m n, m<A.support.card → n<B.support.card →
          x m+y n=d → m=t ∨ m=w) :
        ∀ m n, m+n=d → A.coeff m≠0 → B.coeff n≠0 → m=x t ∨ m=x w := by
      intro m n eq hm hn
      have am := mem_support_iff.mpr hm
      have bn := mem_support_iff.mpr hn
      have ex : x (rankOf _ m)=m := position_rank _ am
      have ey : y (rankOf _ n)=n := position_rank _ bn
      rcases rule _ _ (rankOf_lt _ am) (rankOf_lt _ bn) (by rwa [ex,ey]) with H|H
      · exact Or.inl (ex.symm.trans (congrArg x H))
      · exact Or.inr (ex.symm.trans (congrArg x H))
    exact two_actual_classes c _ _ _ _ _ _ (lt_of_le_of_ne (c.ha _) (ax hi).symm)
      (lt_of_le_of_ne (c.hb _) (byj hj).symm) (lt_of_le_of_ne (c.ua _) au) (lt_of_le_of_ne (c.ub _) bv)
      ak bl (fun eq=>ik (pos_inj _ hi hk eq)) (fun eq=>iu (pos_inj _ hi hu eq))
      e1 e2 (transport h1) (transport h2) (byj hv)

theorem Grid.minRows {r c s} (G : Grid r c s) : 3≤r := by
  obtain ⟨i,hi,h⟩ := G.aFrac
  have h0 : i≠0 := fun e=>h (e ▸ G.aZero)
  have ht : i≠r-1 := fun e=>h (e ▸ G.aLast)
  omega

theorem Grid.minCols {r c s} (G : Grid r c s) : 3≤c := by
  obtain ⟨i,hi,h⟩ := G.bFrac
  have h0 : i≠0 := fun e=>h (e ▸ G.bZero)
  have ht : i≠c-1 := fun e=>h (e ▸ G.bLast)
  omega

theorem Grid.chain {r c s} (G : Grid r c s) {i j : Nat} (hi : i<r) (hj : j<c) :
    i+j≤G.rank (G.x i+G.y j) := by
  induction i with
  | zero =>
    induction j with
    | zero => omega
    | succ j ih =>
      have h := G.strict (show 0<r by omega) (show j<c by omega) hi hj
        (Nat.add_lt_add_left (G.yStrict (Nat.lt_succ_self _) hj) _)
      have := ih (by omega)
      omega
  | succ i ih =>
    have h := G.strict (show i<r by omega) hj hi hj
      (Nat.add_lt_add_right (G.xStrict (Nat.lt_succ_self _) hi) _)
    have := ih (by omega)
    omega

theorem Grid.size_bound {r c s} (G : Grid r c s) : r+c≤s+1 := by
  have hr := G.minRows
  have hc := G.minCols
  have h := G.chain (show r-1<r by omega) (show c-1<c by omega)
  have := G.bound (show r-1<r by omega) (show c-1<c by omega)
  omega

theorem fair_of_grids (K : Nat)
    (closed : ∀ r c s, r≤c → s≤K → Grid r c s → False)
    (F : Poly) (bits : Binary F) (cap : F.support.card≤K) : Fair F := by
  apply reduce_normalized K _ F bits cap
  intro A B N h ha hb
  by_cases le : A.support.card≤B.support.card
  · exact closed _ _ _ le h (gridOf A B N ha hb)
  have swap : Normalized B A := ⟨N.mb,N.ma,N.hb,N.ha,by rw [mul_comm]; exact N.bits,N.b0,N.a0⟩
  exact closed _ _ _ (by omega) (by rwa [mul_comm]) (gridOf B A swap hb ha)

end Green28R16
