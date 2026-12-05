import InteriorScalar00
import InteriorScalar01
import InteriorScalar02
import InteriorScalar10
import InteriorScalar11
import InteriorScalar12
import InteriorScalar20
import InteriorScalar21
import InteriorScalar22

namespace Green28R17

def PairChoice (u w a b : ℝ) : Prop := u*w+a=1 ∨ u*w+b=1 ∨ u*w+a+b=1

theorem three_interiors {u a b c : ℝ} (lo : 0<u) (hi : u<1)
    (i : PairChoice u a b c) (j : PairChoice u b a c) (k : PairChoice u c a b)
    (e : Sub3 (1-u*(1-u)) a b c) (mark : u=1/2 ∨ a=u) : False := by
  rcases i with i|i|i <;> rcases j with j|j|j <;> rcases k with k|k|k
  · exact Interior.case000 lo hi i j k e mark
  · exact Interior.case001 lo hi i j k e mark
  · exact Interior.case002 lo hi i j k e mark
  · exact Interior.case010 lo hi i j k e mark
  · exact Interior.case011 lo hi i j k e mark
  · exact Interior.case012 lo hi i j k e mark
  · exact Interior.case020 lo hi i j k e mark
  · exact Interior.case021 lo hi i j k e mark
  · exact Interior.case022 lo hi i j k e mark
  · exact Interior.case100 lo hi i j k e mark
  · exact Interior.case101 lo hi i j k e mark
  · exact Interior.case102 lo hi i j k e mark
  · exact Interior.case110 lo hi i j k e mark
  · exact Interior.case111 lo hi i j k e mark
  · exact Interior.case112 lo hi i j k e mark
  · exact Interior.case120 lo hi i j k e mark
  · exact Interior.case121 lo hi i j k e mark
  · exact Interior.case122 lo hi i j k e mark
  · exact Interior.case200 lo hi i j k e mark
  · exact Interior.case201 lo hi i j k e mark
  · exact Interior.case202 lo hi i j k e mark
  · exact Interior.case210 lo hi i j k e mark
  · exact Interior.case211 lo hi i j k e mark
  · exact Interior.case212 lo hi i j k e mark
  · exact Interior.case220 lo hi i j k e mark
  · exact Interior.case221 lo hi i j k e mark
  · exact Interior.case222 lo hi i j k e mark

end Green28R17
