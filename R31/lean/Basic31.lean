import Words31

namespace Green28R31
set_option maxRecDepth 4096
set_option maxHeartbeats 4000000

def shape00 : Pattern := [[[0],[1]],[[0,2],[1,3]]]

theorem exclude00 : Impossible shape00 := sample

def shape01 : Pattern := [[[0,1],[2],[3]],[[0,2],[3]]]

theorem exclude01 : Impossible shape01 := by
  intro w hw h
  simp only [shape01,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,_⟩:=h
  have pos:=(add_pos (strict_times (hw 0) (hw 1)).1 (strict_factor (hw 2).1 (hw 0).2))
  apply pos.ne'
  linear_combination (1)*e0 +
      (-1)*e1

def shape02 : Pattern := [[[0],[1]],[[0,2],[1]]]

theorem exclude02 : Impossible shape02 := by
  intro w hw h
  simp only [shape02,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,_⟩:=h
  have pos:=(strict_factor (hw 0).1 (hw 2).2)
  apply pos.ne'
  linear_combination (1)*e0 +
      (-1)*e1

def shape03 : Pattern := [[[0],[1]],[[0],[1],[2,3]]]

theorem exclude03 : Impossible shape03 := by
  intro w hw h
  simp only [shape03,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,_⟩:=h
  have pos:=(strict_times (hw 2) (hw 3)).1
  apply pos.ne'
  linear_combination (-1)*e0 +
      (1)*e1

def shape04 : Pattern := [[[0],[1]],[[0],[1],[2,3],[4]]]

theorem exclude04 : Impossible shape04 := by
  intro w hw h
  simp only [shape04,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,_⟩:=h
  have pos:=(add_pos (strict_times (hw 2) (hw 3)).1 (hw 4).1)
  apply pos.ne'
  linear_combination (-1)*e0 +
      (1)*e1

def shape05 : Pattern := [[[0],[1]],[[2],[3]],[[1],[2,3]],[[0,4],[3]]]

theorem exclude05 : Impossible shape05 := by
  intro w hw h
  simp only [shape05,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_factor (hw 0).1 (hw 4).2) (strict_factor (hw 2).1 (hw 3).2))
  apply pos.ne'
  linear_combination (1)*e0 +
      (1)*e1 +
      (-1)*e2 +
      (-1)*e3

def shape06 : Pattern := [[[0],[1]],[[0,2],[3],[4]],[[0,1],[3]],[[0,5],[4]]]

theorem exclude06 : Impossible shape06 := by
  intro w hw h
  simp only [shape06,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_factor (hw 0).1 (hw 5).2) (add_pos (strict_factor (hw 1).1 (hw 0).2) (strict_times (hw 0) (hw 2)).1))
  apply pos.ne'
  linear_combination (1)*e0 +
      (1)*e1 +
      (-1)*e2 +
      (-1)*e3

def shape07 : Pattern := [[[0],[1]],[[0,2],[3],[4]],[[1],[3,5]],[[0,6],[3,4]]]

theorem exclude07 : Impossible shape07 := by
  intro w hw h
  simp only [shape07,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_factor (hw 0).1 (hw 6).2) (add_pos (strict_times (hw 0) (hw 2)).1 (add_pos (strict_factor (hw 3).1 (hw 5).2) (strict_factor (hw 4).1 (hw 3).2))))
  apply pos.ne'
  linear_combination (1)*e0 +
      (1)*e1 +
      (-1)*e2 +
      (-1)*e3

def shape08 : Pattern := [[[0],[1]],[[2],[3]],[[1],[2,3]],[[0,4],[2,5]]]

theorem exclude08 : Impossible shape08 := by
  intro w hw h
  simp only [shape08,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_factor (hw 0).1 (hw 4).2) (add_pos (strict_factor (hw 2).1 (hw 5).2) (strict_factor (hw 3).1 (hw 2).2)))
  apply pos.ne'
  linear_combination (1)*e0 +
      (1)*e1 +
      (-1)*e2 +
      (-1)*e3

