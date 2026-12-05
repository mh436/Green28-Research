import FourScalars

namespace Green28R17.Interior

theorem case220 {u a b c : ℝ} (_lo : 0<u) (hi : u<1)
    (h0 : u*a+b+c=1) (h1 : u*b+a+c=1) (h2 : u*c+a=1)
    (ends : Sub3 (1-u*(1-u)) a b c) (mark : u=1/2 ∨ a=u) : False := by
  have nz1 : u-1≠0 := sub_ne_zero.mpr hi.ne
  have a0 : (u^3-2*u+1)*a=(u^2-2*u+1) := by
    calc
      _=(u^2-2*u+1)+(u^2)*(u*a+b+c-1)+(-u)*(u*b+a+c-1)+(-u+1)*(u*c+a-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  have a1 : (u^3-2*u+1)*b=(u^2-2*u+1) := by
    calc
      _=(u^2-2*u+1)+(-u+1)*(u*a+b+c-1)+(u^2-1)*(u*b+a+c-1)+(-u+1)*(u*c+a-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  have a2 : (u^3-2*u+1)*c=(u^2-u) := by
    calc
      _=(u^2-u)+(-u)*(u*a+b+c-1)+(1)*(u*b+a+c-1)+(u^2-1)*(u*c+a-1) := by ring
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
  · have eqE : (u^5-u^4-u^3+2*u^2-u)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(b))+((u^3-2*u+1)*b-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a1];ring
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
        _=(u^3-2*u+1)*(1-u*(1-u)-(c))+((u^3-2*u+1)*c-(u^2-u)) := by ring
        _=_ := by rw [e,a2];ring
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
  · have eqE : (u^5-u^4-u^3+u^2+u-1)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(a+b))+((u^3-2*u+1)*a-(u^2-2*u+1))+((u^3-2*u+1)*b-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a0,a1];ring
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
        _=(u^3-2*u+1)*(1-u*(1-u)-(a+c))+((u^3-2*u+1)*a-(u^2-2*u+1))+((u^3-2*u+1)*c-(u^2-u)) := by ring
        _=_ := by rw [e,a0,a2];ring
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
  · have eqE : (u^5-u^4-u^3+u^2)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(b+c))+((u^3-2*u+1)*b-(u^2-2*u+1))+((u^3-2*u+1)*c-(u^2-u)) := by ring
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
        _=(u^3-2*u+1)*(1-u*(1-u)-(a+b+c))+((u^3-2*u+1)*a-(u^2-2*u+1))+((u^3-2*u+1)*b-(u^2-2*u+1))+((u^3-2*u+1)*c-(u^2-u)) := by ring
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

theorem case221 {u a b c : ℝ} (_lo : 0<u) (hi : u<1)
    (h0 : u*a+b+c=1) (h1 : u*b+a+c=1) (h2 : u*c+b=1)
    (ends : Sub3 (1-u*(1-u)) a b c) (mark : u=1/2 ∨ a=u) : False := by
  have nz1 : u-1≠0 := sub_ne_zero.mpr hi.ne
  have a0 : (u^3-2*u+1)*a=(u^2-2*u+1) := by
    calc
      _=(u^2-2*u+1)+(u^2-1)*(u*a+b+c-1)+(-u+1)*(u*b+a+c-1)+(-u+1)*(u*c+b-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  have a1 : (u^3-2*u+1)*b=(u^2-2*u+1) := by
    calc
      _=(u^2-2*u+1)+(-u)*(u*a+b+c-1)+(u^2)*(u*b+a+c-1)+(-u+1)*(u*c+b-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  have a2 : (u^3-2*u+1)*c=(u^2-u) := by
    calc
      _=(u^2-u)+(1)*(u*a+b+c-1)+(-u)*(u*b+a+c-1)+(u^2-1)*(u*c+b-1) := by ring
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
  · have eqE : (u^5-u^4-u^3+2*u^2-u)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(b))+((u^3-2*u+1)*b-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a1];ring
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
        _=(u^3-2*u+1)*(1-u*(1-u)-(c))+((u^3-2*u+1)*c-(u^2-u)) := by ring
        _=_ := by rw [e,a2];ring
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
  · have eqE : (u^5-u^4-u^3+u^2+u-1)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(a+b))+((u^3-2*u+1)*a-(u^2-2*u+1))+((u^3-2*u+1)*b-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a0,a1];ring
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
        _=(u^3-2*u+1)*(1-u*(1-u)-(a+c))+((u^3-2*u+1)*a-(u^2-2*u+1))+((u^3-2*u+1)*c-(u^2-u)) := by ring
        _=_ := by rw [e,a0,a2];ring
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
  · have eqE : (u^5-u^4-u^3+u^2)=0 := by
      calc
        _=(u^3-2*u+1)*(1-u*(1-u)-(b+c))+((u^3-2*u+1)*b-(u^2-2*u+1))+((u^3-2*u+1)*c-(u^2-u)) := by ring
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
        _=(u^3-2*u+1)*(1-u*(1-u)-(a+b+c))+((u^3-2*u+1)*a-(u^2-2*u+1))+((u^3-2*u+1)*b-(u^2-2*u+1))+((u^3-2*u+1)*c-(u^2-u)) := by ring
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

