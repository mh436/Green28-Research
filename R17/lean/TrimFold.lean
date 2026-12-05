import DiameterFold

open scoped Pointwise
open Finset
namespace Green28R17

private def reflectSet (D : Nat) (X : Finset Nat) := X.image (D-·)

private theorem reflect_card {D : Nat} {X : Finset Nat} (bx : ∀ x∈X,x≤D) :
    (reflectSet D X).card=X.card := by
  apply card_image_iff.mpr;intro x hx y hy eq;have :=bx _ hx;have :=bx _ hy
  change D-x=D-y at eq;omega

private theorem reflect_sum {D E : Nat} {X Y : Finset Nat}
    (bx : ∀ x∈X,x≤D) (by' : ∀ y∈Y,y≤E) :
    reflectSet D X+reflectSet E Y=reflectSet (D+E) (X+Y) := by
  ext n;constructor
  · intro h
    obtain ⟨_,rx,_,ry,rfl⟩:=mem_add.mp h
    obtain ⟨x,hx,rfl⟩:=mem_image.mp rx
    obtain ⟨y,hy,rfl⟩:=mem_image.mp ry
    refine mem_image.mpr ⟨x+y,mem_add.mpr ⟨_,hx,_,hy,rfl⟩,?_⟩
    have :=bx _ hx;have :=by' _ hy;change D+E-(x+y)=D-x+(E-y);omega
  · intro h
    obtain ⟨_,hs,rfl⟩:=mem_image.mp h
    obtain ⟨x,hx,y,hy,rfl⟩:=mem_add.mp hs
    refine mem_add.mpr ⟨D-x,mem_image.mpr ⟨x,hx,rfl⟩,E-y,mem_image.mpr ⟨y,hy,rfl⟩,?_⟩
    have :=bx _ hx;have :=by' _ hy;change D-x+(E-y)=D+E-(x+y);omega

/-- A unique shorter opposing corner also gives the one-corner bound. -/
theorem diameter_at_short {D E : Nat} (X Y : Finset Nat) (x0 : 0∈X) (dX : D∈X)
    (eY : E∈Y) (bx : ∀ x∈X,x≤D) (by' : ∀ y∈Y,y≤E) (order : E<D)
    (unique : ∀ x∈X,∀ y∈Y,x+y=E → x=0) : X.card+2*Y.card≤(X+Y).card+2 := by
  have lower:=(diameter_bound (reflectSet D X) (reflectSet E Y) D
    (mem_image.mpr ⟨D,dX,Nat.sub_self _⟩) (mem_image.mpr ⟨E,eY,Nat.sub_self _⟩)
    (mem_image.mpr ⟨0,x0,Nat.sub_zero _⟩) (by
      intro _ h;obtain ⟨x,_,rfl⟩:=mem_image.mp h;exact Nat.sub_le _ _)
    (by intro _ h;obtain ⟨y,_,rfl⟩:=mem_image.mp h;exact lt_of_le_of_lt (Nat.sub_le _ _) order)
    (by
      intro _ rx _ ry eq
      obtain ⟨x,hx,rfl⟩:=mem_image.mp rx
      obtain ⟨y,hy,rfl⟩:=mem_image.mp ry
      change D-x+(E-y)=D at eq
      have :=bx _ hx;have :=by' _ hy
      have z:=unique x hx y hy (by omega)
      change E-y=0;omega)).1
  have sumBound : ∀ n∈X+Y,n≤D+E := by
    intro n hn;obtain ⟨x,hx,y,hy,rfl⟩:=mem_add.mp hn
    exact Nat.add_le_add (bx _ hx) (by' _ hy)
  rwa [reflect_card bx,reflect_card by',reflect_sum bx by',reflect_card sumBound] at lower

/-- Deleting the last row improves the folded bound whenever another row extends past E. -/
theorem trim_upper_strict {D E M : Nat} (X Y : Finset Nat) (x0 : 0∈X) (y0 : 0∈Y)
    (dX : D∈X) (eY : E∈Y) (ep : 0<E) (Mmem : M∈X.erase D) (hasRoom : E<M)
    (last : ∀ x∈X.erase D,x≤M) (bx : ∀ x∈X,x≤D) (by' : ∀ y∈Y,y≤E)
    (long : ∀ x∈X,∀ y∈Y,x+y=D → y=0) (short : ∀ x∈X,∀ y∈Y,x+y=E → x=0) :
    X.card+2*Y.card≤(X+Y).card+1 := by
  classical
  have MD:=bx M (mem_erase.mp Mmem).2
  have lower:=diameter_at_short (X.erase D) Y (mem_erase.mpr ⟨by omega,x0⟩) Mmem eY last by'
    hasRoom (fun x hx y hy e=>short x (mem_erase.mp hx).2 y hy e)
  let S:=X+Y
  have dS : D∈S := mem_add.mpr ⟨D,dX,0,y0,Nat.add_zero _⟩
  have eS : D+E∈S.erase D := mem_erase.mpr ⟨by omega,mem_add.mpr ⟨D,dX,E,eY,rfl⟩⟩
  have sub : X.erase D+Y⊆(S.erase D).erase (D+E) := by
    intro n h;obtain ⟨x,hx,y,hy,rfl⟩:=mem_add.mp h
    obtain ⟨ne,inX⟩:=mem_erase.mp hx
    have :=bx _ inX;have :=by' _ hy
    apply mem_erase.mpr;refine ⟨by omega,mem_erase.mpr ⟨?_,mem_add.mpr ⟨_,inX,_,hy,rfl⟩⟩⟩
    intro hit;have :=long x inX y hy hit;omega
  have size:=card_le_card sub
  have :=card_erase_add_one dX
  have :=card_erase_add_one dS
  have :=card_erase_add_one eS
  change X.card+2*Y.card≤S.card+1;omega
end Green28R17