def shape09 : Pattern := [[[0],[1,2],[3]],[[1,4],[3]],[[0,5],[1,6],[7]],[[0,6],[1,7]]]

theorem exclude09 : Impossible shape09 := by
  intro w hw h
  simp only [shape09,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_times (hw 0) (hw 5)).1 (add_pos (strict_factor (strict_times (hw 1) (hw 6)).1 (hw 4).2) (add_pos (strict_factor (hw 7).1 (hw 1).2) (strict_times (strict_times (hw 1) (hw 2)) (hw 6)).1)))
  apply pos.ne'
  linear_combination (w 6)*e0 +
      (-w 6)*e1 +
      (1)*e2 +
      (-1)*e3

def shape10 : Pattern := [[[0],[1]],[[2],[3,4],[5]],[[0,6],[2]],[[1,3],[5]]]

theorem exclude10 : Impossible shape10 := by
  intro w hw h
  simp only [shape10,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_factor (hw 0).1 (hw 6).2) (add_pos (strict_factor (hw 1).1 (hw 3).2) (strict_times (hw 3) (hw 4)).1))
  apply pos.ne'
  linear_combination (1)*e0 +
      (1)*e1 +
      (-1)*e2 +
      (-1)*e3

def shape11 : Pattern := [[[0],[1]],[[2],[3]],[[0],[3]],[[0,1],[2]]]

theorem exclude11 : Impossible shape11 := by
  intro w hw h
  simp only [shape11,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(strict_factor (hw 1).1 (hw 0).2)
  apply pos.ne'
  linear_combination (1)*e0 +
      (1)*e1 +
      (-1)*e2 +
      (-1)*e3

def shape12 : Pattern := [[[0],[1]],[[0,2],[3,4],[5],[6]],[[0,1],[5]],[[0,7],[6]]]

theorem exclude12 : Impossible shape12 := by
  intro w hw h
  simp only [shape12,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_factor (hw 0).1 (hw 7).2) (add_pos (strict_factor (hw 1).1 (hw 0).2) (add_pos (strict_times (hw 0) (hw 2)).1 (strict_times (hw 3) (hw 4)).1)))
  apply pos.ne'
  linear_combination (1)*e0 +
      (1)*e1 +
      (-1)*e2 +
      (-1)*e3

def shape13 : Pattern := [[[0],[1]],[[1],[2]],[[2],[3]],[[0,4],[3]]]

theorem exclude13 : Impossible shape13 := by
  intro w hw h
  simp only [shape13,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(strict_factor (hw 0).1 (hw 4).2)
  apply pos.ne'
  linear_combination (1)*e0 +
      (-1)*e1 +
      (1)*e2 +
      (-1)*e3

def shape14 : Pattern := [[[0],[1]],[[1],[2]],[[0,1],[2],[3],[4]],[[0,5],[3,6]]]

theorem exclude14 : Impossible shape14 := by
  intro w hw h
  simp only [shape14,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_factor (hw 0).1 (hw 5).2) (add_pos (strict_times (hw 0) (hw 1)).1 (add_pos (strict_factor (hw 3).1 (hw 6).2) (hw 4).1)))
  apply pos.ne'
  linear_combination (1)*e0 +
      (-1)*e1 +
      (1)*e2 +
      (-1)*e3

def shape15 : Pattern := [[[0],[1]],[[1],[2]],[[2],[3],[4]],[[0,5],[4]]]

theorem exclude15 : Impossible shape15 := by
  intro w hw h
  simp only [shape15,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_factor (hw 0).1 (hw 5).2) (hw 3).1)
  apply pos.ne'
  linear_combination (1)*e0 +
      (-1)*e1 +
      (1)*e2 +
      (-1)*e3

def shape16 : Pattern := [[[0],[1]],[[2],[3]],[[0],[3]],[[1],[2],[4,5]]]

theorem exclude16 : Impossible shape16 := by
  intro w hw h
  simp only [shape16,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(strict_times (hw 4) (hw 5)).1
  apply pos.ne'
  linear_combination (-1)*e0 +
      (-1)*e1 +
      (1)*e2 +
      (1)*e3

end Green28R31
