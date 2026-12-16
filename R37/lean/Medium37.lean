import Words31

open Green28R31
namespace Green28R37
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000

def shape39 : Pattern := [[[0],[1]],[[0,2],[3]],[[0,1],[4]],[[0,3],[2,4]]]

theorem exclude39 : Impossible shape39 := by
  intro w hw h
  simp only [shape39,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(strict_factor (hw 1).1 (hw 2).2)
  apply pos.ne'
  linear_combination (-w 2+w 3)*e0 +
      (1-w 1)*e1 +
      (w 2)*e2 +
      (-1)*e3

def shape40 : Pattern := [[[0],[1]],[[2],[3]],[[3],[4]],[[0,2],[1,4],[5]],[[0,5],[4,6]]]

theorem exclude40 : Impossible shape40 := by
  intro w hw h
  simp only [shape40,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,_⟩:=h
  have pos:=(add_pos (strict_times (hw 1) (hw 5)).1 (strict_factor (hw 2).1 (hw 6).2))
  apply pos.ne'
  linear_combination (-w 4+w 5)*e0 +
      (1-w 0-w 6)*e1 +
      (-1+w 0+w 6)*e2 +
      (1)*e3 +
      (-1)*e4

def shape41 : Pattern := [[[0],[1]],[[0],[2]],[[3],[4]],[[0,1],[3],[5]],[[0,5],[1,3],[6]],[[0,4],[2,3],[6]]]

theorem exclude41 : Impossible shape41 := by
  intro w hw h
  simp only [shape41,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,e5,_⟩:=h
  have pos:=(strict_times (strict_times (hw 0) (hw 0)) (hw 1)).1
  apply pos.ne'
  linear_combination (w 3)*e0 +
      (-w 3)*e1 +
      (-w 0)*e2 +
      (w 0)*e3 +
      (-1)*e4 +
      (1)*e5

def shape42 : Pattern := [[[0],[1]],[[1],[2]],[[3],[4]],[[5,6],[7]],[[0,8],[4,7],[9]],[[2,8],[7,9]]]

theorem exclude42 : Impossible shape42 := by
  intro w hw h
  simp only [shape42,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,e5,_⟩:=h
  have pos:=(add_pos (strict_times (strict_times (hw 5) (hw 6)) (hw 9)).1 (strict_factor (hw 7).1 (hw 3).2))
  apply pos.ne'
  linear_combination (-w 8)*e0 +
      (w 8)*e1 +
      (-w 7)*e2 +
      (w 9)*e3 +
      (1)*e4 +
      (-1)*e5

def shape43 : Pattern := [[[0],[1]],[[2],[3]],[[3],[4]],[[0,5],[2],[4,6],[7]],[[0,1],[7]],[[4,8],[9]],[[0,3],[8]],[[0],[3,4]]]

theorem exclude43 : Impossible shape43 := by
  intro w hw h
  simp only [shape43,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,e5,e6,e7,_⟩:=h
  have pos:=(add_pos (strict_times (hw 0) (hw 5)).1 (add_pos (strict_times (hw 4) (hw 6)).1 (strict_factor (show (0:ℝ)<1 from zero_lt_one) (hw 9).2)))
  apply pos.ne'
  linear_combination (w 0)*e0 +
      (-1)*e1 +
      (1)*e2 +
      (1)*e3 +
      (-1)*e4 +
      (-1)*e5 +
      (w 4)*e6 +
      (-w 0)*e7

def shape44 : Pattern := [[[0],[1]],[[1],[2]],[[0],[3]],[[4],[5]],[[0,3],[5],[6]],[[0,7],[2,4],[6],[8]],[[0,1],[4]],[[0,2],[7]]]

theorem exclude44 : Impossible shape44 := by
  intro w hw h
  simp only [shape44,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,e5,e6,e7,_⟩:=h
  have pos:=(add_pos (strict_times (hw 0) (hw 0)).1 (hw 8).1)
  apply pos.ne'
  linear_combination (2-w 7)*e0 +
      (-1+w 0)*e1 +
      (w 0)*e2 +
      (1)*e3 +
      (-1)*e4 +
      (1)*e5 +
      (-1-w 2)*e6 +
      (-1+w 1)*e7

end Green28R37
