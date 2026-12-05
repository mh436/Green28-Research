import Case04x05K16Part0

set_option linter.unusedVariables false

set_option maxRecDepth 4000

namespace Green28R16.Case04x05K16

theorem h380 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h23 G cap w0 w1 v0

theorem h381 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h25 G cap w0 w1 v0

theorem h385 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1
  have w0 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h30 G cap v0 w0 v1

theorem h389 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 2 = 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h35 G cap w0 v0 v1

theorem h390 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h37 G cap w0 v0 v1

theorem h391 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h39 G cap w0 w1 v0

theorem h392 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 3 = 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  exact h41 G cap w0 v0 v1

theorem h393 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h43 G cap w0 w1 v0

theorem h394 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h45 G cap w0 w1 v0

theorem h398 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h50 G cap w0 w1 v0

theorem h400 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h52 G cap w0 w1 v0

theorem h405 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 1 = 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h58 G cap w0 v0 v1

theorem h406 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h59 G cap w0 w1 v0

theorem h409 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h63 G cap w0 w1 v0

theorem h410 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0
  have w0 : (G.a 0 = 1) := Classical.byContradiction (fun a => h1 G cap a)
  have w1 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h65 G cap w0 w1 v0

theorem h411 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1
  have w0 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h68 G cap v0 w0 v1

theorem h412 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1
  have w0 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h70 G cap v0 w0 v1

theorem h416 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h79 G cap v0 w0 v1

theorem h417 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1
  have w0 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h83 G cap v0 w0 v1

theorem h418 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1
  have w0 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h85 G cap v0 w0 v1

theorem h419 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h88 G cap w0 w1 v0

theorem h420 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h90 G cap w0 w1 v0

theorem h421 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h92 G cap w0 w1 v0

theorem h423 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h94 G cap w0 w1 v0

theorem h424 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 1 = 1) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h96 G cap w0 v0 v1

theorem h425 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 1 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h98 G cap w0 v0 v1

theorem h426 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h99 G cap v0 w0 v1

theorem h427 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 1 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h100 G cap w0 v0 v1

theorem h428 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 2 = 1) → (G.x 1 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h102 G cap w0 v0 v1

theorem h429 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1
  have w0 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h103 G cap v0 w0 v1

theorem h430 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 2 = 1) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h104 G cap w0 v0 v1

theorem h433 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 1 = G.x 3 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h108 G cap w0 w1 v0

theorem h434 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h110 G cap w0 w1 v0

theorem h435 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h112 G cap w0 w1 v0

theorem h437 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 0) → False := by
  intro v0
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  have w1 : (G.b 0 = 1) := Classical.byContradiction (fun a => h3 G cap a)
  exact h114 G cap w0 w1 v0

theorem h438 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 1 = 1) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h116 G cap w0 v0 v1

theorem h439 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 1 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → False := by
  intro v0 v1
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h118 G cap w0 v0 v1

theorem h442 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 2 = 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → False := by
  intro v0 v1
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h122 G cap w0 v0 v1

theorem h444 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 2 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 2) → False := by
  intro v0 v1
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h124 G cap w0 v0 v1

theorem h445 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 2 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1
  have w0 : (G.b 4 = 1) := Classical.byContradiction (fun a => h4 G cap a)
  exact h125 G cap v0 w0 v1

theorem h446 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 3 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1
  have w0 : (G.a 3 = 1) := Classical.byContradiction (fun a => h2 G cap a)
  exact h126 G cap w0 v0 v1

theorem h448 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have w0 : (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 0)) := fun a => h398 G cap a
  exact h132 G cap v0 v1 v2 v3 v4 w0 v5

theorem h449 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 0)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 0)) := fun a => h400 G cap a
  exact h134 G cap v0 v1 v2 v3 v4 v5 v6 w0 v7 v8

theorem h450 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 0)) := fun a => h375 G cap a
  exact h137 G cap v0 v1 v2 v3 w0

theorem h451 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 1)) := fun a => h378 G cap a
  have w1 : (¬ (G.x 1 + G.y 1 = G.x 3 + G.y 0)) := fun a => h419 G cap a
  exact h139 G cap v0 v1 v2 w0 v3 w1

theorem h452 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 1)) := fun a => h378 G cap a
  have w1 : (¬ (G.x 1 + G.y 1 = G.x 3 + G.y 0)) := fun a => h419 G cap a
  exact h140 G cap v0 v1 v2 w0 v3 w1

theorem h453 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 2)) := fun a => h380 G cap a
  have w1 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 0)) := fun a => h420 G cap a
  exact h141 G cap v0 v1 w0 v2 v3 w1 v4

theorem h454 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 2)) := fun a => h380 G cap a
  have w1 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 0)) := fun a => h420 G cap a
  exact h142 G cap v0 v1 w0 v2 v3 w1 v4

theorem h455 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) := fun a => h381 G cap a
  have w1 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 0)) := fun a => h421 G cap a
  exact h143 G cap v0 w0 v1 v2 v3 w1 v4 v5

theorem h456 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) := fun a => h381 G cap a
  have w1 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 0)) := fun a => h421 G cap a
  exact h144 G cap v0 w0 v1 v2 v3 w1 v4 v5

theorem h459 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 1)) := fun a => h391 G cap a
  have w1 : (¬ (G.x 2 + G.y 1 = G.x 3 + G.y 0)) := fun a => h433 G cap a
  exact h149 G cap v0 v1 v2 w0 v3 v4 v5 w1

theorem h460 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 1)) := fun a => h391 G cap a
  have w1 : (¬ (G.x 2 + G.y 1 = G.x 3 + G.y 0)) := fun a => h433 G cap a
  exact h150 G cap v0 v1 v2 w0 v3 v4 v5 w1

theorem h461 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) → (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 2)) := fun a => h393 G cap a
  have w1 : (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 0)) := fun a => h434 G cap a
  exact h151 G cap v0 v1 w0 v2 v3 w1 v4

theorem h463 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 3)) → (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 3)) := fun a => h394 G cap a
  have w1 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 0)) := fun a => h435 G cap a
  exact h153 G cap v0 w0 v1 w1 v2 v3

theorem h465 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 1)) → (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 2)) → (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 0)) := fun a => h437 G cap a
  exact h155 G cap v0 w0 v1 v2 v3

theorem h466 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 1)) → (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) → (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 3 + G.y 1)) := fun a => h406 G cap a
  exact h160 G cap v0 v1 v2 w0 v3 v4 v5 v6 v7 v8

theorem h467 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 2 = 1)) → (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 2)) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 2)) → (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 2)) → (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) → (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 3 + G.y 2)) := fun a => h409 G cap a
  exact h162 G cap v0 v1 w0 v2 v3 v4 v5

