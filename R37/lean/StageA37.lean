import Words31

open Green28R31
namespace Green28R37
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000

def shape45 : Pattern := [[[0],[1]],[[1],[2]],[[3],[4]],[[0],[4]],[[5],[6]],[[0,4],[6],[7]],[[0,3],[7]],[[5,6],[8]],[[0,7],[3,5],[9]],[[0,9],[5,7],[8]],[[0,8],[2],[5,9]],[[0,6],[4,5],[9]]]

theorem exclude45 : Impossible shape45 := by
  intro w _ h
  simp only [shape45,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,_⟩:=h
  have absurdity : (24:ℝ)=0:=by
    linear_combination (11)*e0 +
      (-11)*e1 +
      (35*w 0-68*w 0*w 0+7*w 0*w 0*w 0+141*w 0*w 0*w 5-33*w 0*w 5+27*w 5+24*w 5*w 5)*e2 +
      (-70*w 0+109*w 0*w 0-102*w 0*w 0*w 5+34*w 0*w 5-54*w 5-37*w 5*w 5)*e3 +
      (-35+14*w 0+5*w 0*w 0+102*w 0*w 0*w 0+37*w 0*w 5-13*w 5)*e4 +
      (35-41*w 0-7*w 0*w 0+63*w 0*w 5-3*w 5)*e5 +
      (-35+68*w 0-7*w 0*w 0-141*w 0*w 5+19*w 5)*e6 +
      (16-113*w 0)*e7 +
      (-27+14*w 0-24*w 5)*e8 +
      (-16+102*w 0)*e9 +
      (11)*e10 +
      (27+2*w 0-102*w 0*w 0+13*w 5)*e11
  exact (by norm_num : (24:ℝ)≠0) absurdity

def shape46 : Pattern := [[[0],[1]],[[2],[3]],[[3],[4]],[[2],[5]],[[0,1],[6],[7]],[[1],[3,4],[5]],[[2,5],[8],[9]],[[2,9],[5,8],[6],[10]],[[1,4],[8]],[[1,8],[4,7],[10]],[[0,3],[1,2],[9]],[[0],[2,3],[4,5]],[[0,5],[3,8],[4,9],[7]]]

theorem exclude46 : Impossible shape46 := by
  intro w _ h
  simp only [shape46,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,_⟩:=h
  have absurdity : (54:ℝ)=0:=by
    linear_combination (88-6*w 0+112*w 2+18*w 8)*e0 +
      (-69+59*w 0-24*w 0*w 4-3*w 2+162*w 2*w 2+153*w 4-104*w 4*w 4-36*w 4*w 8-36*w 8)*e1 +
      (69+9*w 0+84*w 0*w 2+41*w 2-117*w 2*w 2-54*w 2*w 2*w 4+101*w 2*w 4+18*w 2*w 8-65*w 4+18*w 4*w 8+18*w 8)*e2 +
      (88-42*w 0-24*w 0*w 4-24*w 2-162*w 2*w 2+63*w 2*w 4+54*w 2*w 4*w 4-66*w 4+57*w 4*w 4+18*w 4*w 8-18*w 8)*e3 +
      (-18)*e4 +
      (-88+24*w 0-44*w 2+90*w 2*w 2+104*w 4)*e5 +
      (68+72*w 2-18*w 4-18*w 4*w 4)*e6 +
      (18)*e7 +
      (-104)*e8 +
      (-18)*e9 +
      (-68-90*w 2)*e10 +
      (-38+6*w 0-45*w 2-36*w 2*w 4-57*w 4-18*w 8)*e11 +
      (18+18*w 4)*e12
  exact (by norm_num : (54:ℝ)≠0) absurdity

def shape47 : Pattern := [[[0],[1]],[[2],[3]],[[3],[4]],[[2],[5]],[[0,1],[6],[7]],[[1,4],[8],[9]],[[1],[3,4],[5]],[[5,8],[6],[10]],[[0],[2,3],[4,5],[9]],[[2,5],[8]],[[0,9],[1,8],[4,7],[10]],[[0,5],[2,9],[3,8],[7]],[[0,3],[1,2],[4,9]]]

theorem exclude47 : Impossible shape47 := by
  intro w _ h
  simp only [shape47,holds,rowValue,List.map_cons,List.map_nil,List.sum_cons,List.prod_cons,
    List.prod_nil,List.sum_nil,mul_one,add_zero] at h
  obtain ⟨e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,_⟩:=h
  have absurdity : (309:ℝ)=0:=by
    linear_combination (233-103*w 0-209*w 2+210*w 8)*e0 +
      (-519+1200*w 0-210*w 0*w 2+62*w 0*w 4+1164*w 2-1544*w 2*w 4+479*w 4+219*w 4*w 4-336*w 8)*e1 +
      (519-739*w 0+177*w 0*w 2-134*w 0*w 4-1079*w 2+505*w 2*w 2-37*w 2*w 2*w 4+413*w 2*w 4+134*w 2*w 4*w 4-246*w 4-134*w 4*w 4+4*w 4*w 8+233*w 8)*e2 +
      (233-309*w 0+210*w 0*w 2-206*w 0*w 4-589*w 2+1002*w 2*w 4+37*w 2*w 4*w 4+170*w 4-461*w 4*w 4-134*w 4*w 4*w 4+4*w 8)*e3 +
      (-103)*e4 +
      (85+402*w 2)*e5 +
      (-233+206*w 0+670*w 2+70*w 2*w 2-268*w 2*w 4-85*w 4-107*w 8)*e6 +
      (103)*e7 +
      (-85+103*w 0-505*w 2-33*w 2*w 4+461*w 4+134*w 4*w 4)*e8 +
      (-81-210*w 0-70*w 2-229*w 4-4*w 4*w 4)*e9 +
      (-103)*e10 +
      (103+103*w 4)*e11 +
      (-461-70*w 2-134*w 4)*e12
  exact (by norm_num : (309:ℝ)≠0) absurdity

end Green28R37
