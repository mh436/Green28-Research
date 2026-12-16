import Basic31
import Weighted31
import IdentityA31
import IdentityB31
import IdentityC31

namespace Green28R31

def catalog : List Pattern :=
  [shape00,shape01,shape02,shape03,shape04,shape05,shape06,shape07,shape08,shape09,shape10,shape11,shape12,shape13,shape14,shape15,shape16,shape17,shape18,shape19,shape20,shape21,shape22,shape23,shape24]

theorem catalog_closed {p : Pattern} (hp : p∈catalog) : Impossible p := by
  simp only [catalog,List.mem_cons,List.not_mem_nil,or_false] at hp
  rcases hp with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact exclude00
  · exact exclude01
  · exact exclude02
  · exact exclude03
  · exact exclude04
  · exact exclude05
  · exact exclude06
  · exact exclude07
  · exact exclude08
  · exact exclude09
  · exact exclude10
  · exact exclude11
  · exact exclude12
  · exact exclude13
  · exact exclude14
  · exact exclude15
  · exact exclude16
  · exact exclude17
  · exact exclude18
  · exact exclude19
  · exact exclude20
  · exact exclude21
  · exact exclude22
  · exact exclude23
  · exact exclude24

end Green28R31
