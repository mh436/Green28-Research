import Catalog31
import Simple37
import Medium37
import StageA37
import StageB37
import StageC37
import StageD37
import LargeA37
import LargeB37
import LargeC37

open Green28R31
namespace Green28R37

def extra : List Pattern :=
  [shape25,shape26,shape27,shape28,shape29,shape30,shape31,shape32,shape33,shape34,shape35,shape36,shape37,shape38,shape39,shape40,shape41,shape42,shape43,shape44,shape45,shape46,shape47,shape48,shape49,shape50,shape51,shape52,shape53,shape54,shape55,shape56,shape57]

theorem extra_closed {p : Pattern} (hp : p∈extra) : Impossible p := by
  simp only [extra,List.mem_cons,List.not_mem_nil,or_false] at hp
  rcases hp with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact exclude25
  · exact exclude26
  · exact exclude27
  · exact exclude28
  · exact exclude29
  · exact exclude30
  · exact exclude31
  · exact exclude32
  · exact exclude33
  · exact exclude34
  · exact exclude35
  · exact exclude36
  · exact exclude37
  · exact exclude38
  · exact exclude39
  · exact exclude40
  · exact exclude41
  · exact exclude42
  · exact exclude43
  · exact exclude44
  · exact exclude45
  · exact exclude46
  · exact exclude47
  · exact exclude48
  · exact exclude49
  · exact exclude50
  · exact exclude51
  · exact exclude52
  · exact exclude53
  · exact exclude54
  · exact exclude55
  · exact exclude56
  · exact exclude57

end Green28R37
