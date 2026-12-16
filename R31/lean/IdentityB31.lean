import Words31

namespace Green28R31
set_option maxRecDepth 4096
set_option maxHeartbeats 4000000

def shape23 : Pattern := [[[0],[1]],[[2],[3]],[[1],[4]],[[4],[5]],[[0,1],[6],[7]],[[0,7],[1,6],[5],[8]],[[0,4],[7]],[[0],[2,3]],[[4,6],[8]],[[2,9],[6]],[[0,3],[1,2],[9]],[[0,9],[2,7],[3,6]],[[2,8],[3,5],[6,9]]]

theorem exclude23 : Impossible shape23 := by
  intro w _ h
  simp only [shape23,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,_⟩:=h
  have absurdity : (12:ℝ)=0:=by
    linear_combination (12+90*w 0+206*w 0*w 0-206*w 0*w 0*w 2+30*w 0*w 2-80*w 0*w 2*w 2-50*w 2-4*w 2*w 2+204*w 2*w 6-280*w 6)*e0 +
      (102*w 0*w 0+206*w 0*w 0*w 0+80*w 0*w 0*w 2+17*w 0*w 2-358*w 0*w 6-30*w 2-67*w 2*w 6+152*w 5-102*w 6)*e1 +
      (-12-45*w 0-33*w 0*w 0+258*w 0*w 0*w 2+87*w 0*w 2+93*w 0*w 2*w 2+50*w 2-254*w 2*w 6+140*w 6)*e2 +
      (12-50*w 2)*e3 +
      (-45-173*w 0+154*w 0*w 2-15*w 2+67*w 2*w 2)*e4 +
      (140-102*w 2)*e5 +
      (45+33*w 0-258*w 0*w 2-87*w 2-93*w 2*w 2)*e6 +
      (30-21*w 0+41*w 6)*e7 +
      (-140+254*w 2)*e8 +
      (-4+54*w 0)*e9 +
      (-102*w 0-206*w 0*w 0-80*w 0*w 2+4*w 2+152*w 6)*e10 +
      (102+206*w 0+26*w 2)*e11 +
      (-152)*e12
  exact (by norm_num : (12:ℝ)≠0) absurdity

end Green28R31