theorem h468 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 3)) → (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 3 + G.y 3)) := fun a => h410 G cap a
  exact h164 G cap v0 w0 v1 v2

theorem h469 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 2)) := fun a => h393 G cap a
  exact h229 G cap w0 v0 v1 v2

theorem h470 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have w0 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 0)) := fun a => h421 G cap a
  exact h239 G cap w0 v0 v1 v2 v3 v4

theorem h472 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 3 + G.y 1)) := fun a => h406 G cap a
  exact h281 G cap w0 v0 v1

theorem h473 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) := fun a => h381 G cap a
  exact h285 G cap w0 v0 v1 v2

theorem h474 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) := fun a => h381 G cap a
  exact h299 G cap w0 v0 v1 v2

theorem h475 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 2)) := fun a => h380 G cap a
  exact h316 G cap w0 v0 v1 v2 v3

theorem h476 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) := fun a => h381 G cap a
  exact h317 G cap w0 v0 v1 v2

theorem h477 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 0 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 0)) := fun a => h400 G cap a
  exact h325 G cap w0 v0 v1

theorem h478 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 0)) := fun a => h421 G cap a
  exact h336 G cap w0 v0 v1

theorem h479 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 2)) := fun a => h380 G cap a
  exact h340 G cap w0 v0 v1 v2

theorem h481 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 1) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 0)) := fun a => h423 G cap a
  exact h354 G cap w0 v0 v1

theorem h482 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 3) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) := fun a => h381 G cap a
  exact h360 G cap w0 v0 v1 v2

theorem h483 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 0 + G.y 4 = G.x 3 + G.y 2)) := fun a => h409 G cap a
  exact h368 G cap w0 v0 v1

theorem h484 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (¬ (G.a 2 = 1)) → False := by
  intro v0 v1 v2 v3 v4
  have w0 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) := fun a => h188 G cap v2 a
  have w1 : (¬ (G.b 1 = 1)) := fun a => h438 G cap a v2
  have w2 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h478 G cap v3 a
  have w3 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) := fun a => h477 G cap v3 a
  have w4 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h167 G cap v0 w1 a)
  have w5 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h367 G cap w3 a w4
  have w6 : (G.x 0 + G.y 3 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h453 G cap v0 a w2 w5 w0)
  have w7 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h344 G cap a v1 w6 w4
  have w8 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h345 G cap a v1 w6 w4
  have w9 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) := fun a => h310 G cap w5 a w6
  have w10 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) := fun a => h234 G cap v2 v3 a w6
  exact h459 G cap v4 w10 w9 w5 w8 w7

theorem h485 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h479 G cap v3 v1 a
  have w1 : (¬ (G.b 1 = 1)) := fun a => h438 G cap a v1
  have w2 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h474 G cap v3 v1 a
  have w3 : (G.x 1 + G.y 1 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h452 G cap w1 w2 w0 a)
  have w4 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v3
  have w5 : (G.a 1 = 1) := Classical.byContradiction (fun a => h484 G cap a w3 v1 v2 w4)
  have w6 : (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 2)) := fun a => h429 G cap w5 a
  have w7 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) := fun a => h359 G cap w6 v3 a
  have w8 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) := fun a => h343 G cap w7 v1 a
  have w9 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h416 G cap w5 a
  have w10 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) := fun a => h372 G cap w5 a
  have w11 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 2)) := fun a => h366 G cap v2 a
  have w12 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) := fun a => h477 G cap v2 a
  have w13 : (¬ (G.b 2 = 1)) := fun a => h442 G cap a v2
  have w14 : (¬ (G.b 3 = 1)) := fun a => h446 G cap a v3
  have w15 : (G.x 1 + G.y 3 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h456 G cap w14 a v0 w7 w8 w11)
  have w16 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) := fun a => h193 G cap w15 a
  have w17 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h275 G cap a w15
  have w18 : (G.x 0 + G.y 3 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h459 G cap w4 w16 a w17 v0 w9)
  have w19 : (G.x 0 + G.y 2 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h448 G cap w13 w10 w2 w12 w16 a)
  exact h192 G cap w19 w18

theorem h486 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) := fun a => h477 G cap v1 a
  have w1 : (¬ (G.b 2 = 1)) := fun a => h442 G cap a v1
  have w2 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v2
  have w3 : (¬ (G.b 1 = 1)) := fun a => h438 G cap a v0
  have w4 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h474 G cap v2 v0 a
  have w5 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h479 G cap v2 v0 a
  have w6 : (G.x 1 + G.y 1 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h452 G cap w3 w4 w5 a)
  have w7 : (G.a 1 = 1) := Classical.byContradiction (fun a => h484 G cap a w6 v0 v1 w2)
  have w8 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) := fun a => h372 G cap w7 a
  have w9 : (G.x 1 + G.y 3 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h485 G cap a v0 v1 v2)
  have w10 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) := fun a => h203 G cap w9 a
  have w11 : (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) := fun a => h211 G cap w9 a
  exact h448 G cap w1 w8 w4 w0 w10 w11

theorem h487 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) := fun a => h486 G cap a v1 v2
  have w1 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h478 G cap v1 a
  have w2 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 1)) := fun a => h238 G cap v1 a
  have w3 : (¬ (G.b 2 = 1)) := fun a => h442 G cap a v1
  have w4 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) := fun a => h483 G cap v2 a
  have w5 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 1)) := fun a => h235 G cap v2 a
  have w6 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v2
  have w7 : (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 1)) := fun a => h196 G cap v0 a
  have w8 : (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) := fun a => h211 G cap v0 a
  have w9 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) := fun a => h258 G cap a v0
  have w10 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) := fun a => h283 G cap a v0
  have w11 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) := fun a => h302 G cap a v0
  have w12 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h326 G cap v0 a
  have w13 : (G.x 1 + G.y 4 = G.x 2 + G.y 2) := Classical.byContradiction (fun a => h461 G cap w6 w4 w10 a w0)
  have w14 : (G.x 0 + G.y 3 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h454 G cap w3 a w1 w12 w9)
  have w15 : (¬ (G.a 1 = 1)) := fun a => h417 G cap a w13
  have w16 : (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 1)) := fun a => h305 G cap w0 a w13
  have w17 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) := fun a => h337 G cap v2 v1 w13 v0 w14 a
  have w18 : (G.b 1 = 1) := Classical.byContradiction (fun a => h466 G cap a w8 w7 w9 w11 w16 w0 w2 w5)
  exact h169 G cap w15 w3 w18 w17

theorem h488 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 1 = 1) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (¬ (G.a 2 = 1)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) := fun a => h477 G cap v2 a
  have w1 : (¬ (G.b 2 = 1)) := fun a => h442 G cap a v2
  have w2 : (G.a 1 = 1) := Classical.byContradiction (fun a => h169 G cap a w1 v0 v1)
  exact h175 G cap v3 w1 w2 v0 w0

