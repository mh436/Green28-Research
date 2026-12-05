import FourScalars

namespace Green28R17.Interior

theorem case020 {u a b c : ℝ} (_lo : 0<u) (hi : u<1)
    (h0 : u*a+b=1) (h1 : u*b+a+c=1) (h2 : u*c+a=1)
    (ends : Sub3 (1-u*(1-u)) a b c) (mark : u=1/2 ∨ a=u) : False := by
  have nz1 : u-1≠0 := sub_ne_zero.mpr hi.ne
  have a0 : (u^3-u+1)*a=(u^2-u+1) := by
    calc
      _=(u^2-u+1)+(u^2)*(u*a+b-1)+(-u)*(u*b+a+c-1)+(1)*(u*c+a-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  have a1 : (u^3-u+1)*b=(u^2-2*u+1) := by
    calc
      _=(u^2-2*u+1)+(-u+1)*(u*a+b-1)+(u^2)*(u*b+a+c-1)+(-u)*(u*c+a-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  have a2 : (u^3-u+1)*c=(u^2-u) := by
    calc
      _=(u^2-u)+(-u)*(u*a+b-1)+(1)*(u*b+a+c-1)+(u^2-1)*(u*c+a-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  rcases ends with e|e|e|e|e|e|e|e
  · have eqE : (u^5-u^4+2*u^2-2*u+1)=0 := by
      calc
        _=(u^3-u+1)*(1-u*(1-u)-(0)) := by ring
        _=_ := by rw [e];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+2*u-1)=0 := by
        calc
          _=(u^3-u+1)*u-(u^2-u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (by norm_num : (1:ℝ)≠0)
      calc
        1=(-3*u^3+8*u-4)*(u^5-u^4+2*u^2-2*u+1)+(3*u^4-3*u^3-2*u^2+6*u-5)*(u^4-2*u^2+2*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4+u^2-u)=0 := by
      calc
        _=(u^3-u+1)*(1-u*(1-u)-(a))+((u^3-u+1)*a-(u^2-u+1)) := by ring
        _=_ := by rw [e,a0];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+2*u-1)=0 := by
        calc
          _=(u^3-u+1)*u-(u^2-u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (2:ℝ)≠0) nz1)
      calc
        (2*(u-1))=(-3*u^2-4*u+3)*(u^5-u^4+u^2-u)+(3*u^3+u^2-u+2)*(u^4-2*u^2+2*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4+u^2)=0 := by
      calc
        _=(u^3-u+1)*(1-u*(1-u)-(b))+((u^3-u+1)*b-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a1];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+2*u-1)=0 := by
        calc
          _=(u^3-u+1)*u-(u^2-u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (by norm_num : (7:ℝ)≠0)
      calc
        7=(13*u^3+3*u^2-28*u+19)*(u^5-u^4+u^2)+(-13*u^4+10*u^3+5*u^2-14*u-7)*(u^4-2*u^2+2*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4+u^2-u+1)=0 := by
      calc
        _=(u^3-u+1)*(1-u*(1-u)-(c))+((u^3-u+1)*c-(u^2-u)) := by ring
        _=_ := by rw [e,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+2*u-1)=0 := by
        calc
          _=(u^3-u+1)*u-(u^2-u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (by norm_num : (11:ℝ)≠0)
      calc
        11=(-4*u^3-5*u^2+10*u+10)*(u^5-u^4+u^2-u+1)+(4*u^4+u^3-7*u^2-2*u-1)*(u^4-2*u^2+2*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4+u-1)=0 := by
      calc
        _=(u^3-u+1)*(1-u*(1-u)-(a+b))+((u^3-u+1)*a-(u^2-u+1))+((u^3-u+1)*b-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a0,a1];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+2*u-1)=0 := by
        calc
          _=(u^3-u+1)*u-(u^2-u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (2:ℝ)≠0) nz1)
      calc
        (2*(u-1))=(u+2)*(u^5-u^4+u-1)+(-u^2-u)*(u^4-2*u^2+2*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4)=0 := by
      calc
        _=(u^3-u+1)*(1-u*(1-u)-(a+c))+((u^3-u+1)*a-(u^2-u+1))+((u^3-u+1)*c-(u^2-u)) := by ring
        _=_ := by rw [e,a0,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+2*u-1)=0 := by
        calc
          _=(u^3-u+1)*u-(u^2-u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (1:ℝ)≠0) nz1)
      calc
        (1*(u-1))=(2*u^2+2*u-3)*(u^5-u^4)+(-2*u^3+u+1)*(u^4-2*u^2+2*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4+u)=0 := by
      calc
        _=(u^3-u+1)*(1-u*(1-u)-(b+c))+((u^3-u+1)*b-(u^2-2*u+1))+((u^3-u+1)*c-(u^2-u)) := by ring
        _=_ := by rw [e,a1,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+2*u-1)=0 := by
        calc
          _=(u^3-u+1)*u-(u^2-u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (by norm_num : (3:ℝ)≠0)
      calc
        3=(2*u^3-4*u+5)*(u^5-u^4+u)+(-2*u^4+2*u^3-u-3)*(u^4-2*u^2+2*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^2+2*u-1)=0 := by
      calc
        _=(u^3-u+1)*(1-u*(1-u)-(a+b+c))+((u^3-u+1)*a-(u^2-u+1))+((u^3-u+1)*b-(u^2-2*u+1))+((u^3-u+1)*c-(u^2-u)) := by ring
        _=_ := by rw [e,a0,a1,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-2*u^2+2*u-1)=0 := by
        calc
          _=(u^3-u+1)*u-(u^2-u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (11:ℝ)≠0) nz1)
      calc
        (11*(u-1))=(7*u^2+13*u+1)*(u^5-u^4-u^2+2*u-1)+(-7*u^3-6*u^2-2*u+10)*(u^4-2*u^2+2*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring

theorem case021 {u a b c : ℝ} (lo : 0<u) (_hi : u<1)
    (h0 : u*a+b=1) (h1 : u*b+a+c=1) (h2 : u*c+b=1)
    (ends : Sub3 (1-u*(1-u)) a b c) (mark : u=1/2 ∨ a=u) : False := by
  have nz0 : u≠0 := lo.ne'
  have a0 : (u^3-2*u)*a=(u^2-u) := by
    calc
      _=(u^2-u)+(u^2-1)*(u*a+b-1)+(-u)*(u*b+a+c-1)+(1)*(u*c+b-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  have a1 : (u^3-2*u)*b=(u^2-2*u) := by
    calc
      _=(u^2-2*u)+(-u)*(u*a+b-1)+(u^2)*(u*b+a+c-1)+(-u)*(u*c+b-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  have a2 : (u^3-2*u)*c=(u^2-u) := by
    calc
      _=(u^2-u)+(1)*(u*a+b-1)+(-u)*(u*b+a+c-1)+(u^2-1)*(u*c+b-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  rcases ends with e|e|e|e|e|e|e|e
  · have eqE : (u^5-u^4-u^3+2*u^2-2*u)=0 := by
      calc
        _=(u^3-2*u)*(1-u*(1-u)-(0)) := by ring
        _=_ := by rw [e];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+u)=0 := by
        calc
          _=(u^3-2*u)*u-(u^2-u) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (3:ℝ)≠0) nz0)
      calc
        (3*u)=(2*u^2+2*u-3)*(u^5-u^4-u^3+2*u^2-2*u)+(-2*u^3+u-3)*(u^4-3*u^2+u) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+u^2-u)=0 := by
      calc
        _=(u^3-2*u)*(1-u*(1-u)-(a))+((u^3-2*u)*a-(u^2-u)) := by ring
        _=_ := by rw [e,a0];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+u)=0 := by
        calc
          _=(u^3-2*u)*u-(u^2-u) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (1:ℝ)≠0) nz0)
      calc
        (1*u)=(3*u^2+4*u-3)*(u^5-u^4-u^3+u^2-u)+(-3*u^3-u^2+u-2)*(u^4-3*u^2+u) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+u^2)=0 := by
      calc
        _=(u^3-2*u)*(1-u*(1-u)-(b))+((u^3-2*u)*b-(u^2-2*u)) := by ring
        _=_ := by rw [e,a1];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+u)=0 := by
        calc
          _=(u^3-2*u)*u-(u^2-u) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (3:ℝ)≠0) nz0)
      calc
        (3*u)=(-5*u^2-u+16)*(u^5-u^4-u^3+u^2)+(5*u^3-4*u^2-7*u+3)*(u^4-3*u^2+u) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+u^2-u)=0 := by
      calc
        _=(u^3-2*u)*(1-u*(1-u)-(c))+((u^3-2*u)*c-(u^2-u)) := by ring
        _=_ := by rw [e,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+u)=0 := by
        calc
          _=(u^3-2*u)*u-(u^2-u) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (1:ℝ)≠0) nz0)
      calc
        (1*u)=(3*u^2+4*u-3)*(u^5-u^4-u^3+u^2-u)+(-3*u^3-u^2+u-2)*(u^4-3*u^2+u) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+u)=0 := by
      calc
        _=(u^3-2*u)*(1-u*(1-u)-(a+b))+((u^3-2*u)*a-(u^2-u))+((u^3-2*u)*b-(u^2-2*u)) := by ring
        _=_ := by rw [e,a0,a1];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+u)=0 := by
        calc
          _=(u^3-2*u)*u-(u^2-u) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (2:ℝ)≠0) nz0)
      calc
        (2*u)=(u+2)*(u^5-u^4-u^3+u)+(-u^2-u)*(u^4-3*u^2+u) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3)=0 := by
      calc
        _=(u^3-2*u)*(1-u*(1-u)-(a+c))+((u^3-2*u)*a-(u^2-u))+((u^3-2*u)*c-(u^2-u)) := by ring
        _=_ := by rw [e,a0,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+u)=0 := by
        calc
          _=(u^3-2*u)*u-(u^2-u) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (1:ℝ)≠0) nz0)
      calc
        (1*u)=(2*u^2-7)*(u^5-u^4-u^3)+(-2*u^3+2*u^2+3*u+1)*(u^4-3*u^2+u) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+u)=0 := by
      calc
        _=(u^3-2*u)*(1-u*(1-u)-(b+c))+((u^3-2*u)*b-(u^2-2*u))+((u^3-2*u)*c-(u^2-u)) := by ring
        _=_ := by rw [e,a1,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+u)=0 := by
        calc
          _=(u^3-2*u)*u-(u^2-u) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (2:ℝ)≠0) nz0)
      calc
        (2*u)=(u+2)*(u^5-u^4-u^3+u)+(-u^2-u)*(u^4-3*u^2+u) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3-u^2+2*u)=0 := by
      calc
        _=(u^3-2*u)*(1-u*(1-u)-(a+b+c))+((u^3-2*u)*a-(u^2-u))+((u^3-2*u)*b-(u^2-2*u))+((u^3-2*u)*c-(u^2-u)) := by ring
        _=_ := by rw [e,a0,a1,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+u)=0 := by
        calc
          _=(u^3-2*u)*u-(u^2-u) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (1:ℝ)≠0) nz0)
      calc
        (1*u)=(7*u^2+11*u-4)*(u^5-u^4-u^3-u^2+2*u)+(-7*u^3-4*u^2+u+9)*(u^4-3*u^2+u) := by ring
        _=0 := by rw [eqE,eqW];ring

