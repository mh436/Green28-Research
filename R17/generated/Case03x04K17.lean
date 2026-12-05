import Case03x04K17Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x04K17

grid_rup 3 4 17 "75 -6 -11;1 1 0;0 13 3 1 2\n76 -12;1 1 0;7 4 0;0 15 2 3 1\n85 -18;1 1 0;7 4 0;0 27 2 3 1\n86 -19;1 1 0;7 4 0;0 29 2 3 1\n87 -20;3 2 0;4 3 0;0 32 2 3 1\n96 11;-2 5 0;-12 76 0;-20 87 0;0 53 2 1 3 4\n97 -6;11 96 0;0 75 1 2\n102 25;-6 97 0;-19 86 0;0 64 2 3 1\n103;-18 85 0;25 102 0;11 96 0;0 71 1 2 3"

theorem closed {s : Nat} (G : Grid 3 4 s) (cap : s≤17) : False := h103 G cap

end Green28R16.Case03x04K17