theorem h489 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) := fun a => h483 G cap v2 a
  have w1 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v2
  have w2 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) := fun a => h417 G cap v0 a
  have w3 : (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 2)) := fun a => h429 G cap v0 a
  have w4 : (G.x 1 + G.y 3 = G.x 2 + G.y 2) := Classical.byContradiction (fun a => h461 G cap w1 w0 a w2 v1)
  exact h359 G cap w3 v2 w4

theorem h490 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4
  have w0 : (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) := fun a => h486 G cap a v3 v4
  have w1 : (¬ (G.a 1 = 1)) := fun a => h489 G cap a w0 v4
  have w2 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v4
  have w3 : (¬ (G.b 1 = 1)) := fun a => h488 G cap a v1 v3 w2
  have w4 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h167 G cap w1 w3 a)
  have w5 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) := fun a => h477 G cap v3 a
  have w6 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h367 G cap w5 a w4
  have w7 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h478 G cap v3 a
  have w8 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 1)) := fun a => h238 G cap v3 a
  have w9 : (¬ (G.b 2 = 1)) := fun a => h442 G cap a v3
  have w10 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 1)) := fun a => h235 G cap v4 a
  have w11 : (G.x 1 + G.y 4 = G.x 3 + G.y 2) := Classical.byContradiction (fun a => h359 G cap a v4 v0)
  have w12 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) := fun a => h311 G cap w0 a v0
  have w13 : (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 1)) := fun a => h279 G cap w11 a
  have w14 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h472 G cap w11 a
  have w15 : (G.x 0 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h448 G cap w9 v1 w14 w5 a v2)
  have w16 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) := fun a => h469 G cap w11 a w15
  have w17 : (G.x 0 + G.y 3 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h466 G cap w3 v2 a w16 w12 w13 w0 w8 w10)
  have w18 : (G.x 0 + G.y 3 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h454 G cap w9 a w7 w6 w16)
  exact h233 G cap w16 w17 w18

theorem h491 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) → (¬ (G.a 1 = 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 2)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) → (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 1)) → (¬ (G.b 2 = 1)) → (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13
  have w0 : (G.x 1 + G.y 3 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h455 G cap v6 a v7 v2 v0 v9)
  have w1 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) := fun a => h263 G cap a w0
  have w2 : (G.x 0 + G.y 3 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h466 G cap v4 v5 a w1 v0 v1 v8 v11 v13)
  have w3 : (G.x 0 + G.y 3 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h454 G cap v12 a v10 v3 w1)
  exact h233 G cap w1 w2 w3

theorem h492 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) := fun a => h486 G cap a v2 v3
  have w1 : (¬ (G.a 1 = 1)) := fun a => h489 G cap a w0 v3
  have w2 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h487 G cap a v2 v3
  have w3 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 2)) := fun a => h366 G cap v2 a
  have w4 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h478 G cap v2 a
  have w5 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) := fun a => h477 G cap v2 a
  have w6 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 1)) := fun a => h238 G cap v2 a
  have w7 : (¬ (G.b 2 = 1)) := fun a => h442 G cap a v2
  have w8 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) := fun a => h483 G cap v3 a
  have w9 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 1)) := fun a => h235 G cap v3 a
  have w10 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v3
  have w11 : (¬ (G.b 1 = 1)) := fun a => h488 G cap a v0 v2 w10
  have w12 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h167 G cap w1 w11 a)
  have w13 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h367 G cap w5 a w12
  have w14 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) := fun a => h490 G cap a v0 v1 v2 v3
  have w15 : (G.x 1 + G.y 4 = G.x 2 + G.y 2) := Classical.byContradiction (fun a => h461 G cap w10 w8 w14 a w0)
  have w16 : (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 1)) := fun a => h305 G cap w0 a w15
  have w17 : (G.x 1 + G.y 3 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h491 G cap a w16 w14 w13 w11 v1 w1 w2 w0 w3 w4 w6 w7 w9)
  have w18 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) := fun a => h204 G cap v2 w17 a
  have w19 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h293 G cap w17 a
  have w20 : (G.x 0 + G.y 2 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h448 G cap w7 v0 a w5 w18 v1)
  have w21 : (G.x 0 + G.y 3 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h459 G cap w10 w18 a w13 w2 w19)
  exact h261 G cap w15 w21 w20

theorem h493 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (G.x 0 + G.y 2 = G.x 1 + G.y 0) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) := fun a => h216 G cap v1 a
  have w1 : (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) := fun a => h486 G cap a v2 v3
  have w2 : (¬ (G.a 1 = 1)) := fun a => h489 G cap a w1 v3
  have w3 : (G.b 1 = 1) := Classical.byContradiction (fun a => h167 G cap w2 a w0)
  have w4 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) := fun a => h425 G cap w3 a
  have w5 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) := fun a => h424 G cap w3 a
  have w6 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h339 G cap a v1
  have w7 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h487 G cap a v2 v3
  have w8 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 2)) := fun a => h366 G cap v2 a
  have w9 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h478 G cap v2 a
  have w10 : (¬ (G.b 2 = 1)) := fun a => h442 G cap a v2
  have w11 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) := fun a => h483 G cap v3 a
  have w12 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v3
  have w13 : (G.x 1 + G.y 4 = G.x 2 + G.y 2) := Classical.byContradiction (fun a => h461 G cap w12 w11 v0 a w1)
  have w14 : (G.x 1 + G.y 3 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h455 G cap w2 a w7 v0 w4 w8)
  have w15 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h275 G cap a w14
  have w16 : (G.x 0 + G.y 3 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h454 G cap w10 a w9 w15 w5)
  have w17 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h309 G cap w16 a
  have w18 : (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) := fun a => h338 G cap w13 a w16 v1
  exact h451 G cap w2 w6 w17 w18

theorem h494 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 0) → (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) := fun a => h486 G cap a v1 v2
  have w1 : (¬ (G.a 1 = 1)) := fun a => h489 G cap a w0 v2
  have w2 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h487 G cap a v1 v2
  have w3 : (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 2)) := fun a => h212 G cap v1 a
  have w4 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) := fun a => h483 G cap v2 a
  have w5 : (¬ (G.b 3 = 1)) := fun a => h446 G cap a v2
  have w6 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v2
  have w7 : (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) := fun a => h216 G cap v0 a
  have w8 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) := fun a => h219 G cap a v0
  have w9 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) := fun a => h327 G cap a v0
  have w10 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h339 G cap a v0
  have w11 : (G.b 1 = 1) := Classical.byContradiction (fun a => h167 G cap w1 a w7)
  have w12 : (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 1)) := fun a => h405 G cap w11 a
  have w13 : (G.x 1 + G.y 3 = G.x 2 + G.y 2) := Classical.byContradiction (fun a => h493 G cap a v0 v1 v2)
  have w14 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h282 G cap w13 a
  have w15 : (G.x 1 + G.y 4 = G.x 3 + G.y 2) := Classical.byContradiction (fun a => h359 G cap a v2 w13)
  have w16 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) := fun a => h329 G cap v2 w15 a v0
  have w17 : (G.x 1 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h459 G cap w6 w8 w16 a w2 w14)
  have w18 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h350 G cap w16 w17 a
  have w19 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h475 G cap w15 v1 w17 a
  have w20 : (G.x 1 + G.y 1 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h451 G cap w1 w10 w19 a)
  have w21 : (G.x 0 + G.y 3 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h449 G cap w5 w9 w19 w18 a w16 w4 w12 w3)
  exact h330 G cap w19 w20 w21

