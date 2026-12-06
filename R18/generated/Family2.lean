import Candidates

namespace Green28R18.Family2

private theorem leaf0 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨0,0,0⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(0:ℝ)*u+(0:ℝ)*(1-u)+(0:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (1:ℝ)*u^2+(0:ℝ)*u+((-1):ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (2:ℝ)*w=(2:ℝ)+((-1):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨1,0,-1,2,2,-1⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf1 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨0,0,1⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(0:ℝ)*u+(0:ℝ)*(1-u)+(1:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (3:ℝ)*u^2+((-1):ℝ)*u+((-1):ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (3:ℝ)*w=(2:ℝ)+((-1):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨3,-1,-1,3,2,-1⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf2 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨0,0,2⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(0:ℝ)*u+(0:ℝ)*(1-u)+(2:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (2:ℝ)*u^2+((-1):ℝ)*u+(0:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (4:ℝ)*w=(2:ℝ)+((-1):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨2,-1,0,4,2,-1⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf3 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨0,0,3⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(0:ℝ)*u+(0:ℝ)*(1-u)+(3:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (5:ℝ)*u^2+((-3):ℝ)*u+(1:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (5:ℝ)*w=(2:ℝ)+((-1):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨5,-3,1,5,2,-1⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf4 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨0,0,4⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(0:ℝ)*u+(0:ℝ)*(1-u)+(4:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (3:ℝ)*u^2+((-2):ℝ)*u+(1:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (6:ℝ)*w=(2:ℝ)+((-1):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨3,-2,1,6,2,-1⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf5 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨0,1,0⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(0:ℝ)*u+(1:ℝ)*(1-u)+(0:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (1:ℝ)*u^2+((-1):ℝ)*u+(0:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (2:ℝ)*w=(1:ℝ)+(0:ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨1,-1,0,2,1,0⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf6 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨0,1,1⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(0:ℝ)*u+(1:ℝ)*(1-u)+(1:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (3:ℝ)*u^2+((-3):ℝ)*u+(1:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (3:ℝ)*w=(1:ℝ)+(0:ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨3,-3,1,3,1,0⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf7 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨0,1,2⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(0:ℝ)*u+(1:ℝ)*(1-u)+(2:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (2:ℝ)*u^2+((-2):ℝ)*u+(1:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (4:ℝ)*w=(1:ℝ)+(0:ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨2,-2,1,4,1,0⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf8 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨0,1,3⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(0:ℝ)*u+(1:ℝ)*(1-u)+(3:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (5:ℝ)*u^2+((-5):ℝ)*u+(3:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (5:ℝ)*w=(1:ℝ)+(0:ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨5,-5,3,5,1,0⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf9 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨0,2,0⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(0:ℝ)*u+(2:ℝ)*(1-u)+(0:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (1:ℝ)*u^2+((-2):ℝ)*u+(1:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (2:ℝ)*w=(0:ℝ)+(1:ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨1,-2,1,2,0,1⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf10 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨0,2,1⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(0:ℝ)*u+(2:ℝ)*(1-u)+(1:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (3:ℝ)*u^2+((-5):ℝ)*u+(3:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (3:ℝ)*w=(0:ℝ)+(1:ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨3,-5,3,3,0,1⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf11 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨0,2,2⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(0:ℝ)*u+(2:ℝ)*(1-u)+(2:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (2:ℝ)*u^2+((-3):ℝ)*u+(2:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (4:ℝ)*w=(0:ℝ)+(1:ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨2,-3,2,4,0,1⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf12 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨0,3,0⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(0:ℝ)*u+(3:ℝ)*(1-u)+(0:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (1:ℝ)*u^2+((-3):ℝ)*u+(2:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (2:ℝ)*w=((-1):ℝ)+(2:ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨1,-3,2,2,-1,2⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf13 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨0,3,1⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(0:ℝ)*u+(3:ℝ)*(1-u)+(1:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (3:ℝ)*u^2+((-7):ℝ)*u+(5:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (3:ℝ)*w=((-1):ℝ)+(2:ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨3,-7,5,3,-1,2⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf14 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨0,4,0⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(0:ℝ)*u+(4:ℝ)*(1-u)+(0:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (1:ℝ)*u^2+((-4):ℝ)*u+(3:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (2:ℝ)*w=((-2):ℝ)+(3:ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨1,-4,3,2,-2,3⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf15 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨1,0,0⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(1:ℝ)*u+(0:ℝ)*(1-u)+(0:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (1:ℝ)*u^2+(1:ℝ)*u+((-1):ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (1:ℝ)*w=(1:ℝ)+((-1):ℝ)*u := by
    nlinarith only [sh,poly]
  exfalso
  exact (by
    apply _alpha.wv;linarith only [weight])

private theorem leaf16 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨1,0,1⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(1:ℝ)*u+(0:ℝ)*(1-u)+(1:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (3:ℝ)*u^2+(1:ℝ)*u+((-1):ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (3:ℝ)*w=(2:ℝ)+((-2):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨3,1,-1,3,2,-2⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf17 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨1,0,2⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(1:ℝ)*u+(0:ℝ)*(1-u)+(2:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (1:ℝ)*u^2+(0:ℝ)*u+(0:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (2:ℝ)*w=(1:ℝ)+((-1):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨1,0,0,2,1,-1⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf18 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨1,0,3⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(1:ℝ)*u+(0:ℝ)*(1-u)+(3:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (5:ℝ)*u^2+((-1):ℝ)*u+(1:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (5:ℝ)*w=(2:ℝ)+((-2):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨5,-1,1,5,2,-2⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf19 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨1,1,0⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(1:ℝ)*u+(1:ℝ)*(1-u)+(0:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (1:ℝ)*u^2+(0:ℝ)*u+(0:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (2:ℝ)*w=(1:ℝ)+((-1):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨1,0,0,2,1,-1⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf20 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨1,1,1⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(1:ℝ)*u+(1:ℝ)*(1-u)+(1:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (3:ℝ)*u^2+((-1):ℝ)*u+(1:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (3:ℝ)*w=(1:ℝ)+((-1):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨3,-1,1,3,1,-1⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf21 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨1,1,2⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(1:ℝ)*u+(1:ℝ)*(1-u)+(2:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (2:ℝ)*u^2+((-1):ℝ)*u+(1:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (4:ℝ)*w=(1:ℝ)+((-1):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨2,-1,1,4,1,-1⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf22 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨1,2,0⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(1:ℝ)*u+(2:ℝ)*(1-u)+(0:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (1:ℝ)*u^2+((-1):ℝ)*u+(1:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (1:ℝ)*w=(0:ℝ)+(0:ℝ)*u := by
    nlinarith only [sh,poly]
  exfalso
  exact (by
    linarith only [weight,_alpha.wp])

private theorem leaf23 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨1,2,1⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(1:ℝ)*u+(2:ℝ)*(1-u)+(1:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (1:ℝ)*u^2+((-1):ℝ)*u+(1:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (1:ℝ)*w=(0:ℝ)+(0:ℝ)*u := by
    nlinarith only [sh,poly]
  exfalso
  exact (by
    linarith only [weight,_alpha.wp])

private theorem leaf24 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨1,3,0⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(1:ℝ)*u+(3:ℝ)*(1-u)+(0:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (1:ℝ)*u^2+((-2):ℝ)*u+(2:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (2:ℝ)*w=((-1):ℝ)+(1:ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨1,-2,2,2,-1,1⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf25 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨2,0,0⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(2:ℝ)*u+(0:ℝ)*(1-u)+(0:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (1:ℝ)*u^2+(2:ℝ)*u+((-1):ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (2:ℝ)*w=(2:ℝ)+((-3):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨1,2,-1,2,2,-3⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf26 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨2,0,1⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(2:ℝ)*u+(0:ℝ)*(1-u)+(1:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (3:ℝ)*u^2+(3:ℝ)*u+((-1):ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (3:ℝ)*w=(2:ℝ)+((-3):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨3,3,-1,3,2,-3⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf27 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨2,0,2⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(2:ℝ)*u+(0:ℝ)*(1-u)+(2:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (2:ℝ)*u^2+(1:ℝ)*u+(0:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (4:ℝ)*w=(2:ℝ)+((-3):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨2,1,0,4,2,-3⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf28 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨2,1,0⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(2:ℝ)*u+(1:ℝ)*(1-u)+(0:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (1:ℝ)*u^2+(1:ℝ)*u+(0:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (2:ℝ)*w=(1:ℝ)+((-2):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨1,1,0,2,1,-2⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf29 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨2,1,1⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(2:ℝ)*u+(1:ℝ)*(1-u)+(1:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (3:ℝ)*u^2+(1:ℝ)*u+(1:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (3:ℝ)*w=(1:ℝ)+((-2):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨3,1,1,3,1,-2⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf30 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨2,2,0⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(2:ℝ)*u+(2:ℝ)*(1-u)+(0:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (1:ℝ)*u^2+(0:ℝ)*u+(1:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (2:ℝ)*w=(0:ℝ)+((-1):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨1,0,1,2,0,-1⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf31 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨3,0,0⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(3:ℝ)*u+(0:ℝ)*(1-u)+(0:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (1:ℝ)*u^2+(3:ℝ)*u+((-1):ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (1:ℝ)*w=(1:ℝ)+((-2):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨1,3,-1,1,1,-2⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf32 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨3,0,1⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(3:ℝ)*u+(0:ℝ)*(1-u)+(1:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (3:ℝ)*u^2+(5:ℝ)*u+((-1):ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (3:ℝ)*w=(2:ℝ)+((-4):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨3,5,-1,3,2,-4⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf33 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨3,1,0⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(3:ℝ)*u+(1:ℝ)*(1-u)+(0:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (1:ℝ)*u^2+(2:ℝ)*u+(0:ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (2:ℝ)*w=(1:ℝ)+((-3):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨1,2,0,2,1,-3⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

private theorem leaf34 {u w : ℝ} (_alpha : Alphabet u w) (_rows : Rows u w)
    (_wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) (eq : (⟨4,0,0⟩ : Counts).eqn u w u) : Candidate u w := by
  replace eq : u*u+(4:ℝ)*u+(0:ℝ)*(1-u)+(0:ℝ)*w=1 := by
    simpa only [Counts.eqn,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] using eq
  have poly : (1:ℝ)*u^2+(4:ℝ)*u+((-1):ℝ)=0 := by nlinarith only [sh,eq]
  have weight : (2:ℝ)*w=(2:ℝ)+((-5):ℝ)*u := by
    nlinarith only [sh,poly]
  let p : Params:=⟨1,4,-1,2,2,-5⟩
  have test : Realizes p u w := by
    constructor
    · norm_num [p] at poly ⊢; exact poly
    · norm_num [p] at weight ⊢; exact weight
  exact (no_scalar_row test _alpha.irr .w _rows.atW (by decide)).elim

theorem classify {u w : ℝ} (alpha : Alphabet u w) (rows : Rows u w)
    (wh : w≠(1-u*(1-u))) (sh : (1-u*(1-u))=2*w) : Candidate u w := by
  obtain ⟨c,hc,eq⟩:=rows.atU
  simp only [shortCounts,List.mem_cons,List.not_mem_nil,or_false] at hc
  rcases hc with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact leaf0 alpha rows wh sh eq
  · exact leaf1 alpha rows wh sh eq
  · exact leaf2 alpha rows wh sh eq
  · exact leaf3 alpha rows wh sh eq
  · exact leaf4 alpha rows wh sh eq
  · exact leaf5 alpha rows wh sh eq
  · exact leaf6 alpha rows wh sh eq
  · exact leaf7 alpha rows wh sh eq
  · exact leaf8 alpha rows wh sh eq
  · exact leaf9 alpha rows wh sh eq
  · exact leaf10 alpha rows wh sh eq
  · exact leaf11 alpha rows wh sh eq
  · exact leaf12 alpha rows wh sh eq
  · exact leaf13 alpha rows wh sh eq
  · exact leaf14 alpha rows wh sh eq
  · exact leaf15 alpha rows wh sh eq
  · exact leaf16 alpha rows wh sh eq
  · exact leaf17 alpha rows wh sh eq
  · exact leaf18 alpha rows wh sh eq
  · exact leaf19 alpha rows wh sh eq
  · exact leaf20 alpha rows wh sh eq
  · exact leaf21 alpha rows wh sh eq
  · exact leaf22 alpha rows wh sh eq
  · exact leaf23 alpha rows wh sh eq
  · exact leaf24 alpha rows wh sh eq
  · exact leaf25 alpha rows wh sh eq
  · exact leaf26 alpha rows wh sh eq
  · exact leaf27 alpha rows wh sh eq
  · exact leaf28 alpha rows wh sh eq
  · exact leaf29 alpha rows wh sh eq
  · exact leaf30 alpha rows wh sh eq
  · exact leaf31 alpha rows wh sh eq
  · exact leaf32 alpha rows wh sh eq
  · exact leaf33 alpha rows wh sh eq
  · exact leaf34 alpha rows wh sh eq
end Green28R18.Family2
