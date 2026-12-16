import Words31

open Green28R31
namespace Green28R37
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000

def shape25 : Pattern := [[[0,1],[2,3],[4],[5]],[[0,5],[2,4]]]

theorem exclude25 : Impossible shape25 := by
  intro w hw h
  simp only [shape25,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,_⟩:=h
  have pos:=(add_pos (strict_times (hw 0) (hw 1)).1 (add_pos (strict_times (hw 2) (hw 3)).1 (add_pos (strict_factor (hw 4).1 (hw 2).2) (strict_factor (hw 5).1 (hw 0).2))))
  apply pos.ne'
  linear_combination (1)*e0 +
      (-1)*e1

def shape26 : Pattern := [[[0],[1],[2]],[[0,3],[1,4]]]

theorem exclude26 : Impossible shape26 := by
  intro w hw h
  simp only [shape26,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,_⟩:=h
  have pos:=(add_pos (strict_factor (hw 0).1 (hw 3).2) (add_pos (strict_factor (hw 1).1 (hw 4).2) (hw 2).1))
  apply pos.ne'
  linear_combination (1)*e0 +
      (-1)*e1

def shape27 : Pattern := [[[0],[1]],[[0],[2]],[[1],[3,4],[5]],[[2,3],[5]]]

theorem exclude27 : Impossible shape27 := by
  intro w hw h
  simp only [shape27,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_times (hw 3) (hw 4)).1 (strict_factor (hw 2).1 (hw 3).2))
  apply pos.ne'
  linear_combination (-1)*e0 +
      (1)*e1 +
      (1)*e2 +
      (-1)*e3

def shape28 : Pattern := [[[0,1],[2],[3]],[[0,4],[2,5],[6],[7]],[[0,6],[3]],[[0,7],[2,4]]]

theorem exclude28 : Impossible shape28 := by
  intro w hw h
  simp only [shape28,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_times (hw 0) (hw 1)).1 (add_pos (strict_factor (hw 2).1 (hw 4).2) (add_pos (strict_times (hw 0) (hw 4)).1 (add_pos (strict_times (hw 2) (hw 5)).1 (add_pos (strict_factor (hw 6).1 (hw 0).2) (strict_factor (hw 7).1 (hw 0).2))))))
  apply pos.ne'
  linear_combination (1)*e0 +
      (1)*e1 +
      (-1)*e2 +
      (-1)*e3

def shape29 : Pattern := [[[0],[1]],[[0,2],[3,4],[5],[6]],[[1],[3,6]],[[0,7],[3,5]]]

theorem exclude29 : Impossible shape29 := by
  intro w hw h
  simp only [shape29,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_times (hw 0) (hw 2)).1 (add_pos (strict_times (hw 3) (hw 4)).1 (add_pos (strict_factor (hw 5).1 (hw 3).2) (add_pos (strict_factor (hw 6).1 (hw 3).2) (strict_factor (hw 0).1 (hw 7).2)))))
  apply pos.ne'
  linear_combination (1)*e0 +
      (1)*e1 +
      (-1)*e2 +
      (-1)*e3

def shape30 : Pattern := [[[0],[1]],[[0],[2]],[[2],[3,4],[5]],[[0,1],[5]]]

theorem exclude30 : Impossible shape30 := by
  intro w hw h
  simp only [shape30,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_factor (hw 1).1 (hw 0).2) (strict_times (hw 3) (hw 4)).1)
  apply pos.ne'
  linear_combination (1)*e0 +
      (-1)*e1 +
      (1)*e2 +
      (-1)*e3

def shape31 : Pattern := [[[0,1],[2],[3]],[[0,4],[2,5],[6],[7]],[[0,6],[2,3]],[[0,7],[2,4]]]

theorem exclude31 : Impossible shape31 := by
  intro w hw h
  simp only [shape31,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_times (hw 0) (hw 1)).1 (add_pos (strict_factor (hw 2).1 (hw 4).2) (add_pos (strict_factor (hw 3).1 (hw 2).2) (add_pos (strict_times (hw 0) (hw 4)).1 (add_pos (strict_times (hw 2) (hw 5)).1 (add_pos (strict_factor (hw 6).1 (hw 0).2) (strict_factor (hw 7).1 (hw 0).2)))))))
  apply pos.ne'
  linear_combination (1)*e0 +
      (1)*e1 +
      (-1)*e2 +
      (-1)*e3

def shape32 : Pattern := [[[0],[1]],[[1],[2]],[[2],[3],[4]],[[0,5],[3,6]]]