theorem h495 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 2) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1
  have w0 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v1
  have w1 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h487 G cap a v0 v1
  have w2 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) := fun a => h494 G cap a v0 v1
  have w3 : (G.x 0 + G.y 2 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h492 G cap w2 a v0 v1)
  have w4 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) := fun a => h192 G cap w3 a
  have w5 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) := fun a => h208 G cap w3 a
  have w6 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h209 G cap a w3
  have w7 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h210 G cap a w3
  exact h459 G cap w0 w5 w4 w6 w1 w7

theorem h496 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 3 + G.y 1) → (¬ (G.a 2 = 1)) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) := fun a => h192 G cap v0 a
  have w1 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) := fun a => h208 G cap v0 a
  have w2 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h209 G cap a v0
  have w3 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h210 G cap a v0
  have w4 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h211 G cap a v0
  exact h459 G cap v1 w1 w0 w2 w4 w3

theorem h497 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4
  have w0 : (¬ (G.a 1 = 1)) := fun a => h429 G cap a v0
  have w1 : (¬ (G.b 2 = 1)) := fun a => h430 G cap a v0
  have w2 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h472 G cap v0 a
  have w3 : (G.x 0 + G.y 2 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h448 G cap w1 v3 w2 a v2 v4)
  have w4 : (G.x 1 + G.y 1 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h451 G cap w0 w2 v1 a)
  exact h312 G cap w2 w4 w3

theorem h498 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.a 1 = 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8 v9
  have w0 : (G.x 1 + G.y 1 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h451 G cap v1 v0 v3 a)
  have w1 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) := fun a => h312 G cap v0 w0 a
  have w2 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h335 G cap a w0
  have w3 : (G.b 2 = 1) := Classical.byContradiction (fun a => h448 G cap a v8 v0 w1 v5 v9)
  have w4 : (G.x 1 + G.y 2 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h453 G cap v1 v4 w2 v7 a)
  have w5 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 2)) := fun a => h428 G cap w3 a
  have w6 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) := fun a => h214 G cap a w4
  have w7 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 0)) := fun a => h263 G cap w4 a
  exact h455 G cap v1 w7 v6 v2 w6 w5

theorem h500 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) := fun a => h495 G cap a v1
  have w1 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v1
  have w2 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 3)) := fun a => h418 G cap v0 a
  have w3 : (G.x 2 + G.y 2 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h489 G cap v0 a v1)
  have w4 : (G.x 2 + G.y 3 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h463 G cap w1 w2 a w0)
  exact h189 G cap w3 w4

theorem h501 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 1 = 1) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) := fun a => h495 G cap a v2
  have w1 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) := fun a => h483 G cap v2 a
  have w2 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v2
  have w3 : (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) := fun a => h438 G cap v0 a
  have w4 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 1)) := fun a => h439 G cap v0 a
  have w5 : (G.x 1 + G.y 4 = G.x 2 + G.y 2) := Classical.byContradiction (fun a => h461 G cap w2 w1 v1 a w3)
  have w6 : (G.x 1 + G.y 4 = G.x 2 + G.y 3) := Classical.byContradiction (fun a => h463 G cap w2 a w4 w0)
  exact h284 G cap w6 w5

theorem h502 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (G.x 1 + G.y 1 = G.x 2 + G.y 0) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.a 2 = 1)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have w0 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h335 G cap a v2
  have w1 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h363 G cap w0 a v0 v3
  have w2 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) := fun a => h310 G cap v1 a v0
  have w3 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h344 G cap a v2 v0 v3
  exact h459 G cap v5 v4 w2 v1 w1 w3

theorem h503 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have w0 : (¬ (G.a 1 = 1)) := fun a => h500 G cap a v6
  have w1 : (G.x 1 + G.y 1 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h451 G cap w0 v2 v1 a)
  have w2 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h335 G cap a w1
  have w3 : (¬ (G.b 1 = 1)) := fun a => h501 G cap a v3 v6
  have w4 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h167 G cap w0 w3 a)
  have w5 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v6
  have w6 : (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) := fun a => h496 G cap a w5
  have w7 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h502 G cap a v0 w1 w4 v4 w5
  have w8 : (G.x 1 + G.y 3 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h498 G cap v2 w0 v3 v1 w7 v4 a v0 v5 w6)
  have w9 : (G.x 1 + G.y 2 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h453 G cap w0 w7 w2 v0 a)
  exact h258 G cap w9 w8

theorem h504 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4 v5
  have w0 : (¬ (G.b 1 = 1)) := fun a => h501 G cap a v2 v5
  have w1 : (¬ (G.a 1 = 1)) := fun a => h500 G cap a v5
  have w2 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h167 G cap w1 w0 a)
  have w3 : (G.x 1 + G.y 1 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h451 G cap w1 v1 v0 a)
  have w4 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) := fun a => h312 G cap v1 w3 a
  have w5 : (G.x 1 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h503 G cap a v0 v1 v2 v3 v4 v5)
  exact h367 G cap w4 w5 w2

theorem h505 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 1) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) := fun a => h495 G cap a v2
  have w1 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) := fun a => h483 G cap v2 a
  have w2 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v2
  have w3 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 1)) := fun a => h476 G cap v2 a v0
  have w4 : (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) := fun a => h479 G cap v2 a v0
  have w5 : (G.x 1 + G.y 4 = G.x 2 + G.y 3) := Classical.byContradiction (fun a => h463 G cap w2 a w3 w0)
  have w6 : (G.x 1 + G.y 4 = G.x 2 + G.y 2) := Classical.byContradiction (fun a => h461 G cap w2 w1 v1 a w4)
  exact h284 G cap w5 w6

