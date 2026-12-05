import FourScalars

namespace Green28R17.Interior

theorem case210 {u a b c : ℝ} (_lo : 0<u) (_hi : u<1)
    (h0 : u*a+b+c=1) (h1 : u*b+c=1) (h2 : u*c+a=1)
    (ends : Sub3 (1-u*(1-u)) a b c) (mark : u=1/2 ∨ a=u) : False := by
  have a0 : (u^3-u+1)*a=(u^2-2*u+1) := by
    calc
      _=(u^2-2*u+1)+(u^2)*(u*a+b+c-1)+(-u)*(u*b+c-1)+(-u+1)*(u*c+a-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  have a1 : (u^3-u+1)*b=(u^2-u) := by
    calc
      _=(u^2-u)+(1)*(u*a+b+c-1)+(u^2-1)*(u*b+c-1)+(-u)*(u*c+a-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  have a2 : (u^3-u+1)*c=(u^2-u+1) := by
    calc
      _=(u^2-u+1)+(-u)*(u*a+b+c-1)+(1)*(u*b+c-1)+(u^2)*(u*c+a-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  rcases ends with e|e|e|e|e|e|e|e
  · have eqE : (u^5-u^4+2*u^2-2*u+1)=0 := by
      calc
        _=(u^3-u+1)*(1-u*(1-u)-(0)) := by ring
        _=_ := by rw [e];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+3*u-1)=0 := by
        calc
          _=(u^3-u+1)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (by norm_num : (1:ℝ)≠0)
      calc
        1=(3*u^3+3*u^2-4*u+3)*(u^5-u^4+2*u^2-2*u+1)+(-3*u^4+u^2-4*u+2)*(u^4-2*u^2+3*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4+u^2)=0 := by
      calc
        _=(u^3-u+1)*(1-u*(1-u)-(a))+((u^3-u+1)*a-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a0];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+3*u-1)=0 := by
        calc
          _=(u^3-u+1)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (by norm_num : (1:ℝ)≠0)
      calc
        1=(2*u^3-4*u+7)*(u^5-u^4+u^2)+(-2*u^4+2*u^3-3*u-1)*(u^4-2*u^2+3*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4+u^2-u+1)=0 := by
      calc
        _=(u^3-u+1)*(1-u*(1-u)-(b))+((u^3-u+1)*b-(u^2-u)) := by ring
        _=_ := by rw [e,a1];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+3*u-1)=0 := by
        calc
          _=(u^3-u+1)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (by norm_num : (17:ℝ)≠0)
      calc
        17=(7*u^3+8*u^2+21)*(u^5-u^4+u^2-u+1)+(-7*u^4-u^3-6*u^2-9*u+4)*(u^4-2*u^2+3*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4+u^2-u)=0 := by
      calc
        _=(u^3-u+1)*(1-u*(1-u)-(c))+((u^3-u+1)*c-(u^2-u+1)) := by ring
        _=_ := by rw [e,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+3*u-1)=0 := by
        calc
          _=(u^3-u+1)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (by norm_num : (5:ℝ)≠0)
      calc
        5=(-9*u^3-u^2+19*u-26)*(u^5-u^4+u^2-u)+(9*u^4-8*u^3-2*u^2+11*u-5)*(u^4-2*u^2+3*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4+u)=0 := by
      calc
        _=(u^3-u+1)*(1-u*(1-u)-(a+b))+((u^3-u+1)*a-(u^2-2*u+1))+((u^3-u+1)*b-(u^2-u)) := by ring
        _=_ := by rw [e,a0,a1];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+3*u-1)=0 := by
        calc
          _=(u^3-u+1)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (by norm_num : (23:ℝ)≠0)
      calc
        23=(22*u^3+9*u^2-33*u+64)*(u^5-u^4+u)+(-22*u^4+13*u^3-2*u^2-5*u-23)*(u^4-2*u^2+3*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4+u-1)=0 := by
      calc
        _=(u^3-u+1)*(1-u*(1-u)-(a+c))+((u^3-u+1)*a-(u^2-2*u+1))+((u^3-u+1)*c-(u^2-u+1)) := by ring
        _=_ := by rw [e,a0,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+3*u-1)=0 := by
        calc
          _=(u^3-u+1)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (by norm_num : (1:ℝ)≠0)
      calc
        1=(-2*u^3+u^2+7*u-5)*(u^5-u^4+u-1)+(2*u^4-3*u^3-2*u^2+4)*(u^4-2*u^2+3*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4)=0 := by
      calc
        _=(u^3-u+1)*(1-u*(1-u)-(b+c))+((u^3-u+1)*b-(u^2-u))+((u^3-u+1)*c-(u^2-u+1)) := by ring
        _=_ := by rw [e,a1,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+3*u-1)=0 := by
        calc
          _=(u^3-u+1)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (by norm_num : (1:ℝ)≠0)
      calc
        1=(-27*u^3-12*u^2+49*u-59)*(u^5-u^4)+(27*u^4-15*u^3-7*u^2-3*u-1)*(u^4-2*u^2+3*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^2+2*u-1)=0 := by
      calc
        _=(u^3-u+1)*(1-u*(1-u)-(a+b+c))+((u^3-u+1)*a-(u^2-2*u+1))+((u^3-u+1)*b-(u^2-u))+((u^3-u+1)*c-(u^2-u+1)) := by ring
        _=_ := by rw [e,a0,a1,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+3*u-1)=0 := by
        calc
          _=(u^3-u+1)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (by norm_num : (2:ℝ)≠0)
      calc
        2=(-5*u^3-2*u^2+10*u-10)*(u^5-u^4-u^2+2*u-1)+(5*u^4-3*u^3-2*u^2-6*u+8)*(u^4-2*u^2+3*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring

theorem case211 {u a b c : ℝ} (_lo : 0<u) (hi : u<1)
    (h0 : u*a+b+c=1) (h1 : u*b+c=1) (h2 : u*c+b=1)
    (ends : Sub3 (1-u*(1-u)) a b c) (mark : u=1/2 ∨ a=u) : False := by
  have nz1 : u-1≠0 := sub_ne_zero.mpr hi.ne
  have a0 : (u^3-u)*a=(u^2-2*u+1) := by
    calc
      _=(u^2-2*u+1)+(u^2-1)*(u*a+b+c-1)+(-u+1)*(u*b+c-1)+(-u+1)*(u*c+b-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  have a1 : (u^3-u)*b=(u^2-u) := by
    calc
      _=(u^2-u)+(u^2)*(u*b+c-1)+(-u)*(u*c+b-1) := by ring
      _=_ := by rw [h1,h2];ring
  have a2 : (u^3-u)*c=(u^2-u) := by
    calc
      _=(u^2-u)+(-u)*(u*b+c-1)+(u^2)*(u*c+b-1) := by ring
      _=_ := by rw [h1,h2];ring
  rcases ends with e|e|e|e|e|e|e|e
  · have eqE : (u^5-u^4+u^2-u)=0 := by
      calc
        _=(u^3-u)*(1-u*(1-u)-(0)) := by ring
        _=_ := by rw [e];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+2*u-1)=0 := by
        calc
          _=(u^3-u)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (2:ℝ)≠0) nz1)
      calc
        (2*(u-1))=(-3*u^2-4*u+3)*(u^5-u^4+u^2-u)+(3*u^3+u^2-u+2)*(u^4-2*u^2+2*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4+u-1)=0 := by
      calc
        _=(u^3-u)*(1-u*(1-u)-(a))+((u^3-u)*a-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a0];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+2*u-1)=0 := by
        calc
          _=(u^3-u)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (2:ℝ)≠0) nz1)
      calc
        (2*(u-1))=(u+2)*(u^5-u^4+u-1)+(-u^2-u)*(u^4-2*u^2+2*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4)=0 := by
      calc
        _=(u^3-u)*(1-u*(1-u)-(b))+((u^3-u)*b-(u^2-u)) := by ring
        _=_ := by rw [e,a1];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+2*u-1)=0 := by
        calc
          _=(u^3-u)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (1:ℝ)≠0) nz1)
      calc
        (1*(u-1))=(2*u^2+2*u-3)*(u^5-u^4)+(-2*u^3+u+1)*(u^4-2*u^2+2*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4)=0 := by
      calc
        _=(u^3-u)*(1-u*(1-u)-(c))+((u^3-u)*c-(u^2-u)) := by ring
        _=_ := by rw [e,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+2*u-1)=0 := by
        calc
          _=(u^3-u)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (1:ℝ)≠0) nz1)
      calc
        (1*(u-1))=(2*u^2+2*u-3)*(u^5-u^4)+(-2*u^3+u+1)*(u^4-2*u^2+2*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^2+2*u-1)=0 := by
      calc
        _=(u^3-u)*(1-u*(1-u)-(a+b))+((u^3-u)*a-(u^2-2*u+1))+((u^3-u)*b-(u^2-u)) := by ring
        _=_ := by rw [e,a0,a1];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+2*u-1)=0 := by
        calc
          _=(u^3-u)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (11:ℝ)≠0) nz1)
      calc
        (11*(u-1))=(7*u^2+13*u+1)*(u^5-u^4-u^2+2*u-1)+(-7*u^3-6*u^2-2*u+10)*(u^4-2*u^2+2*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^2+2*u-1)=0 := by
      calc
        _=(u^3-u)*(1-u*(1-u)-(a+c))+((u^3-u)*a-(u^2-2*u+1))+((u^3-u)*c-(u^2-u)) := by ring
        _=_ := by rw [e,a0,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+2*u-1)=0 := by
        calc
          _=(u^3-u)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (11:ℝ)≠0) nz1)
      calc
        (11*(u-1))=(7*u^2+13*u+1)*(u^5-u^4-u^2+2*u-1)+(-7*u^3-6*u^2-2*u+10)*(u^4-2*u^2+2*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^2+u)=0 := by
      calc
        _=(u^3-u)*(1-u*(1-u)-(b+c))+((u^3-u)*b-(u^2-u))+((u^3-u)*c-(u^2-u)) := by ring
        _=_ := by rw [e,a1,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+2*u-1)=0 := by
        calc
          _=(u^3-u)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (14:ℝ)≠0) nz1)
      calc
        (14*(u-1))=(9*u^2+10*u-11)*(u^5-u^4-u^2+u)+(-9*u^3-u^2+3*u+14)*(u^4-2*u^2+2*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-2*u^2+3*u-1)=0 := by
      calc
        _=(u^3-u)*(1-u*(1-u)-(a+b+c))+((u^3-u)*a-(u^2-2*u+1))+((u^3-u)*b-(u^2-u))+((u^3-u)*c-(u^2-u)) := by ring
        _=_ := by rw [e,a0,a1,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+2*u-1)=0 := by
        calc
          _=(u^3-u)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (4:ℝ)≠0) nz1)
      calc
        (4*(u-1))=(2*u^2+3*u-1)*(u^5-u^4-2*u^2+3*u-1)+(-2*u^3-u^2+5)*(u^4-2*u^2+2*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring

theorem case212 {u a b c : ℝ} (_lo : 0<u) (hi : u<1)
    (h0 : u*a+b+c=1) (h1 : u*b+c=1) (h2 : u*c+a+b=1)
    (ends : Sub3 (1-u*(1-u)) a b c) (mark : u=1/2 ∨ a=u) : False := by
  have nz1 : u-1≠0 := sub_ne_zero.mpr hi.ne
  have a0 : (u^3-2*u+1)*a=(u^2-2*u+1) := by
    calc
      _=(u^2-2*u+1)+(u^2-1)*(u*a+b+c-1)+(-u+1)*(u*b+c-1)+(-u+1)*(u*c+a+b-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  have a1 : (u^3-2*u+1)*b=(u^2-u) := by
    calc
      _=(u^2-u)+(1)*(u*a+b+c-1)+(u^2-1)*(u*b+c-1)+(-u)*(u*c+a+b-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  have a2 : (u^3-2*u+1)*c=(u^2-2*u+1) := by
    calc
      _=(u^2-2*u+1)+(-u)*(u*a+b+c-1)+(-u+1)*(u*b+c-1)+(u^2)*(u*c+a+b-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  rcases ends with e|e|e|e|e|e|e|e
  · have eqE : (u^5-u^4-u^3+3*u^2-3*u+1)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(0)) := by ring
        _=_ := by rw [e];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+3*u-1)=0 := by
        calc
          _=(u^3-2*u+1)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (3:ℝ)≠0) nz1)
      calc
        (3*(u-1))=(-5*u^2-9*u+4)*(u^5-u^4-u^3+3*u^2-3*u+1)+(5*u^3+4*u^2-3*u+7)*(u^4-3*u^2+3*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+2*u^2-u)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(a))+((u^3-2*u+1)*a-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a0];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+3*u-1)=0 := by
        calc
          _=(u^3-2*u+1)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (1:ℝ)≠0) nz1)
      calc
        (1*(u-1))=(-2*u^2-2*u+5)*(u^5-u^4-u^3+2*u^2-u)+(2*u^3-3*u+1)*(u^4-3*u^2+3*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+2*u^2-2*u+1)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(b))+((u^3-2*u+1)*b-(u^2-u)) := by ring
        _=_ := by rw [e,a1];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+3*u-1)=0 := by
        calc
          _=(u^3-2*u+1)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (2:ℝ)≠0) nz1)
      calc
        (2*(u-1))=(-u-2)*(u^5-u^4-u^3+2*u^2-2*u+1)+(u^2+u)*(u^4-3*u^2+3*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+2*u^2-u)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(c))+((u^3-2*u+1)*c-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+3*u-1)=0 := by
        calc
          _=(u^3-2*u+1)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (1:ℝ)≠0) nz1)
      calc
        (1*(u-1))=(-2*u^2-2*u+5)*(u^5-u^4-u^3+2*u^2-u)+(2*u^3-3*u+1)*(u^4-3*u^2+3*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+u^2)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(a+b))+((u^3-2*u+1)*a-(u^2-2*u+1))+((u^3-2*u+1)*b-(u^2-u)) := by ring
        _=_ := by rw [e,a0,a1];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+3*u-1)=0 := by
        calc
          _=(u^3-2*u+1)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (3:ℝ)≠0) nz1)
      calc
        (3*(u-1))=(5*u^2+6*u-10)*(u^5-u^4-u^3+u^2)+(-5*u^3-u^2+6*u+3)*(u^4-3*u^2+3*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+u^2+u-1)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(a+c))+((u^3-2*u+1)*a-(u^2-2*u+1))+((u^3-2*u+1)*c-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a0,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+3*u-1)=0 := by
        calc
          _=(u^3-2*u+1)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (3:ℝ)≠0) nz1)
      calc
        (3*(u-1))=(u^2+3*u+2)*(u^5-u^4-u^3+u^2+u-1)+(-u^3-2*u^2-u+1)*(u^4-3*u^2+3*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+u^2)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(b+c))+((u^3-2*u+1)*b-(u^2-u))+((u^3-2*u+1)*c-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a1,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+3*u-1)=0 := by
        calc
          _=(u^3-2*u+1)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (3:ℝ)≠0) nz1)
      calc
        (3*(u-1))=(5*u^2+6*u-10)*(u^5-u^4-u^3+u^2)+(-5*u^3-u^2+6*u+3)*(u^4-3*u^2+3*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+2*u-1)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(a+b+c))+((u^3-2*u+1)*a-(u^2-2*u+1))+((u^3-2*u+1)*b-(u^2-u))+((u^3-2*u+1)*c-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a0,a1,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+3*u-1)=0 := by
        calc
          _=(u^3-2*u+1)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (2:ℝ)≠0) nz1)
      calc
        (2*(u-1))=(3*u^2+5*u-3)*(u^5-u^4-u^3+2*u-1)+(-3*u^3-2*u^2+2*u+5)*(u^4-3*u^2+3*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring

end Green28R17.Interior
