import Words31

namespace Green28R31
set_option maxRecDepth 4096
set_option maxHeartbeats 4000000

def shape17 : Pattern := [[[0],[1]],[[1],[2]],[[2],[3]],[[4],[5]],[[0],[5]],[[0,4],[3],[6]],[[0,5],[6]]]

theorem exclude17 : Impossible shape17 := by
  intro w hw h
  simp only [shape17,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,e5,e6,_⟩:=h
  have pos:=(add_pos (strict_factor (hw 0).1 (hw 1).2) (strict_factor (hw 1).1 (hw 0).2))
  apply pos.ne'
  linear_combination (-2*w 0)*e0 +
      (1)*e1 +
      (-1)*e2 +
      (-w 0)*e3 +
      (2*w 0)*e4 +
      (1)*e5 +
      (-1)*e6

def shape18 : Pattern := [[[0],[1]],[[2],[3]],[[4],[5]],[[2],[5]],[[1],[2,3],[4]],[[0,6],[3]],[[0,7],[2,8],[6]],[[0,8],[2,6]]]

theorem exclude18 : Impossible shape18 := by
  intro w hw h
  simp only [shape18,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,e5,e6,e7,_⟩:=h
  have pos:=(add_pos (strict_times (strict_times (hw 0) (hw 2)) (hw 7)).1 (strict_factor (strict_times (strict_times (hw 2) (hw 2)) (hw 6)).1 (hw 6).2))
  apply pos.ne'
  linear_combination (w 6)*e0 +
      (1+w 2*w 6-w 2*w 8)*e1 +
      (w 6)*e2 +
      (-w 6)*e3 +
      (-w 6)*e4 +
      (-1+w 2*w 8)*e5 +
      (w 2)*e6 +
      (-w 2*w 6)*e7

def shape19 : Pattern := [[[0],[1]],[[2],[3]],[[0],[4]],[[3],[5]],[[1],[4],[5]],[[2,5],[6]],[[0],[5,6]],[[3,5],[6]],[[0,2],[1,5],[7]],[[0,3],[4,5],[7]]]

theorem exclude19 : Impossible shape19 := by
  intro w hw h
  simp only [shape19,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,_⟩:=h
  have pos:=(strict_times (hw 3) (hw 5)).1
  apply pos.ne'
  linear_combination (-2+4*w 5)*e0 +
      (-1+2*w 0+w 6)*e1 +
      (-2)*e2 +
      (2-4*w 0+2*w 5-2*w 6)*e3 +
      (2-2*w 5)*e4 +
      (w 3)*e5 +
      (2)*e6 +
      (-1-w 2)*e7 +
      (-2)*e8 +
      (2)*e9

def shape21 : Pattern := [[[0],[1]],[[2],[3]],[[0],[4]],[[5],[6]],[[0,4],[3],[6]],[[2],[5,6],[7]],[[0,1],[5]],[[1,5],[4]],[[0,3],[1,2],[8]],[[0,8],[3,5],[7]],[[0,7],[2,4],[5,8]]]

theorem exclude21 : Impossible shape21 := by
  intro w hw h
  simp only [shape21,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,_⟩:=h
  have pos:=(hw 6).1
  apply pos.ne'
  linear_combination (-1-w 2+w 7)*e0 +
      (-1)*e1 +
      (w 2-w 3)*e2 +
      (-w 5)*e3 +
      (1)*e4 +
      (1)*e5 +
      (w 5+w 8)*e6 +
      (-w 0+w 3)*e7 +
      (1)*e8 +
      (-w 1)*e9 +
      (-1)*e10

end Green28R31