theorem h506 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.a 1 = 1)) := fun a => h500 G cap a v3
  have w1 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v3
  have w2 : (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) := fun a => h496 G cap a w1
  have w3 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) := fun a => h495 G cap a v3
  have w4 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) := fun a => h483 G cap v3 a
  have w5 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 2)) := fun a => h215 G cap v3 a
  have w6 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h505 G cap a v0 v3
  have w7 : (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 2)) := fun a => h497 G cap a w6 v1 v2 w2
  have w8 : (G.x 0 + G.y 2 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h504 G cap w6 a v0 v1 v2 v3)
  have w9 : (¬ (G.b 2 = 1)) := fun a => h376 G cap a w8
  have w10 : (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) := fun a => h474 G cap v3 a w8
  have w11 : (G.x 1 + G.y 4 = G.x 2 + G.y 2) := Classical.byContradiction (fun a => h461 G cap w1 w4 v0 a w10)
  have w12 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 2)) := fun a => h243 G cap a w11
  have w13 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 3)) := fun a => h284 G cap a w11
  have w14 : (G.x 0 + G.y 3 = G.x 3 + G.y 2) := Classical.byContradiction (fun a => h467 G cap w9 a w12 w7 w3 w5)
  have w15 : (G.x 2 + G.y 3 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h463 G cap w1 w13 a w3)
  have w16 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) := fun a => h240 G cap a w14
  have w17 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h289 G cap a w14
  have w18 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h290 G cap w14 a
  have w19 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) := fun a => h266 G cap w15 a
  have w20 : (G.x 1 + G.y 3 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h455 G cap w0 a w17 v0 w16 w12)
  have w21 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h275 G cap a w20
  have w22 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h288 G cap w20 a
  exact h454 G cap w9 w18 w22 w21 w19

theorem h507 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v2
  have w1 : (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) := fun a => h496 G cap a w0
  have w2 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) := fun a => h495 G cap a v2
  have w3 : (G.x 1 + G.y 3 = G.x 2 + G.y 2) := Classical.byContradiction (fun a => h506 G cap a v0 v1 v2)
  have w4 : (G.x 1 + G.y 4 = G.x 3 + G.y 2) := Classical.byContradiction (fun a => h359 G cap a v2 w3)
  have w5 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 3)) := fun a => h227 G cap w2 w4 a
  have w6 : (G.x 0 + G.y 3 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h497 G cap w4 a v0 v1 w1)
  have w7 : (G.x 2 + G.y 3 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h463 G cap w0 w5 a w2)
  exact h476 G cap v2 w7 w6

theorem h508 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have w0 : (G.x 0 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h507 G cap a v1 v2)
  have w1 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) := fun a => h223 G cap w0 a
  have w2 : (¬ (G.a 1 = 1)) := fun a => h500 G cap a v2
  have w3 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h450 G cap w2 a v1 w1)
  have w4 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h220 G cap a w0
  have w5 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h183 G cap a w0
  have w6 : (¬ (G.b 2 = 1)) := fun a => h389 G cap a w0
  have w7 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) := fun a => h495 G cap a v2
  have w8 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v2
  have w9 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 3)) := fun a => h227 G cap w7 v0 a
  have w10 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) := fun a => h469 G cap v0 a w0
  have w11 : (G.x 2 + G.y 3 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h463 G cap w8 w9 a w7)
  have w12 : (G.x 0 + G.y 3 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h454 G cap w6 a w4 w5 w10)
  exact h470 G cap v2 v0 w11 w12 w3

theorem h509 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 3 = G.x 3 + G.y 1) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) → (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 0)) → (¬ (G.a 1 = 1)) → False := by
  intro v0 v1 v2 v3 v4
  have w0 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 2)) := fun a => h187 G cap v0 a
  have w1 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) := fun a => h346 G cap v0 a
  exact h455 G cap v4 v3 v2 v1 w1 w0

theorem h510 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0 v1
  have w0 : (¬ (G.a 1 = 1)) := fun a => h500 G cap a v1
  have w1 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) := fun a => h495 G cap a v1
  have w2 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) := fun a => h483 G cap v1 a
  have w3 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v1
  have w4 : (G.x 0 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h507 G cap a v0 v1)
  have w5 : (¬ (G.b 2 = 1)) := fun a => h389 G cap a w4
  have w6 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h183 G cap a w4
  have w7 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 0)) := fun a => h193 G cap a w4
  have w8 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h203 G cap a w4
  have w9 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h220 G cap a w4
  have w10 : (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 2)) := fun a => h508 G cap a v0 v1
  have w11 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) := fun a => h359 G cap w10 v1 a
  have w12 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 1)) := fun a => h509 G cap a w11 w8 w7 w0
  have w13 : (G.x 1 + G.y 4 = G.x 2 + G.y 3) := Classical.byContradiction (fun a => h463 G cap w3 a w12 w1)
  have w14 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) := fun a => h284 G cap w13 a
  have w15 : (G.x 2 + G.y 2 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h461 G cap w3 w2 w11 w14 a)
  have w16 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) := fun a => h188 G cap w15 a
  have w17 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) := fun a => h343 G cap w11 w15 a
  have w18 : (G.x 0 + G.y 3 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h454 G cap w5 a w9 w6 w16)
  have w19 : (G.x 1 + G.y 3 = G.x 3 + G.y 2) := Classical.byContradiction (fun a => h455 G cap w0 w7 w8 w11 w17 a)
  exact h241 G cap w15 w19 w4 w18

theorem h511 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 3) → False := by
  intro v0
  have w0 : (¬ (G.a 2 = 1)) := fun a => h445 G cap a v0
  have w1 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) := fun a => h495 G cap a v0
  have w2 : (¬ (G.a 1 = 1)) := fun a => h500 G cap a v0
  have w3 : (G.x 0 + G.y 2 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h510 G cap a v0)
  have w4 : (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) := fun a => h216 G cap w3 a
  have w5 : (G.b 1 = 1) := Classical.byContradiction (fun a => h167 G cap w2 a w4)
  have w6 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 1)) := fun a => h439 G cap w5 a
  have w7 : (G.x 1 + G.y 3 = G.x 2 + G.y 2) := Classical.byContradiction (fun a => h501 G cap w5 a v0)
  have w8 : (G.x 1 + G.y 4 = G.x 2 + G.y 3) := Classical.byContradiction (fun a => h463 G cap w0 a w6 w1)
  have w9 : (G.x 1 + G.y 4 = G.x 3 + G.y 2) := Classical.byContradiction (fun a => h359 G cap a v0 w7)
  exact h227 G cap w1 w9 w8

