import FractionRows

noncomputable section
open Finset
namespace Green28R17

/-- Three outgoing contacts force three pair sums and then a forbidden triple sum. -/
theorem double_contact_cap (U S : Finset Nat) (t : Nat)
    (bounded : ∀ n,(fiber U S n).card≤2)
    (inside : ∀ n,2≤(fiber U S n).card → ∃ w∈S,t+w=n) (j : Nat) :
    (S.filter (fun s=>j∈fiber U S (t+s))).card≤2 := by
  classical
  by_contra! many
  obtain ⟨x,y,z,hx,hy,hz,xy,xz,yz⟩:=two_lt_card_iff.mp many
  obtain ⟨sx,fx⟩:=mem_filter.mp hx
  obtain ⟨sy,fy⟩:=mem_filter.mp hy
  obtain ⟨sz,fz⟩:=mem_filter.mp hz
  obtain ⟨_,a,ua,ax⟩:=mem_fiber.mp fx
  obtain ⟨_,b,ub,by'⟩:=mem_fiber.mp fy
  obtain ⟨_,c,uc,cz⟩:=mem_fiber.mp fz
  have face {x y a b : Nat} (sx : x∈S) (sy : y∈S) (ua : a∈U) (ub : b∈U)
      (ne : x≠y) (e : a+y=b+x) : ∃ w∈S,t+w=a+y := by
    apply inside
    exact one_lt_card.mpr ⟨x,mem_fiber.mpr ⟨sx,b,ub,e.symm⟩,y,mem_fiber.mpr ⟨sy,a,ua,rfl⟩,ne⟩
  obtain ⟨w12,s12,e12⟩:=face sx sy ua ub xy (by omega)
  obtain ⟨w13,s13,e13⟩:=face sx sz ua uc xz (by omega)
  obtain ⟨w23,s23,e23⟩:=face sy sz ub uc yz (by omega)
  have three : 2<(fiber U S (a+w23)).card := two_lt_card_iff.mpr
    ⟨w23,w13,w12,mem_fiber.mpr ⟨s23,a,ua,rfl⟩,mem_fiber.mpr ⟨s13,b,ub,by omega⟩,
      mem_fiber.mpr ⟨s12,c,uc,by omega⟩,by omega,by omega,by omega⟩
  exact (not_lt_of_ge (bounded _)) three

/-- If precisely the translated set is double, every column must supply two contacts. -/
theorem double_contact_regular (U S : Finset Nat) (t : Nat)
    (bounded : ∀ n,(fiber U S n).card≤2)
    (inside : ∀ n,2≤(fiber U S n).card → ∃ w∈S,t+w=n)
    (rows : ∀ s∈S,(fiber U S (t+s)).card=2) (j) (hj : j∈S) :
    (S.filter (fun s=>j∈fiber U S (t+s))).card=2 := by
  classical
  let G:=fun s=>fiber U S (t+s)
  let D:=fun i=>(S.filter (fun s=>i∈G s)).card
  have sub (s) : S.filter (fun i=>i∈G s)=G s := by
    ext i;rw [mem_filter];exact ⟨And.right,fun e=>⟨(mem_fiber.mp e).1,e⟩⟩
  have eq : (∑ i∈S,D i)=∑ _i∈S,2 := by
    calc
      _=∑ i∈S,∑ s∈S,if i∈G s then (1:Nat) else 0 := by simp [D]
      _=∑ s∈S,∑ i∈S,if i∈G s then (1:Nat) else 0 := sum_comm
      _=_ := by apply sum_congr rfl;intro s hs;simp only [sum_boole,Nat.cast_id,sub];exact rows s hs
  have cap (i) : D i≤2 := double_contact_cap U S t bounded inside i
  change D j=2
  by_contra ne
  have lt : (∑ i∈S,D i)<∑ _i∈S,2 := sum_lt_sum (fun i _=>cap i) ⟨j,hj,lt_of_le_of_ne (cap j) ne⟩
  exact (ne_of_lt lt) eq

end Green28R17
