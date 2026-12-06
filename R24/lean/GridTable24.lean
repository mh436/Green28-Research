import QuarticGrid24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

def gridEntry (z e x y : ℤ) (k j : ℕ) : ℤ:=
  match j with
  | 0 => 1
  | 1 => -(k:ℤ)
  | 2 => e-k*z+sym2 k
  | _ => x-k*y+2*z*sym2 k-sym3 k

def gridTag (z e x y : ℤ) (g : Fin 3×Fin 4) : ℕ×ℤ :=
  let k:=g.1.val+1
  (k,(-1:ℤ)^k*gridEntry z e x y k g.2.val)

def gridTags (z e x y : ℤ) : Finset (ℕ×ℤ):=
  (univ.image (gridTag z e x y)).filter (fun v=>v.2≠0)

theorem Grid.tag_reps {A B : Poly} {r a : ℕ} (H : Grid A B r a) (k j : ℕ)
    (kp : 1≤k) (kb : k≤3) (jb : j≤3) :
    Rep (A.coeff r) k ((-1:ℤ)^k*gridEntry H.z H.e H.x H.y k j) (B.coeff (k*r+j*a)) := by
  have long:=H.long
  have ap:=H.ap
  let Z:=unitMask A-1
  obtain ⟨L,shape,_⟩:=first_mask_factor H.S.a0 H.au ap H.least
  have p : unitMask A=1+Z:=by dsimp [Z];ring
  have zz : Z=X^a*L:=by dsimp [Z];rw [shape];ring
  have read (i:ℕ) (lo:i<4*a) :=cube_inverse_read (G:=H.G) H.inv p zz k kp kb i lo (by omega)
  obtain ⟨_,_,_,z1,z2,z3,z4,z5⟩:=H.mask_coeffs
  change (Z*H.G).coeff (2*a)=H.z at z1
  change (Z^2*H.G).coeff (2*a)=1 at z2
  change (Z^3*H.G).coeff (2*a)=0 at z3
  change (Z^2*H.G).coeff (3*a)=2*H.z at z4
  change (Z^3*H.G).coeff (3*a)=1 at z5
  interval_cases j
  · simpa only [gridEntry,mul_one,zero_mul,add_zero] using first_tower H.S k
  · simp only [gridEntry,one_mul]
    convert second_tower H.S H.au ap H.least k using 1;ring
  · have q:=read (2*a) (by omega)
    rw [z1,z2,z3] at q
    simpa only [q,Grid.e,gridEntry,mul_one,mul_zero,sub_zero] using H.put (i:=2*a) (by omega) kb
  · have q:=read (3*a) (by omega)
    rw [z4,z5,mul_one] at q
    have eq : (H.I^k*H.G).coeff (3*a)=gridEntry H.z H.e H.x H.y k 3:=by
      rw [q];dsimp only [Grid.x,Grid.y,gridEntry,Z];ring
    rw [←eq];exact H.put long kb

theorem Grid.witnesses {A B : Poly} {r a : ℕ} (H : Grid A B r a) : Witnessed A B r (gridTags H.z H.e H.x H.y) := by
  intro v hv
  obtain ⟨g,_,e⟩:=mem_image.mp (mem_filter.mp hv).1
  have live:=(mem_filter.mp hv).2
  subst v
  have hi:=g.1.isLt
  have bound:=g.2.isLt
  have dg:=H.dg
  exact ⟨Nat.zero_lt_succ _,by change g.1.val+1<_;omega,live,
    (g.1.val+1)*r+g.2.val*a,H.tag_reps (g.1.val+1) g.2.val (by omega) (by omega) (by omega)⟩

def bitInt (b:Bool):ℤ:=if b then 1 else 0
theorem grid_small : ∀ z e x y : Bool,
    bitInt e≤bitInt y → bitInt z+bitInt e≤1 → bitInt x+bitInt y≤1 →
    (gridTags (bitInt z) (bitInt e) (bitInt x) (bitInt y)).card≤8 →
    z=true ∧ e=false ∧ x=false ∧ y=true := by decide

theorem grid_count_exact : (gridTags 1 0 0 1).card=8 := by decide

theorem grid_square {c:ℤ} (hit : (2,c)∈gridTags 1 0 0 1) : c=1 ∨ c= -2 := by
  have eq : gridTags 1 0 0 1=({(1,-1),(1,1),(2,1),(2,-2),(3,-1),(3,3),(3,-3),(3,1)}:Finset (ℕ×ℤ)):=by decide
  rw [eq] at hit
  simpa using hit

theorem Grid.equality_data {A B : Poly} {r a : ℕ} (H : Grid A B r a) (cap : (weightValues B).card=8) :
    H.z=1 ∧ H.e=0 ∧ H.x=0 ∧ H.y=1 ∧
    ∃v:ℕ×ℤ→ℝ,∀k i c,0<k → k<4 → c≠0 → Rep (A.coeff r) k c (B.coeff i) →
      (k,c)∈gridTags 1 0 0 1 ∧ B.coeff i=v (k,c) := by
  obtain ⟨bz,be,bx,yy,ey,ze,xy⟩:=H.limits
  have ib : ∀i:ℤ,IsBit i → ∃b:Bool,bitInt b=i:=by
    intro i z;rcases z with z|o
    · exact ⟨false,z.symm⟩
    · exact ⟨true,o.symm⟩
  have by' : IsBit H.y:=by change H.y=0 ∨ H.y=1;rcases bx with z|o <;> omega
  obtain ⟨z,ez⟩:=ib _ bz
  obtain ⟨e,ee⟩:=ib _ be
  obtain ⟨x,ex⟩:=ib _ bx
  obtain ⟨y,ey'⟩:=ib _ by'
  have bound:=tag_bound H.S H.witnesses
  rw [cap] at bound
  have h:=grid_small z e x y (by rwa [ee,ey']) (by rwa [ez,ee]) (by rwa [ex,ey']) (by rwa [ez,ee,ex,ey'])
  obtain ⟨rfl,rfl,rfl,rfl⟩:=h
  change 1=H.z at ez
  change 0=H.e at ee
  change 0=H.x at ex
  change 1=H.y at ey'
  have f:=H.witnesses
  rw [←ez,←ee,←ex,←ey'] at f
  obtain ⟨v,spec⟩:=full_tags H.S f (cap ▸ grid_count_exact)
  exact ⟨ez.symm,ee.symm,ex.symm,ey'.symm,v,fun k i c kp kn nz=>spec k i c kp (by rwa [H.dg]) nz⟩

end Green28R24