theorem h512 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) := fun a => h511 G cap a
  have w1 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h283 G cap v1 a
  have w2 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h282 G cap v1 a
  have w3 : (¬ (G.a 1 = 1)) := fun a => h429 G cap a v0
  have w4 : (¬ (G.b 2 = 1)) := fun a => h430 G cap a v0
  have w5 : (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 3)) := fun a => h186 G cap v0 a
  have w6 : (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 1)) := fun a => h279 G cap v0 a
  have w7 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h472 G cap v0 a
  have w8 : (G.b 3 = 1) := Classical.byContradiction (fun a => h468 G cap a w5 w0)
  have w9 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h377 G cap w8 a
  have w10 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) := fun a => h390 G cap w8 a
  have w11 : (G.x 1 + G.y 1 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h451 G cap w3 w7 w9 a)
  have w12 : (¬ (G.a 2 = 1)) := fun a => h411 G cap a w11
  have w13 : (G.x 2 + G.y 4 = G.x 3 + G.y 2) := Classical.byContradiction (fun a => h176 G cap w12 w4 w8 a)
  have w14 : (G.x 1 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h459 G cap w12 v2 w10 a w1 w2)
  exact h332 G cap w6 w13 w14

theorem h513 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.a 1 = 1)) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) := fun a => h511 G cap a
  have w1 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h283 G cap v2 a
  have w2 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h282 G cap v2 a
  have w3 : (G.b 3 = 1) := Classical.byContradiction (fun a => h178 G cap v0 a w0)
  have w4 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h377 G cap w3 a
  have w5 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h379 G cap w3 a
  have w6 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) := fun a => h390 G cap w3 a
  have w7 : (G.x 1 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h459 G cap v0 v3 w6 a w1 w2)
  have w8 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h278 G cap w5 v2 w7 a
  have w9 : (G.x 1 + G.y 1 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h451 G cap v1 w8 w4 a)
  have w10 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) := fun a => h312 G cap w8 w9 a
  have w11 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 1)) := fun a => h481 G cap a w9
  have w12 : (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) := fun a => h367 G cap w10 w7 a
  have w13 : (G.x 2 + G.y 4 = G.x 3 + G.y 2) := Classical.byContradiction (fun a => h465 G cap v0 w11 a w0)
  have w14 : (G.b 1 = 1) := Classical.byContradiction (fun a => h167 G cap v1 a w12)
  have w15 : (G.x 1 + G.y 4 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h332 G cap a w13 w7)
  exact h427 G cap w14 w15

theorem h514 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.a 2 = 1) → (¬ (G.a 1 = 1)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) := fun a => h385 G cap v1 a
  have w1 : (¬ (G.b 1 = 1)) := fun a => h76 G cap v1 a v0
  have w2 : (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) := fun a => h367 G cap w0 v0 a
  exact h167 G cap v2 w1 w2

theorem h515 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 1 = 1) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (¬ (G.b 2 = 1)) → (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) → (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → (¬ (G.a 1 = 1)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have w0 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) := fun a => h424 G cap v0 a
  have w1 : (G.x 0 + G.y 2 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h169 G cap v5 v2 v0 a)
  have w2 : (G.x 0 + G.y 3 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h453 G cap v5 a v3 v1 w0)
  have w3 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h339 G cap a w1
  have w4 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h309 G cap w2 a
  exact h451 G cap v5 w3 w4 v4

theorem h516 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) := fun a => h511 G cap a
  have w1 : (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 2)) := fun a => h512 G cap a v1 v2
  have w2 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h283 G cap v1 a
  have w3 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h282 G cap v1 a
  have w4 : (G.a 2 = 1) := Classical.byContradiction (fun a => h513 G cap a v0 v1 v2)
  have w5 : (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) := fun a => h385 G cap w4 a
  have w6 : (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) := fun a => h411 G cap w4 a
  have w7 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h412 G cap w4 a
  have w8 : (¬ (G.b 2 = 1)) := fun a => h82 G cap w4 a v1
  have w9 : (¬ (G.b 3 = 1)) := fun a => h170 G cap v0 w8 w4 a w1
  have w10 : (G.x 1 + G.y 4 = G.x 3 + G.y 3) := Classical.byContradiction (fun a => h468 G cap w9 a w0)
  have w11 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h514 G cap a w4 v0
  have w12 : (¬ (G.b 1 = 1)) := fun a => h515 G cap a w11 w8 w7 w6 v0
  have w13 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h167 G cap v0 w12 a)
  have w14 : (G.x 0 + G.y 3 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h460 G cap w12 v2 a w11 w2 w3)
  have w15 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) := fun a => h216 G cap a w13
  have w16 : (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) := fun a => h192 G cap a w14
  have w17 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h310 G cap w11 w14 a
  have w18 : (G.x 0 + G.y 2 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h448 G cap w8 w15 a w5 v2 w16)
  have w19 : (G.x 1 + G.y 2 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h454 G cap w8 w17 w7 w11 a)
  exact h482 G cap w10 w19 w18

theorem h517 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) := fun a => h511 G cap a
  have w1 : (G.a 1 = 1) := Classical.byContradiction (fun a => h516 G cap a v0 v1)
  have w2 : (¬ (G.a 2 = 1)) := fun a => h5 G cap w1 a
  have w3 : (¬ (G.b 3 = 1)) := fun a => h81 G cap w1 a v0
  exact h178 G cap w2 w3 w0

theorem h518 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 1 = 1) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) := fun a => h511 G cap a
  have w1 : (¬ (G.a 2 = 1)) := fun a => h5 G cap v0 a
  have w2 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h416 G cap v0 a
  have w3 : (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 1)) := fun a => h426 G cap v0 a
  have w4 : (G.b 3 = 1) := Classical.byContradiction (fun a => h178 G cap w1 a w0)
  have w5 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) := fun a => h390 G cap w4 a
  have w6 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h77 G cap v0 w4 a
  have w7 : (G.x 1 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h459 G cap w1 v1 w5 a w6 w2)
  have w8 : (¬ (G.b 2 = 1)) := fun a => h75 G cap v0 a w7
  have w9 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 2)) := fun a => h332 G cap w3 a w7
  exact h176 G cap w1 w8 w4 w9

theorem h519 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 2 + G.y 4 = G.x 3 + G.y 2) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h326 G cap a v1
  have w1 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 0)) := fun a => h275 G cap v1 a
  have w2 : (¬ (G.a 1 = 1)) := fun a => h518 G cap a v2
  have w3 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) := fun a => h517 G cap a v2
  have w4 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 2)) := fun a => h222 G cap v0 a
  have w5 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) := fun a => h269 G cap v0 a v1
  exact h455 G cap w2 w1 w0 w3 w5 w4

theorem h520 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 2)) → (¬ (G.a 2 = 1)) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) := fun a => h511 G cap a
  have w1 : (G.b 3 = 1) := Classical.byContradiction (fun a => h178 G cap v1 a w0)
  have w2 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h377 G cap w1 a
  have w3 : (G.b 2 = 1) := Classical.byContradiction (fun a => h176 G cap v1 a w1 v0)
  have w4 : (G.x 2 + G.y 4 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h465 G cap v1 a v0 w0)
  have w5 : (¬ (G.b 1 = 1)) := fun a => h6 G cap a w3 w1
  have w6 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h376 G cap w3 a
  have w7 : (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) := fun a => h481 G cap w4 a
  exact h452 G cap w5 w6 w2 w7