theorem exclude32 : Impossible shape32 := by
  intro w hw h
  simp only [shape32,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_factor (hw 0).1 (hw 5).2) (add_pos (strict_factor (hw 3).1 (hw 6).2) (hw 4).1))
  apply pos.ne'
  linear_combination (1)*e0 +
      (-1)*e1 +
      (1)*e2 +
      (-1)*e3

def shape33 : Pattern := [[[0],[1]],[[2],[3,4],[5]],[[0,1],[2]],[[0,6],[5]]]

theorem exclude33 : Impossible shape33 := by
  intro w hw h
  simp only [shape33,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_factor (hw 0).1 (hw 6).2) (add_pos (strict_factor (hw 1).1 (hw 0).2) (strict_times (hw 3) (hw 4)).1))
  apply pos.ne'
  linear_combination (1)*e0 +
      (1)*e1 +
      (-1)*e2 +
      (-1)*e3

def shape34 : Pattern := [[[0],[1]],[[2],[3]],[[1],[2,3]],[[0],[2,4]]]

theorem exclude34 : Impossible shape34 := by
  intro w hw h
  simp only [shape34,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_factor (hw 2).1 (hw 4).2) (strict_factor (hw 3).1 (hw 2).2))
  apply pos.ne'
  linear_combination (1)*e0 +
      (1)*e1 +
      (-1)*e2 +
      (-1)*e3

def shape35 : Pattern := [[[0],[1]],[[1,3],[2],[4]],[[0,5],[2,6]],[[1,5],[2,4]]]

theorem exclude35 : Impossible shape35 := by
  intro w hw h
  simp only [shape35,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_factor (hw 0).1 (hw 5).2) (add_pos (strict_factor (hw 1).1 (hw 5).2) (add_pos (strict_times (hw 1) (hw 3)).1 (add_pos (strict_factor (hw 2).1 (hw 6).2) (strict_factor (hw 4).1 (hw 2).2)))))
  apply pos.ne'
  linear_combination (1)*e0 +
      (1)*e1 +
      (-1)*e2 +
      (-1)*e3

def shape36 : Pattern := [[[0,1],[2],[3]],[[0],[4,5],[6,7],[8]],[[0,9],[2,3]],[[0,8],[3,4]]]

theorem exclude36 : Impossible shape36 := by
  intro w hw h
  simp only [shape36,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_times (hw 0) (hw 1)).1 (add_pos (strict_factor (hw 2).1 (hw 3).2) (add_pos (strict_factor (hw 3).1 (hw 4).2) (add_pos (strict_factor (hw 0).1 (hw 9).2) (add_pos (strict_times (hw 4) (hw 5)).1 (add_pos (strict_times (hw 6) (hw 7)).1 (strict_factor (hw 8).1 (hw 0).2)))))))
  apply pos.ne'
  linear_combination (1)*e0 +
      (1)*e1 +
      (-1)*e2 +
      (-1)*e3

def shape37 : Pattern := [[[0],[1]],[[0,2],[3],[4]],[[0,5],[4]],[[1],[3,6]]]

theorem exclude37 : Impossible shape37 := by
  intro w hw h
  simp only [shape37,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_times (hw 0) (hw 2)).1 (add_pos (strict_factor (hw 3).1 (hw 6).2) (strict_factor (hw 0).1 (hw 5).2)))
  apply pos.ne'
  linear_combination (1)*e0 +
      (1)*e1 +
      (-1)*e2 +
      (-1)*e3

def shape38 : Pattern := [[[0,1],[2,3],[4],[5]],[[0,5],[1,2],[6],[7]],[[0,6],[2,4]],[[0,7],[2,5]]]

theorem exclude38 : Impossible shape38 := by
  intro w hw h
  simp only [shape38,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,_⟩:=h
  have pos:=(add_pos (strict_times (hw 0) (hw 1)).1 (add_pos (strict_times (hw 2) (hw 3)).1 (add_pos (strict_factor (hw 4).1 (hw 2).2) (add_pos (strict_factor (hw 5).1 (hw 2).2) (add_pos (strict_times (hw 0) (hw 5)).1 (add_pos (strict_times (hw 1) (hw 2)).1 (add_pos (strict_factor (hw 6).1 (hw 0).2) (strict_factor (hw 7).1 (hw 0).2))))))))
  apply pos.ne'
  linear_combination (1)*e0 +
      (1)*e1 +
      (-1)*e2 +
      (-1)*e3

end Green28R37