theorem case022 {u a b c : ℝ} (lo : 0<u) (hi : u<1)
    (h0 : u*a+b=1) (h1 : u*b+a+c=1) (h2 : u*c+a+b=1)
    (ends : Sub3 (1-u*(1-u)) a b c) (mark : u=1/2 ∨ a=u) : False := by
  have nz0 : u≠0 := lo.ne'
  have nz1 : u-1≠0 := sub_ne_zero.mpr hi.ne
  have a0 : (u^3-2*u+1)*a=(u^2-u) := by
    calc
      _=(u^2-u)+(u^2-1)*(u*a+b-1)+(-u)*(u*b+a+c-1)+(1)*(u*c+a+b-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  have a1 : (u^3-2*u+1)*b=(u^2-2*u+1) := by
    calc
      _=(u^2-2*u+1)+(-u+1)*(u*a+b-1)+(u^2)*(u*b+a+c-1)+(-u)*(u*c+a+b-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  have a2 : (u^3-2*u+1)*c=(u^2-2*u+1) := by
    calc
      _=(u^2-2*u+1)+(-u+1)*(u*a+b-1)+(-u+1)*(u*b+a+c-1)+(u^2-1)*(u*c+a+b-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  rcases ends with e|e|e|e|e|e|e|e
  · have eqE : (u^5-u^4-u^3+3*u^2-3*u+1)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(0)) := by ring
        _=_ := by rw [e];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+2*u)=0 := by
        calc
          _=(u^3-2*u+1)*u-(u^2-u) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (7:ℝ)≠0) nz1)
      calc
        (7*(u-1))=(6*u^2+8*u-7)*(u^5-u^4-u^3+3*u^2-3*u+1)+(-6*u^3-2*u^2+3*u-11)*(u^4-3*u^2+2*u) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+2*u^2-2*u+1)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(a))+((u^3-2*u+1)*a-(u^2-u)) := by ring
        _=_ := by rw [e,a0];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+2*u)=0 := by
        calc
          _=(u^3-2*u+1)*u-(u^2-u) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (mul_ne_zero (by norm_num : (3:ℝ)≠0) nz1) nz1)
      calc
        ((3*(u-1))*(u-1))=(2*u+3)*(u^5-u^4-u^3+2*u^2-2*u+1)+(-2*u^2-u-1)*(u^4-3*u^2+2*u) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+2*u^2-u)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(b))+((u^3-2*u+1)*b-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a1];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+2*u)=0 := by
        calc
          _=(u^3-2*u+1)*u-(u^2-u) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (mul_ne_zero (by norm_num : (5:ℝ)≠0) nz0) nz1)
      calc
        ((5*u)*(u-1))=(2*u+3)*(u^5-u^4-u^3+2*u^2-u)+(-2*u^2-u-1)*(u^4-3*u^2+2*u) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+2*u^2-u)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(c))+((u^3-2*u+1)*c-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+2*u)=0 := by
        calc
          _=(u^3-2*u+1)*u-(u^2-u) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (mul_ne_zero (by norm_num : (5:ℝ)≠0) nz0) nz1)
      calc
        ((5*u)*(u-1))=(2*u+3)*(u^5-u^4-u^3+2*u^2-u)+(-2*u^2-u-1)*(u^4-3*u^2+2*u) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+u^2)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(a+b))+((u^3-2*u+1)*a-(u^2-u))+((u^3-2*u+1)*b-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a0,a1];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+2*u)=0 := by
        calc
          _=(u^3-2*u+1)*u-(u^2-u) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num : (2:ℝ)≠0) nz0) nz1) nz1)
      calc
        (((2*u)*(u-1))*(u-1))=(1)*(u^5-u^4-u^3+u^2)+(-u+1)*(u^4-3*u^2+2*u) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+u^2)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(a+c))+((u^3-2*u+1)*a-(u^2-u))+((u^3-2*u+1)*c-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a0,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+2*u)=0 := by
        calc
          _=(u^3-2*u+1)*u-(u^2-u) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num : (2:ℝ)≠0) nz0) nz1) nz1)
      calc
        (((2*u)*(u-1))*(u-1))=(1)*(u^5-u^4-u^3+u^2)+(-u+1)*(u^4-3*u^2+2*u) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+u^2+u-1)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(b+c))+((u^3-2*u+1)*b-(u^2-2*u+1))+((u^3-2*u+1)*c-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a1,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+2*u)=0 := by
        calc
          _=(u^3-2*u+1)*u-(u^2-u) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (by norm_num : (13:ℝ)≠0) nz1)
      calc
        (13*(u-1))=(-2*u^2+2*u+13)*(u^5-u^4-u^3+u^2+u-1)+(2*u^3-4*u^2-7*u+1)*(u^4-3*u^2+2*u) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-u^3+2*u-1)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(a+b+c))+((u^3-2*u+1)*a-(u^2-u))+((u^3-2*u+1)*b-(u^2-2*u+1))+((u^3-2*u+1)*c-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a0,a1,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-3*u^2+2*u)=0 := by
        calc
          _=(u^3-2*u+1)*u-(u^2-u) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (mul_ne_zero (by norm_num : (5:ℝ)≠0) nz1) nz1)
      calc
        ((5*(u-1))*(u-1))=(-2*u-5)*(u^5-u^4-u^3+2*u-1)+(2*u^2+3*u-1)*(u^4-3*u^2+2*u) := by ring
        _=0 := by rw [eqE,eqW];ring

end Green28R17.Interior