theorem h521 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → (¬ (G.a 2 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2 v3
  have w0 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) := fun a => h511 G cap a
  have w1 : (G.x 2 + G.y 4 = G.x 3 + G.y 2) := Classical.byContradiction (fun a => h520 G cap a v2)
  have w2 : (¬ (G.b 2 = 1)) := fun a => h444 G cap a w1
  have w3 : (G.b 3 = 1) := Classical.byContradiction (fun a => h178 G cap v2 a w0)
  have w4 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h377 G cap w3 a
  have w5 : (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) := fun a => h496 G cap a v2
  have w6 : (¬ (G.a 1 = 1)) := fun a => h518 G cap a v3
  have w7 : (G.x 1 + G.y 1 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h451 G cap w6 v0 w4 a)
  have w8 : (G.x 0 + G.y 2 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h448 G cap w2 v1 v0 a v3 w5)
  exact h312 G cap v0 w7 w8

theorem h522 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 1 = G.x 1 + G.y 0) → (¬ (G.a 2 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0 v1 v2
  have w0 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) := fun a => h511 G cap a
  have w1 : (G.x 2 + G.y 4 = G.x 3 + G.y 2) := Classical.byContradiction (fun a => h520 G cap a v1)
  have w2 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h519 G cap w1 a v2
  have w3 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 2)) := fun a => h331 G cap a w1
  have w4 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 2)) := fun a => h222 G cap w1 a
  have w5 : (G.b 3 = 1) := Classical.byContradiction (fun a => h178 G cap v1 a w0)
  have w6 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) := fun a => h392 G cap w5 a
  have w7 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h379 G cap w5 a
  have w8 : (¬ (G.a 1 = 1)) := fun a => h518 G cap a v2
  have w9 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) := fun a => h517 G cap a v2
  have w10 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) := fun a => h216 G cap a v0
  have w11 : (G.x 0 + G.y 2 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h521 G cap a w10 v1 v2)
  have w12 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 1)) := fun a => h473 G cap w1 a w11
  have w13 : (G.x 1 + G.y 4 = G.x 2 + G.y 3) := Classical.byContradiction (fun a => h463 G cap v1 a w12 w3)
  have w14 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) := fun a => h284 G cap w13 a
  have w15 : (G.x 2 + G.y 2 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h461 G cap v1 w6 w9 w14 a)
  have w16 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) := fun a => h188 G cap w15 a
  have w17 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) := fun a => h343 G cap w9 w15 a
  have w18 : (G.x 1 + G.y 2 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h453 G cap w8 w7 a w2 w16)
  have w19 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 0)) := fun a => h288 G cap a w18
  have w20 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h286 G cap w15 w1 a w18 w11 v0
  exact h455 G cap w8 w19 w20 w9 w17 w4

theorem h523 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) := fun a => h511 G cap a
  have w1 : (¬ (G.a 1 = 1)) := fun a => h518 G cap a v1
  have w2 : (G.b 3 = 1) := Classical.byContradiction (fun a => h178 G cap v0 a w0)
  have w3 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) := fun a => h373 G cap w2 a
  have w4 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h377 G cap w2 a
  have w5 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h379 G cap w2 a
  have w6 : (G.x 2 + G.y 4 = G.x 3 + G.y 2) := Classical.byContradiction (fun a => h520 G cap a v0)
  have w7 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h519 G cap w6 a v1
  have w8 : (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) := fun a => h522 G cap a v0 v1
  have w9 : (G.b 1 = 1) := Classical.byContradiction (fun a => h167 G cap w1 a w8)
  have w10 : (G.x 0 + G.y 2 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h450 G cap w1 w8 a w3)
  have w11 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) := fun a => h424 G cap w9 a
  have w12 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h339 G cap a w10
  have w13 : (G.x 1 + G.y 2 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h453 G cap w1 w5 a w7 w11)
  have w14 : (G.x 1 + G.y 1 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h451 G cap w1 w12 w4 a)
  exact h335 G cap w13 w14

theorem h524 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 1) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0 v1
  have w0 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) := fun a => h511 G cap a
  have w1 : (G.a 2 = 1) := Classical.byContradiction (fun a => h523 G cap a v1)
  have w2 : (¬ (G.a 1 = 1)) := fun a => h518 G cap a v1
  have w3 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h514 G cap a w1 w2
  have w4 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h412 G cap w1 a
  have w5 : (¬ (G.b 3 = 1)) := fun a => h377 G cap a v0
  have w6 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h309 G cap a v0
  have w7 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) := fun a => h313 G cap a v0
  have w8 : (G.x 1 + G.y 4 = G.x 3 + G.y 3) := Classical.byContradiction (fun a => h468 G cap w5 a w0)
  have w9 : (G.x 1 + G.y 2 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h453 G cap w2 w6 w4 w3 a)
  have w10 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h362 G cap w8 a
  have w11 : (¬ (G.b 1 = 1)) := fun a => h424 G cap a w9
  have w12 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h258 G cap w9 a
  exact h460 G cap w11 v1 w7 w3 w12 w10

theorem h525 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 1)) → False := by
  intro v0
  have w0 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) := fun a => h511 G cap a
  have w1 : (¬ (G.a 1 = 1)) := fun a => h518 G cap a v0
  have w2 : (G.a 2 = 1) := Classical.byContradiction (fun a => h523 G cap a v0)
  have w3 : (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) := fun a => h411 G cap w2 a
  have w4 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h412 G cap w2 a
  have w5 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h514 G cap a w2 w1
  have w6 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h524 G cap a v0
  have w7 : (G.x 0 + G.y 2 = G.x 1 + G.y 1) := Classical.byContradiction (fun a => h451 G cap w1 a w6 w3)
  have w8 : (¬ (G.b 2 = 1)) := fun a => h376 G cap a w7
  have w9 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) := fun a => h253 G cap w7 a
  have w10 : (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 2)) := fun a => h472 G cap a w7
  have w11 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) := fun a => h339 G cap w7 a
  have w12 : (¬ (G.b 3 = 1)) := fun a => h170 G cap w1 w8 w2 a w10
  have w13 : (¬ (G.b 1 = 1)) := fun a => h515 G cap a w5 w8 w4 w3 w1
  have w14 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h450 G cap w1 a w11 w9)
  have w15 : (G.x 1 + G.y 4 = G.x 3 + G.y 3) := Classical.byContradiction (fun a => h468 G cap w12 a w0)
  have w16 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 1)) := fun a => h362 G cap w15 a
  have w17 : (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) := fun a => h482 G cap w15 a w7
  have w18 : (G.x 0 + G.y 3 = G.x 1 + G.y 2) := Classical.byContradiction (fun a => h453 G cap w1 a w4 w5 w17)
  have w19 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h363 G cap w4 a w18 w14
  have w20 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) := fun a => h310 G cap w5 a w18
  exact h460 G cap w13 v0 w20 w5 w19 w16