theorem case222 {u a b c : ℝ} (_lo : 0<u) (hi : u<1)
    (h0 : u*a+b+c=1) (h1 : u*b+a+c=1) (h2 : u*c+a+b=1)
    (ends : Sub3 (1-u*(1-u)) a b c) (mark : u=1/2 ∨ a=u) : False := by
  have nz1 : u-1≠0 := sub_ne_zero.mpr hi.ne
  have a0 : (u^3-3*u+2)*a=(u^2-2*u+1) := by
    calc
      _=(u^2-2*u+1)+(u^2-1)*(u*a+b+c-1)+(-u+1)*(u*b+a+c-1)+(-u+1)*(u*c+a+b-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  have a1 : (u^3-3*u+2)*b=(u^2-2*u+1) := by
    calc
      _=(u^2-2*u+1)+(-u+1)*(u*a+b+c-1)+(u^2-1)*(u*b+a+c-1)+(-u+1)*(u*c+a+b-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  have a2 : (u^3-3*u+2)*c=(u^2-2*u+1) := by
    calc
      _=(u^2-2*u+1)+(-u+1)*(u*a+b+c-1)+(-u+1)*(u*b+a+c-1)+(u^2-1)*(u*c+a+b-1) := by ring
      _=_ := by rw [h0,h1,h2];ring
  rcases ends with e|e|e|e|e|e|e|e
  · have eqE : (u^5-u^4-2*u^3+5*u^2-5*u+2)=0 := by
      calc
        _=(u^3-3*u+2)*(1-u*(1-u)-(0)) := by ring
        _=_ := by rw [e];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-4*u^2+4*u-1)=0 := by
        calc
          _=(u^3-3*u+2)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (mul_ne_zero (by norm_num : (7:ℝ)≠0) nz1) nz1)
      calc
        ((7*(u-1))*(u-1))=(2*u+3)*(u^5-u^4-2*u^3+5*u^2-5*u+2)+(-2*u^2-u-1)*(u^4-4*u^2+4*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-2*u^3+4*u^2-3*u+1)=0 := by
      calc
        _=(u^3-3*u+2)*(1-u*(1-u)-(a))+((u^3-3*u+2)*a-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a0];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-4*u^2+4*u-1)=0 := by
        calc
          _=(u^3-3*u+2)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (mul_ne_zero (by norm_num : (2:ℝ)≠0) nz1) nz1)
      calc
        ((2*(u-1))*(u-1))=(u+2)*(u^5-u^4-2*u^3+4*u^2-3*u+1)+(-u^2-u)*(u^4-4*u^2+4*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-2*u^3+4*u^2-3*u+1)=0 := by
      calc
        _=(u^3-3*u+2)*(1-u*(1-u)-(b))+((u^3-3*u+2)*b-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a1];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-4*u^2+4*u-1)=0 := by
        calc
          _=(u^3-3*u+2)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (mul_ne_zero (by norm_num : (2:ℝ)≠0) nz1) nz1)
      calc
        ((2*(u-1))*(u-1))=(u+2)*(u^5-u^4-2*u^3+4*u^2-3*u+1)+(-u^2-u)*(u^4-4*u^2+4*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-2*u^3+4*u^2-3*u+1)=0 := by
      calc
        _=(u^3-3*u+2)*(1-u*(1-u)-(c))+((u^3-3*u+2)*c-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-4*u^2+4*u-1)=0 := by
        calc
          _=(u^3-3*u+2)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (mul_ne_zero (by norm_num : (2:ℝ)≠0) nz1) nz1)
      calc
        ((2*(u-1))*(u-1))=(u+2)*(u^5-u^4-2*u^3+4*u^2-3*u+1)+(-u^2-u)*(u^4-4*u^2+4*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-2*u^3+3*u^2-u)=0 := by
      calc
        _=(u^3-3*u+2)*(1-u*(1-u)-(a+b))+((u^3-3*u+2)*a-(u^2-2*u+1))+((u^3-3*u+2)*b-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a0,a1];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-4*u^2+4*u-1)=0 := by
        calc
          _=(u^3-3*u+2)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (mul_ne_zero (by norm_num : (1:ℝ)≠0) nz1) nz1)
      calc
        ((1*(u-1))*(u-1))=(-2*u-5)*(u^5-u^4-2*u^3+3*u^2-u)+(2*u^2+3*u-1)*(u^4-4*u^2+4*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-2*u^3+3*u^2-u)=0 := by
      calc
        _=(u^3-3*u+2)*(1-u*(1-u)-(a+c))+((u^3-3*u+2)*a-(u^2-2*u+1))+((u^3-3*u+2)*c-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a0,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-4*u^2+4*u-1)=0 := by
        calc
          _=(u^3-3*u+2)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (mul_ne_zero (by norm_num : (1:ℝ)≠0) nz1) nz1)
      calc
        ((1*(u-1))*(u-1))=(-2*u-5)*(u^5-u^4-2*u^3+3*u^2-u)+(2*u^2+3*u-1)*(u^4-4*u^2+4*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-2*u^3+3*u^2-u)=0 := by
      calc
        _=(u^3-3*u+2)*(1-u*(1-u)-(b+c))+((u^3-3*u+2)*b-(u^2-2*u+1))+((u^3-3*u+2)*c-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a1,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-4*u^2+4*u-1)=0 := by
        calc
          _=(u^3-3*u+2)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (mul_ne_zero (by norm_num : (1:ℝ)≠0) nz1) nz1)
      calc
        ((1*(u-1))*(u-1))=(-2*u-5)*(u^5-u^4-2*u^3+3*u^2-u)+(2*u^2+3*u-1)*(u^4-4*u^2+4*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring
  · have eqE : (u^5-u^4-2*u^3+2*u^2+u-1)=0 := by
      calc
        _=(u^3-3*u+2)*(1-u*(1-u)-(a+b+c))+((u^3-3*u+2)*a-(u^2-2*u+1))+((u^3-3*u+2)*b-(u^2-2*u+1))+((u^3-3*u+2)*c-(u^2-2*u+1)) := by ring
        _=_ := by rw [e,a0,a1,a2];ring
    rcases mark with half|marked
    · rw [half] at eqE; norm_num at eqE
    · have eqW : (u^4-4*u^2+4*u-1)=0 := by
        calc
          _=(u^3-3*u+2)*u-(u^2-2*u+1) := by ring
          _=0 := sub_eq_zero.mpr (marked ▸ a0)
      apply (mul_ne_zero (mul_ne_zero (by norm_num : (4:ℝ)≠0) nz1) nz1)
      calc
        ((4*(u-1))*(u-1))=(-u-3)*(u^5-u^4-2*u^3+2*u^2+u-1)+(u^2+2*u-1)*(u^4-4*u^2+4*u-1) := by ring
        _=0 := by rw [eqE,eqW];ring

end Green28R17.Interior
