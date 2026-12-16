import Words31

namespace Green28R31
set_option maxRecDepth 4096
set_option maxHeartbeats 4000000

def shape20 : Pattern := [[[0],[1]],[[2],[3]],[[3],[4]],[[4],[5]],[[1],[2,3],[6]],[[2],[4,5],[7]],[[0],[2,7],[5,6],[8]],[[1,5],[8]],[[3,5],[7]],[[2,4],[5,7],[6]]]

theorem exclude20 : Impossible shape20 := by
  intro w _ h
  simp only [shape20,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,_⟩:=h
  have absurdity : (17:ℝ)=0:=by
    linear_combination (-12-4*w 5)*e0 +
      (-5-20*w 2-6*w 2*w 5-16*w 5)*e1 +
      (5+8*w 2+22*w 2*w 5+6*w 2*w 5*w 5+w 5-2*w 5*w 5-12*w 5*w 5*w 5-4*w 5*w 5*w 5*w 5)*e2 +
      (-5+4*w 2-14*w 2*w 5-4*w 2*w 5*w 5+14*w 5-8*w 5*w 5-4*w 5*w 5*w 5)*e3 +
      (12+16*w 5+4*w 5*w 5)*e4 +
      (-15+20*w 2+6*w 2*w 5+10*w 5+16*w 5*w 5+4*w 5*w 5*w 5)*e5 +
      (12+4*w 5)*e6 +
      (-12-4*w 5)*e7 +
      (15-32*w 2-10*w 2*w 5+2*w 5+12*w 5*w 5+4*w 5*w 5*w 5)*e8 +
      (-12-28*w 5-8*w 5*w 5)*e9
  exact (by norm_num : (17:ℝ)≠0) absurdity

def shape22 : Pattern := [[[0],[1]],[[2],[3]],[[4],[5]],[[2],[5]],[[1],[2,3],[6]],[[0,7],[3],[8]],[[2,4],[7]],[[2,9],[8]],[[0,5],[9]],[[0],[2,5]],[[0,4],[2,7],[9]],[[0,9],[2,8],[6]]]

theorem exclude22 : Impossible shape22 := by
  intro w _ h
  simp only [shape22,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,_⟩:=h
  have absurdity : (26:ℝ)=0:=by
    linear_combination (25)*e0 +
      (-22+41*w 2)*e1 +
      (-50*w 0+32*w 0*w 0+33*w 0*w 2-48*w 0*w 2*w 2+50*w 2*w 2-11*w 2*w 2*w 2)*e2 +
      (100*w 0-39*w 0*w 0-59*w 0*w 2+29*w 2-11*w 2*w 2)*e3 +
      (-25)*e4 +
      (22-16*w 2)*e5 +
      (-22*w 0+48*w 0*w 2-50*w 2+11*w 2*w 2)*e6 +
      (-22-9*w 2)*e7 +
      (-50+7*w 0+33*w 2+9*w 2*w 2)*e8 +
      (-29-7*w 0+39*w 0*w 2-39*w 2+11*w 2*w 2)*e9 +
      (50-32*w 0-11*w 2)*e10 +
      (25)*e11
  exact (by norm_num : (26:ℝ)≠0) absurdity

end Green28R31