theorem h526 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.b 2 = 1) → False := by
  intro v0
  have w0 : (G.x 0 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h525 G cap a)
  exact h389 G cap v0 w0

theorem h528 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → False := by
  intro v0
  have w0 : (G.x 0 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h525 G cap a)
  exact h183 G cap v0 w0

theorem h531 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0
  have w0 : (G.x 0 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h525 G cap a)
  exact h203 G cap v0 w0

theorem h532 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 3 + G.y 1) → False := by
  intro v0
  have w0 : (G.x 0 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h525 G cap a)
  exact h208 G cap v0 w0

theorem h534 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0
  have w0 : (G.x 0 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h525 G cap a)
  exact h218 G cap w0 v0

theorem h535 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 2 = G.x 1 + G.y 0) → False := by
  intro v0
  have w0 : (G.x 0 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h525 G cap a)
  exact h219 G cap w0 v0

theorem h536 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 0) → False := by
  intro v0
  have w0 : (G.x 0 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h525 G cap a)
  exact h220 G cap v0 w0

theorem h537 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 0) → False := by
  intro v0
  have w0 : (G.x 0 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h525 G cap a)
  exact h223 G cap w0 v0

theorem h539 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0
  have w0 : (G.x 0 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h525 G cap a)
  exact h246 G cap w0 v0

theorem h541 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → False := by
  intro v0
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) := fun a => h537 G cap a
  have w1 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) := fun a => h535 G cap a
  have w2 : (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 1)) := fun a => h534 G cap a
  have w3 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 1)) := fun a => h539 G cap a
  have w4 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) := fun a => h511 G cap a
  have w5 : (G.x 0 + G.y 2 = G.x 2 + G.y 1) := Classical.byContradiction (fun a => h525 G cap a)
  have w6 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h528 G cap a
  have w7 : (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 1)) := fun a => h532 G cap a
  have w8 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 1)) := fun a => h531 G cap a
  have w9 : (¬ (G.b 2 = 1)) := fun a => h526 G cap a
  have w10 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h536 G cap a
  have w11 : (G.x 0 + G.y 1 = G.x 1 + G.y 0) := Classical.byContradiction (fun a => h450 G cap v0 a w1 w0)
  have w12 : (¬ (G.b 1 = 1)) := fun a => h169 G cap v0 w9 a w1
  have w13 : (G.x 1 + G.y 1 = G.x 2 + G.y 0) := Classical.byContradiction (fun a => h451 G cap v0 w2 w3 a)
  have w14 : (¬ (G.a 2 = 1)) := fun a => h411 G cap a w13
  have w15 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 1)) := fun a => h481 G cap a w13
  have w16 : (G.b 3 = 1) := Classical.byContradiction (fun a => h178 G cap w14 a w4)
  have w17 : (G.x 2 + G.y 4 = G.x 3 + G.y 2) := Classical.byContradiction (fun a => h520 G cap a w14)
  have w18 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h379 G cap w16 a
  have w19 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 2)) := fun a => h222 G cap w17 a
  have w20 : (G.x 1 + G.y 2 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h453 G cap v0 w18 w10 w6 a)
  have w21 : (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) := fun a => h188 G cap a w20
  have w22 : (¬ (G.x 1 + G.y 3 = G.x 3 + G.y 1)) := fun a => h214 G cap a w20
  have w23 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) := fun a => h221 G cap w17 w20 a w13 w5 w11
  have w24 : (¬ (G.x 1 + G.y 4 = G.x 3 + G.y 1)) := fun a => h262 G cap a w20
  have w25 : (¬ (G.x 2 + G.y 3 = G.x 3 + G.y 1)) := fun a => h266 G cap a w20
  exact h491 G cap w22 w24 w23 w6 w12 w7 v0 w8 w21 w19 w10 w25 w9 w15

theorem h542 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.a 2 = 1) → False := by
  intro v0
  have w0 : (G.a 1 = 1) := Classical.byContradiction (fun a => h541 G cap a)
  exact h5 G cap w0 v0

theorem h544 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0
  have w0 : (G.a 1 = 1) := Classical.byContradiction (fun a => h541 G cap a)
  exact h417 G cap w0 v0

theorem h550 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.b 3 = 1)) → False := by
  intro v0
  have w0 : (¬ (G.a 2 = 1)) := fun a => h542 G cap a
  have w1 : (¬ (G.x 2 + G.y 4 = G.x 3 + G.y 3)) := fun a => h511 G cap a
  exact h178 G cap w0 v0 w1

theorem h554 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0
  have w0 : (G.b 3 = 1) := Classical.byContradiction (fun a => h550 G cap a)
  exact h379 G cap w0 v0

theorem h555 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0
  have w0 : (G.b 3 = 1) := Classical.byContradiction (fun a => h550 G cap a)
  exact h392 G cap w0 v0

theorem h558 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (G.x 1 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0
  have w0 : (G.b 3 = 1) := Classical.byContradiction (fun a => h550 G cap a)
  have w1 : (G.a 1 = 1) := Classical.byContradiction (fun a => h541 G cap a)
  exact h81 G cap w1 w0 v0

theorem h563 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 2)) := fun a => h554 G cap a
  have w1 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) := fun a => h528 G cap a
  have w2 : (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) := fun a => h536 G cap a
  have w3 : (¬ (G.b 2 = 1)) := fun a => h526 G cap a
  exact h454 G cap w3 w0 w2 w1 v0

theorem h564 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    (¬ (G.x 2 + G.y 2 = G.x 3 + G.y 1)) → False := by
  intro v0
  have w0 : (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 2)) := fun a => h555 G cap a
  have w1 : (¬ (G.a 2 = 1)) := fun a => h542 G cap a
  have w2 : (¬ (G.x 1 + G.y 4 = G.x 2 + G.y 2)) := fun a => h544 G cap a
  have w3 : (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) := fun a => h558 G cap a
  exact h461 G cap w1 w0 w3 w2 v0

theorem h566 {s : Nat} (G : Grid 4 5 s) (cap : s≤16) :
    False := by
  have w0 : (G.x 2 + G.y 2 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h564 G cap a)
  have w1 : (G.x 1 + G.y 2 = G.x 3 + G.y 1) := Classical.byContradiction (fun a => h563 G cap a)
  exact h188 G cap w0 w1

theorem closed {s : Nat} (G : Grid 4 5 s) (cap : s≤16) : False := h566 G cap

end Green28R16.Case04x05K16

