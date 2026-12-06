import ScalarRows

namespace Green28R18
def finalParams : List Params := [⟨1,3,-1,1,1,-3⟩,⟨1,2,-1,1,1,-2⟩,⟨1,1,-1,1,-3,5⟩,⟨1,1,-1,1,-1,2⟩,⟨1,1,-1,5,-1,3⟩,⟨1,1,-1,11,3,-1⟩,⟨1,1,-1,5,2,-1⟩,⟨1,1,-1,5,3,-4⟩,⟨1,1,-1,1,2,-3⟩]
def Candidate (u w : ℝ) : Prop := ∃ p∈finalParams, Realizes p u w
end Green28R18
