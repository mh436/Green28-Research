import Words31

open Green28R31
namespace Green28R37
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000

def shape48 : Pattern := [[[0],[1]],[[2],[3]],[[4],[5]],[[2],[5]],[[6],[7]],[[0,1],[8],[9]],[[0,3],[1,2],[6],[10]],[[0],[4,5]],[[4,7],[8]],[[0,5],[1,4],[7]],[[1],[2,5],[3,4]],[[0,7],[3],[4,9],[5,8]],[[2,7],[4,10],[5,6],[9]],[[0,10],[1,6],[2,9],[3,8]]]

theorem exclude48 : Impossible shape48 := by
  intro w _ h
  simp only [shape48,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,e13,_⟩:=h
  have absurdity : (1:ℝ)=0:=by
    linear_combination (-221+240*w 0+162*w 0*w 2-162*w 0*w 4-360*w 2*w 4+189*w 4-90*w 4*w 4-27*w 6)*e0 +
      (81+81*w 0*w 0+240*w 0*w 4-221*w 4+72*w 4*w 4+54*w 4*w 6-81*w 8)*e1 +
      (149+39*w 0+162*w 0*w 0+60*w 0*w 2+90*w 0*w 4-221*w 2-72*w 2*w 4+54*w 2*w 6-18*w 4-144*w 6-81*w 8)*e2 +
      (-149+78*w 0-243*w 0*w 0+60*w 0*w 4+10*w 4-108*w 4*w 6+234*w 6+162*w 8)*e3 +
      (117-180*w 2)*e4 +
      (90-81*w 2+81*w 4)*e5 +
      (-81*w 0+90*w 4)*e6 +
      (8-240*w 0+144*w 2+108*w 6)*e7 +
      (-90)*e8 +
      (-117+81*w 0+270*w 2+90*w 4)*e9 +
      (221-330*w 0-72*w 4-54*w 6)*e10 +
      (-81)*e11 +
      (-90)*e12 +
      (81)*e13
  exact (by norm_num : (1:ℝ)≠0) absurdity

def shape49 : Pattern := [[[0],[1]],[[2],[3]],[[4],[5]],[[6],[7]],[[4],[7]],[[4,6],[8],[9]],[[0,1],[8]],[[0,8],[10]],[[0,3],[1,2],[6]],[[1],[2,5],[3,4]],[[0,6],[2,8],[11]],[[2,6],[4,8],[12]],[[0,9],[2,12],[4,11],[10]],[[0,5],[1,4],[2,3]],[[0,12],[2,11],[4,10]]]

theorem exclude49 : Impossible shape49 := by
  intro w hw h
  simp only [shape49,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,e13,e14,_⟩:=h
  have pos:=(strict_times (hw 0) (hw 1)).1
  apply pos.ne'
  linear_combination (-w 9+w 12)*e0 +
      (w 11-w 12)*e1 +
      (w 10-w 11)*e2 +
      (-w 6)*e3 +
      (w 6)*e4 +
      (-1+w 1)*e5 +
      (1)*e6 +
      (-w 5)*e7 +
      (w 6)*e8 +
      (-w 8)*e9 +
      (-w 3+w 5)*e10 +
      (-w 1+w 3)*e11 +
      (1)*e12 +
      (-w 6+w 8)*e13 +
      (-1)*e14

def shape50 : Pattern := [[[0],[1]],[[1],[2]],[[0],[3]],[[4],[5]],[[2],[6]],[[0,1],[4],[7]],[[0,3],[5],[6]],[[2,6],[8],[9]],[[0,7],[1,4],[8],[10]],[[0,2],[3,6],[7]],[[2,4],[5,6],[10]],[[2,8],[6,9],[11]],[[0,10],[1,8],[4,7],[11]],[[0,5],[1,6],[3,4],[9]],[[0,9],[3,8],[4,5],[6,7]]]

theorem exclude50 : Impossible shape50 := by
  intro w _ h
  simp only [shape50,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,e13,e14,_⟩:=h
  have absurdity : (234:ℝ)=0:=by
    linear_combination (450+5*w 0+31*w 4-421*w 6-1425*w 8)*e0 +
      (-450+105*w 0-296*w 0*w 0+570*w 0*w 4-665*w 0*w 6+233*w 4+514*w 6-285*w 6*w 6+855*w 8)*e1 +
      (84*w 0-57*w 0*w 4-328*w 0*w 6+93*w 4-285*w 4*w 6-110*w 6+38*w 6*w 6+684*w 8)*e2 +
      (84+93*w 0+57*w 0*w 0+285*w 0*w 6+570*w 4-624*w 6)*e3 +
      (450-215*w 0+328*w 0*w 0-38*w 0*w 6-497*w 4-607*w 6-285*w 8)*e4 +
      (-110+296*w 0-570*w 4+722*w 6)*e5 +
      (-84+114*w 4+360*w 6)*e6 +
      (93+741*w 0+285*w 6)*e7 +
      (-264)*e8 +
      (110-32*w 0-38*w 6)*e9 +
      (264-570*w 0)*e10 +
      (-570)*e11 +
      (570)*e12 +
      (-93-57*w 0+285*w 6)*e13 +
      (-684)*e14
  exact (by norm_num : (234:ℝ)≠0) absurdity

end Green28R37
